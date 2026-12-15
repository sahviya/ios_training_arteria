
import Foundation

// MARK: - Lab 08: Error Handling

// An enum can be used to create our own errors.
// Here, negative is the error case.
enum InputError: Error {
    case negative
}

// throws means this function can throw an error.
// If the value is negative, we throw our custom error.
// Otherwise, we return the same value.
func squareRootInput(_ value: Int) throws -> Int {

    guard value >= 0 else {
        throw InputError.negative
    }

    return value
}

// do is used when we want to call a throwing function.
// try is required when calling a function that can throw an error.
do {
    let result = try squareRootInput(-3)
    print(result)
}

// This catch handles our custom negative error.
catch InputError.negative {
    print("Enter zero or a positive number")
}

// This catch handles any other error.
catch {
    print("Unexpected error: \(error)")
}


// MARK: - Lab 07: Closures

// A closure is a block of code that can be stored in a variable
// or passed to another function.

//let names = ["Mina", "Bo", "kai", "Apple"]
//
//// sorted() accepts a closure to decide the sorting condition.
//// Here, we compare the number of characters in each name.
//let sorted = names.sorted { left, right in
//    left.count < right.count
//}
//
//// Default sorting arranges the names in alphabetical order.
//let result = names.sorted()
//
//// Using > sorts the names in reverse alphabetical order.
//let reverseResult = names.sorted(by: >)
//
//print(reverseResult)
//print(sorted)
//print(result)
//
//
//// MARK: - Lab 06: Protocols
//
//// A protocol defines rules that a type must follow.
//// Any type adopting this protocol must provide a summary property.
//protocol Summarizable {
//    var summary: String { get }
//}
//
//// Book adopts the Summarizable protocol.
//// It provides its own implementation of the summary property.
//struct Book: Summarizable {
//    let title: String
//
//    // Computed property returns a summary using the book title.
//    var summary: String {
//        "Book: \(title)"
//    }
//}
//
//let myBook = Book(title: "Swift Basics")
//print(myBook.summary)
//
//
//// MARK: - Lab 05: Enums
//
//// An enum is used to group related values into different cases.
//// Download represents the different states of a download.
//enum Download {
//    case waiting
//    case finished(fileName: String)
//    case failed(message: String)
//}
//
//// We can pass additional values with enum cases.
//// Here, we are storing the file name with the finished case.
//let result = Download.finished(fileName: "notes.pdf")
//
//// switch checks which case is stored in the enum.
//// let is used to access the associated values.
//switch result {
//
//case .waiting:
//    print("Queued")
//
//case .finished(let file):
//    print(file)
//
//case .failed(let message):
//    print(message)
//}
//
//
//// MARK: - Lab 04: Classes and Methods
//
//// A class contains properties and methods.
//// BankAccount stores account details and provides a deposit method.
//class BankAccount {
//
//    let holder: String
//    var balance: Double
//
//    // Initializer assigns values when an object is created.
//    init(holder: String, balance: Double) {
//        self.holder = holder
//        self.balance = balance
//    }
//
//    // This method adds money to the existing balance.
//    // We first check whether the amount is greater than zero.
//    func deposit(_ amount: Double) {
//
//        if amount > 0 {
//            balance += amount
//        }
//        else {
//            print("Enter a valid amount")
//        }
//    }
//}
//
//// Creating an object of BankAccount.
//var mybank = BankAccount(holder: "ziya", balance: 73495)
//
//print(mybank.holder)
//
//// Calling the deposit method.
//mybank.deposit(40000)
//
//print(mybank.balance)
//
//
//// MARK: - Lab 03: Structures and Classes
//
//// Struct is a value type.
//// When we copy a struct, a separate copy is created.
//struct Progress {
//    var pages = 0
//    var quantity = 10
//}
//
//var first = Progress()
//var second = first
//
//// Changes made to second will not affect first.
//second.pages = 10
//second.quantity = 2
//
//print(first.pages, first.quantity)
//print(second.pages, second.quantity)
//
//
//// Class is a reference type.
//// Both variables refer to the same object.
//class Session {
//    var pages = 0
//}
//
//let a = Session()
//let b = a
//
//// Changing the value using b also affects a.
//b.pages = 10
//
//print(a.pages, b.pages)
//
//
//// Another example of a structure.
//// Point stores x and y coordinates.
//struct Point {
//    var x: Int
//    var y: Int
//}
//
//var p1 = Point(x: 1, y: 2)
//var p2 = p1
//
//// p2 is a separate copy, so p1 remains unchanged.
//p2.x = 9
//
//
//// Another example of a class.
//// Player stores the name of a player.
//class Player {
//    var name = "Rin"
//}
//
//let player1 = Player()
//let player2 = player1
//
//// Both variables refer to the same object.
//// So changing the name using player2 also changes player1.
//player2.name = "kai"
//
//
//// Student structure with an initializer and a method.
//struct Student {
//
//    var name: String
//    var marks: Int
//
//    // Initializer assigns values to the properties.
//    // self refers to the current instance.
//    init(name: String, marks: Int) {
//        self.name = name
//        self.marks = marks
//    }
//
//    // This method checks the marks and returns Pass or Fail.
//    // Ternary operator is a short form of if-else.
//    func result() -> String {
//        marks >= 40 ? "Pass" : "Fail"
//    }
//}
//
//var res = Student(name: "ziya", marks: 50)
//print(res.result())
//
//
//// MARK: - Lab 02: Optionals
//
//// An optional can store a value or nil.
//// ? is used to declare an optional variable.
//var rawRating: String? = "ziya"
//
//// Optional binding checks whether the optional has a value.
//// Int(text) tries to convert the String into an Integer.
//// Both conditions must succeed to enter the if block.
//if let text = rawRating, let rating = Int(text) {
//    print("Rating: \(rating) stars")
//}
//else {
//    print("Rating is missing or invalid")
//}
//
//// ?? is called the nil-coalescing operator.
//// If rawRating is nil, it uses the default value.
//let fallback = rawRating ?? "No rating"
//
//print(fallback)
//
//
//// MARK: - Lab 01: Variables and Constants
//
//// let is used when a value should not change.
//// var is used when a value can be changed later.
//
//let reader = "Sahviya"
//var pagesRead = 12
//
//// += adds a value to the existing variable.
//pagesRead += 8
//
//let dailyGoal = 25
//
//// This checks whether the pages read are greater than
//// or equal to the daily goal. The result is true or false.
//let goalMet = pagesRead >= dailyGoal
//
//print("Reader: \(reader)")
//print("Pages today: \(pagesRead)")
//print("Goal met: \(goalMet)")
