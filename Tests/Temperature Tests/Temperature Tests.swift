import Quantity_Test_Support
import Temperature
import Testing

enum `Temperature Tests` {}

private enum Thermal: Quantity.Kind {
    static var dimension: Quantity.Dimension { Temperature.dimension }
}

extension `Temperature Tests` {
    @Suite struct `Temperature is a kind of quantity in kelvins` {
        @Test func `Its dimension is temperature: 1`() {
            #expect(Temperature.dimension == Quantity.Dimension(temperature: 1))
        }

        @Test func `An amount given in kelvins keeps its scalar`() {
            #expect(Temperature.kelvins(2.5).underlying == 2.5)
        }

        @Test func `An amount is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Temperature.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Temperature.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Temperature.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }

        @Test func `Amounts add, scale and compare as quantity gives every kind`() {
            #expect(Quantity.Laws.addition(Temperature.self, 2.5, -1.25))
            #expect(Quantity.Laws.scaling(Temperature.self, 2.5, by: 4.0))
            #expect(Temperature.kelvins(1.0) < Temperature.kelvins(2.0))
        }

        @Test func `Amounts never mix with another kind, even one of the same dimension`() {
            #expect(Thermal.dimension == Temperature.dimension)
            #expect(ObjectIdentifier(Temperature.Value<Double>.self) != ObjectIdentifier(Tagged<Thermal, Double>.self))
        }
    }
}
