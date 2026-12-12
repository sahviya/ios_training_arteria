
import Foundation

// MARK: - Lab 09: Closures

// A closure is a block of code that can be stored in a variable.
// Here, the closure accepts two integers and returns their sum.

let add: (Int, Int) -> Int = { a, b in
    return a + b
}

// Modify the closure to accept an array of numbers
// and return the total sum.

let add1: ([Int]) -> Int = { numbers in
    var sum = 0

    for num in numbers {
        sum += num
    }

    return sum
}

// This closure checks whether a number is even.
// It returns true if divisible by 2, otherwise false.

let even: (Int) -> Bool = { num in
    guard num % 2 == 0 else {
        return false
    }

    return true
}


// MARK: - Lab 4.2: Closures with Collection Methods

let numbers = [1, 2, 3, 4, 5, 6]

// map applies the given operation to every element.
// Here, each number is multiplied by 2.
let doubled = numbers.map { number in
    number * 2
}

// filter selects only the elements that match the condition.
// $0 refers to the current element.
let evens = numbers.filter {
    $0.isMultiple(of: 2)
}

// reduce combines all elements into a single value.
// 0 is the initial value of the sum.
// partial stores the accumulated result.
let total = numbers.reduce(0) { partial, value in
    partial + value
}


// MARK: - Lab 4.3: Trailing and Escaping Closures

// A closure can be passed as an argument to a function.
// Here, using is the closure parameter.

func calculate(_ a: Int, _ b: Int,
                using operation: (Int, Int) -> Int) -> Int {
    operation(a, b)
}

// Since the closure is the last argument,
// we can write it outside the parentheses.
// This is called trailing closure syntax.
let product = calculate(6, 7) {
    $0 * $1
}

print(product)


// @escaping allows a closure to be stored
// and executed even after the function has finished.

var savedCompletion: (() -> Void)?

func register(completion: @escaping () -> Void) {
    savedCompletion = completion
}

// Registering the closure for later use.
register {
    print("This runs later")
}

// Calling the saved closure.
savedCompletion?()


// MARK: - Lab 4.4: Capturing Self and Avoiding Cycles

class ScreenController {

    // This property stores a closure.
    var onFinish: (() -> Void)?

    func configure() {

        // self refers to the current object.
        // weak self prevents the closure from strongly
        // holding the object and creating a retain cycle.
        onFinish = { [weak self] in
            self?.finish()
        }
    }

    func finish() {
        print("Finished")
    }
}
