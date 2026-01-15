struct  Car {
    let model: String
    let numberOfSeats: Int
    private(set) var currentGear: Int

    init(model: String, numberOfSeats: Int, currentGear: Int) {
        self.model = model
        self.numberOfSeats = numberOfSeats
        // validate initial gear 
        if (1...10).contains(currentGear) {
            self.currentGear = currentGear
        } else {
            self.currentGear = 1 // default to gear 1 if invalid
        }
    }

    

    mutating func changeGear(up: Bool) {
        if up {
            if currentGear < 10 {
                currentGear += 1
            }
        } else {
            if currentGear > 1 {
                currentGear -= 1
            }
        }
    }
    
}

var myCar = Car(model: "Sedan", numberOfSeats: 5, currentGear: 3)
print("Initial Gear: \(myCar.currentGear)") // Output: Initial Gear: 3
myCar.changeGear(up: true)
print("Gear after shifting up: \(myCar.currentGear)") // Output: Gear after shifting up: 4
myCar.changeGear(up: false)
print("Gear after shifting down: \(myCar.currentGear)") // Output: Gear after shifting down: 3