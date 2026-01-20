class Animal {
    var legs: Int
    init(legs: Int){
        self.legs = legs
    }
}

class Dog : Animal {
    func speak(){
        print("The dog barks.")
    }
}

class Cat : Animal {
    var isTame: Bool
    init(isTame: Bool, legs: Int) {
        self.isTame = isTame
        super.init(legs: legs)
    }
    func speak() {
        print("The cat meows.")
    }
}

class Poodle : Dog {
    override func speak() {
        print("The poodle barks loudly.")
    }
}

class Persian : Cat {
    override func speak() {
        print("The persian meows softly.")
    }
}

class Lion : Cat {
    override func speak() {
        print("The lion roars.")
    }
}
