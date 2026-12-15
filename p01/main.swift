import Foundation
enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalanceNotMaintained
}

// 2. Protocol describing account behavior
protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double) throws
    func displayDetails()
}

// 3. Account class
class BankAccount: AccountOperations {
    let accountNumber: Int
    let accountHolder: String
    private(set) var balance: Double
    private(set) var transactions: [Transaction] = []
    
    
    init(accountNumber: Int, accountHolder: String, balance: Double) {
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
    }

    func deposit(_ amount: Double) throws {

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        balance += amount

        addTransaction(type: "Deposit", amount: amount)
    }

    //transaction --- task3
    private func addTransaction(type: String, amount: Double) {
        let transaction = Transaction(
            id: transactions.count + 1,
            type: type,
            amount: amount,
            date: Date()
        )

        transactions.append(transaction)
    }

    func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }
        balance -= amount
        addTransaction(type: "Withdrawal", amount: amount)
    }

    func displayDetails() {
        print("--------------------------------")
        print("Account Number : \(accountNumber)")
        print("Account Holder : \(accountHolder)")
        print("Balance        : \(balance.currency)")
        print("--------------------------------")
    }

    deinit {
        print("Account \(accountNumber) released from memory")
    }
}


// Addituional challange one.. Add account types: Create SavingsAccount and CurrentAccount types. Consider protocol conformance or class inheritance.

// excercise--1
class CurrentAccount: BankAccount{
    var overdraftLimit : Double
    
    init(accountNumber:Int,accountHolder:String,balance:Double,overdraftLimit:Double){
        self.overdraftLimit = overdraftLimit
        
        super.init(accountNumber: accountNumber, accountHolder: accountHolder, balance: balance)
    }
    override func displayDetails() {
        super.displayDetails()
        print("OverDraft Limit: \(overdraftLimit)")
        
    }
}

class SavingsAccount: BankAccount{
    var interestRate: Double
    static let minimumBalance: Double = 1000
    
    init(accountNumber: Int,
         accountHolder:String,
         balance:Double,
         interstRate:Double){
        
        self.interestRate = interstRate
        
        super.init(accountNumber: accountNumber, accountHolder: accountHolder, balance: balance)
    }
    override func displayDetails(){
        super.displayDetails()
        print("Interst Rate : \(interestRate)%")
    }
    
    override func withdraw(_ amount: Double) throws {

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        guard balance - amount >= SavingsAccount.minimumBalance else {
            throw BankingError.minimumBalanceNotMaintained
        }

        try super.withdraw(amount)
    }
}

// 4. Extension for currency formatting
extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}

// 5. Account manager
class AccountManager {
    private var accounts: [Int: BankAccount] = [:]

    func createAccount(name: String, accountNumber: Int,
                       initialDeposit: Double, accountType: AccountType) throws {
        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }
        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }

        if accountType == .savings {
            guard initialDeposit >= SavingsAccount.minimumBalance else {
                throw BankingError.minimumBalanceNotMaintained
            }
        }

        // modiying this -- polymorphism
        let account: BankAccount

        switch accountType {

        case .savings:
            account = SavingsAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                balance: initialDeposit,
                interstRate: 4.5
            )

        case .current:
            account = CurrentAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                balance: initialDeposit,
                overdraftLimit: 5000
            )
        }
        accounts[accountNumber] = account
        print("Account created successfully!")
    }

    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }

    func depositMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.deposit(amount)
        print("Deposit successful! New balance: \(account.balance.currency)")
    }

    func withdrawMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.withdraw(amount)
        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }

    func transferMoney(from senderNumber: Int, to receiverNumber: Int,
                       amount: Double) throws {
        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }
        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard sender.balance >= amount else {
            throw BankingError.insufficientBalance
        }

        // Validate before changing either account.
        try sender.withdraw(amount)
        try receiver.deposit(amount)
        print("Transfer successful!")
    }

    func displayAccount(_ accountNumber: Int) {
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }
        account.displayDetails()
    }

    func displayAllAccounts() {
        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }

        print("\nACCOUNT NUMBER     NAME          BALANCE")
        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {
            print("\(account.accountNumber)  \(account.accountHolder)  \(account.balance.currency)")
        }
    }
}

