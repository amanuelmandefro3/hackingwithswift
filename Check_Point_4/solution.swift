enum SqrtError : Error {
    case outBound
    case noRoot
}

func sqrt(_ x: Int) throws -> Int {
    if x < 1 || x > 100_000{
        throw SqrtError.outBound
    }
    for i in 0...100 {
        if i * i == x {
            return i
        }
    }
    throw SqrtError.noRoot
    
}


do {
   let result = try sqrt(100)
    print("Square of 100 is \(result)")
    let sqrThree = try sqrt(3)
     print("Square of 3 is \(sqrThree)")
//    The following line is not going to run at all
    let sqrt100001 = try sqrt(100_001)
    print("Square of 100_001 is \(sqrt100001)")
    
}catch SqrtError.outBound{
    print("Number is out of bound")
} catch SqrtError.noRoot{
    print("Number does not have a square root")
}catch{
    print("Unexpected error happened")
}
