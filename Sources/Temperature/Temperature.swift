@frozen public enum Temperature {}

extension Temperature: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(temperature: 1) }
}

extension Temperature {
    public typealias Value<Scalar> = Tagged<Temperature, Scalar>

    @inlinable
    public static func kelvins<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
