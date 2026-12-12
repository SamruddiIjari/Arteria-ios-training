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


