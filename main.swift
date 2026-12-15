<<<<<<< HEAD
//import Foundation

//  
//    
////    closure with string parameters
//
//    let welcome = { (name:String) -> String in
//        return "Welcome \(name)"
//    }
//    let result = welcome("Sam")
//    print(result)
//    
//    /*losure with multiple return values -- done using tuples*/
//    
//    let cal = { (a:Int, b:Int) -> (Int,Int) in
//        return (a+b ,a*b)
//    }
//    let result = cal(10,20)
//    print("Sum: ",result.0)
//    print("Product: ",result.1)
//    
//    let mul = { (a: Int, b: Int) -> Int in
//        return a*b
//
//    }
//    let res = mul(10,20)
//    print(res)
//
//    let pri = {
//        (a: Int, b: String) -> (Int, String) in
//        return (a,"Hello \(b)")
//    }
//    let res1= pri(23,"Sam")
//    print(res1.0)
//    print(res1.1)
//
//    for i in 1...5{
//        for j in 1...i{
//            print("*",terminator: "")
//        }
//        print()
//    }
//}
//
////
////let numbers = [3,25,6,7]
//////print(a.sorted(by: >))
////
////func closureByDesc (first: Int, second: Int) -> Bool{
////    return first > second
////}
////let sortedArray = numbers.sorted(by: closureByDesc(first:second:))
////print(sortedArray)
////
////let array = [4,-5,2,3,45]
////let sortedArray2 = array.sorted(by: { $0 > $1})
////print(sortedArray2)
////
////
////let multiplied = array.map({$0 * 2})
////print(multiplied)
////
//
////let multiply = {(a: Int,b: Int) -> Int in
////    return a*b
////}
////print(multiply(2, 3))
//
//
//
//
////struct Student{
////    var name: String
////    var marks: Int
////}
////
////let students=[Student(name: "Shama", marks: 20), Student(name: "Priya", marks: 30), Student(name: "Rita", marks: 40)]
////
////let sortedBasedOnMarks = students.sorted(by: {$0.marks < $1.marks})
////
////print(sortedBasedOnMarks)
//
////var symbol = "*"
////for i in 1...5 {
////    for j in 1...i{
////        print(symbol,terminator: " ")
////    }
////    print()
////}
//
//
//
//
////Arrrays
////var names: [String] = ["Amit","RAhul","Priyanka"]
////names.append("Ram")
////names.insert("Shama", at: 3)
////names[1]="Ram"
////print(names)
////
////
////for name in names {
////    print(name.count)
////}
//
//
//
//
//
////Set -> Unique values
////var numbers: Set<Int> = [1,4,5,6,7,4]
////numbers.insert(38)
////let result = numbers.remove(1) // return type of remove is optional
////print(result!)
////print(numbers)
////print(numbers.contains(5))
//
//
//
//
////Dictonary [key value pair]
////var students = ["rahul" : 34, "Priya": 45]
////print(students["rahul"]!)
////students["Ram"] = 56 //added a new property to the dictonary
////print(students)
////
////var student: [String : Int] = ["Sam":23,"Rahul":45,"Ram":67]
////print(student)
////student.removeValue(forKey: "Shama") //removed a value from dictonary
////print(student)
////print(student.keys)
////print(student.values)
//
//
//
//
//
////Example Problem - Task
////enum Subjects: String,CustomStringConvertible{
////    case java,swift,sql
////
////    var description: String{
////        return rawValue
////    }
////}
////
////struct Student{
////    var name: String
////    var subjects: [Subjects:Int]
////}
////
////let student1 = Student(name: "Ram", subjects: [.java : 34, .swift:80, .sql:80])
////
////let student2 = Student(name: "Rahul", subjects: [.java : 35, .swift:50, .sql:40])
////
////print(student1)
////print(student2)
////
////func calculateMarks(student: Student) -> Int{
////    var totalMarks: Int = 0
////    for marks in student.subjects{
////        totalMarks += marks.value
////    }
////    return totalMarks
////}
//
////print(calculateMarks(student: student1))
//
//
//
//
//
//
//class Box: Equatable, Comparable{
//    var name: String
//    
//    init(_ name: String) {
//        self.name = name
//        print("in init")
//    }
//    
//    deinit{
//        print("Object is destroyed")
//    }
//    
//    static func == (lhs:Box, rhs:Box)-> Bool{
//            lhs.name == rhs.name
//        }
//    
//    static func < (lhs:Box, rhs:Box)-> Bool{
//        lhs.name < rhs.name
//    }
//
//}
//
//do{
//    let b1 = Box("box1")
//    let b2 = Box("box2")
//    
//    let boxes = [b1, b2]
//    let result = boxes.sorted()
//    print(result)
//
//}
//
//
//
//
////Inheritance
//class Animal{
//    func speak(){
//        print(".....")
//    }
//}
//
//class Dog: Animal{
//    override func speak(){
//        print("woof")
//    }
//}
//
//let animal: Animal=Dog()
//animal.speak()
//class Box{
//    let name:String
//    init(_ name1: String) {
//        name = name1
//        print("in init")
//    }
//    deinit{
//        print("object is destroyed")
//    }
//}
//    do{
//        let b = Box("box1")
//        let boxes=[b]
//    
//    }
//
////class Animal{
////    func speak(){
////        print("...")
////    }
////}
////class Dog : Animal{
////    override func speak(){
////        print("Bow-bow")
////    }
////}
////
////let animal:Animal=Dog()
////animal.speak()
=======
//
//  main.swift
//  Day02
//
//  Created by Samruddi Ijari on 12/12/26.
//

//import Foundation
//
//let numbers=[1,2,3,4,5,6]
//let doubled=numbers.map{number in number*2}
//let evens=numbers.filter{$0.isMultiple(of: 2)}
//let total=numbers.reduce(0) {partial,value in
//  partial+value
//}
//print(doubled)
//print(evens)
//print(total)

//4.3
func calculate(_ a:Int,_ b:Int,
               using operation:(Int,Int)->Int)->Int{
    operation(a,b)
}

let product=calculate(6,7) { $0 * $1 }
print(product)

var savedCompletion:(()->Void)?
func register(completion: @escaping () -> Void) {
    savedCompletion = completion
}

register{
    print("This runs later")
}
savedCompletion?()


//4.4 Capturing self and avoiding cycles
class ScreenController {
    var onFinish: (() -> Void)?

    func configure() {
        onFinish = { [weak self] in
            self?.finish()
        }
    }

    func finish() {
        print("Finished")
    }
}


>>>>>>> 5c55325c8df529f3ea40873c908174508312e892
