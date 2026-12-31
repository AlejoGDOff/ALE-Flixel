package ale.flx.util.typeLimit;

@:publicFields
abstract Number(Float) from Float to Float
{
    inline function new(val:Float)
        this = val;

    @:from
    static inline function fromInt(val:Int):Number
        return new Number(val);

    @:to
    inline function toInt():Int
        return Std.int(this);
}