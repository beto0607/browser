const BaseStruct = struct { foo: f64, bar: f64 };

const AdditionalFields = struct {
    baz: u64,
};

const ExtendedStruct = struct {
    ...BaseStruct, // unpacks (destructures) BaseStruct
    ...AdditionalFields, // Alternatively, write `baz: u64` directly
});