// 6. Closure-based transaction wrapper
func performTransaction(
    operation: () throws -> Void,
    completion: (Bool) -> Void
) {
    do {
        try operation()
        completion(true)
    } catch {
        printError(error)
        completion(false)
    }
}

// 7. Convert errors into readable messages
func printError(_ error: Error) {
    switch error {
    case BankingError.accountNotFound:
        print("Error: Account not found!")
    case BankingError.invalidAmount:
        print("Error: Invalid amount!")
    case BankingError.insufficientBalance:
        print("Error: Insufficient balance!")
    case BankingError.accountAlreadyExists:
        print("Error: Account already exists!")
    case BankingError.sameAccountTransfer:
        print("Error: Cannot transfer to the same account!")
    case BankingError.minimumBalanceNotMaintained:
        print("Error: Minimum balance of ₹1000 must be maintained!")
    default:
        print("Unexpected error!")
    }
}

// 8. Main menu

let bank = AccountManager()
var isRunning = true

while isRunning {

    print("""

    ====================================
          BANK ACCOUNT MANAGEMENT
    ====================================
    1. Create Savings Account
    2. Create Current Account
    3. View Account Details
    4. Deposit Money
    5. Withdraw Money
    6. Transfer Money
    7. Display All Accounts
    8. Exit

    Enter your choice:
    """)

    guard let choice = readLine(),
          let option = Int(choice) else {
        print("Invalid menu choice!")
        continue
    }

    switch option {

    case 1:
        print("Creating Savings Account")

        print("Enter account holder name:")
        let name = readLine() ?? ""

        print("Enter account number:")
        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter initial deposit:")
        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.createAccount(
                name: name,
                accountNumber: number,
                initialDeposit: amount,
                accountType: .savings
            )
        }, completion: { success in
            if success {
                print("Welcome to Savings Account, \(name)!")
            }
        })

    case 2:
        print("Creating Current Account")

        print("Enter account holder name:")
        let name = readLine() ?? ""

        print("Enter account number:")
        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter initial deposit:")
        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.createAccount(
                name: name,
                accountNumber: number,
                initialDeposit: amount,
                accountType: .current
            )
        }, completion: { success in
            if success {
                print("Welcome to Current Account, \(name)!")
            }
        })

    case 3:
        print("Enter account number:")

        if let number = Int(readLine() ?? "") {
            bank.displayAccount(number)
        } else {
            print("Invalid account number!")
        }

    case 4:
        print("Enter account number:")

        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter deposit amount:")

        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.depositMoney(accountNumber: number, amount: amount)
        }, completion: { success in
            if success {
                print("Transaction completed.")
            }
        })

    case 5:
        print("Enter account number:")

        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter withdrawal amount:")

        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.withdrawMoney(accountNumber: number, amount: amount)
        }, completion: { success in
            if success {
                print("Transaction completed.")
            }
        })

    case 6:
        print("Enter sender account number:")

        guard let sender = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter receiver account number:")

        guard let receiver = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter transfer amount:")

        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.transferMoney(
                from: sender,
                to: receiver,
                amount: amount
            )
        }, completion: { success in
            if success {
                print("Money transferred successfully!")
            }
        })

    case 7:
        bank.displayAllAccounts()

    case 8:
        isRunning = false
        print("Thank you for using our banking application!")

    default:
        print("Invalid choice!")
    }
}


//CREATING OBJECTS FOR SAVINGS AND CURRENT ACCO

//let savings = SavingsAccount(accountNumber: 101, accountHolder: "Sahviya", balance: 8348, interstRate: 4.5)
//let current = CurrentAccount(accountNumber: 102, accountHolder:"Ziya", balance: 10000, overdraftLimit: 7434)
//

enum AccountType{
    case savings
    case current
}


//
////task3 --transactions
//struct Transaction {
//    let id: Int
//    let type: String
//    let amount: Double
//    let date: Date
//}
//
////testing task 3 transaction operations
//let account = SavingsAccount(
//    accountNumber: 101,
//    accountHolder: "Sahvi",
//    balance: 5000,
//    interstRate: 5.0
//)
//
//do {
//    try account.deposit(-500)
//    print("After deposit:", account.balance)
//
//    try account.withdraw(1000)
//    print("After withdrawal:", account.balance)
//
//    print("Transaction History:")
//    print(account.transactions)
//
//} catch {
//    print("Error:", error)
//}
