# UserDefaultValues

## Usage

### RawRepresentable/Codable

`UserDefaultable` supports types that conform to `RawRepresentable` (whose `RawValue` types conform to `UserDefaultable`) and `Codable`, but due to Swift language restrictions, you still have to explicitly add conformance of `UserDefaultable` to your own type. The protocol requirements will be automatically synthesized for you.
