package ale.flx.math;

@:publicFields
abstract AleNumber(Float) from Float to Float
{
    inline function new(val:Float)
        this = val;

    @:from
    static inline function fromInt(val:Int):AleNumber
        return new AleNumber(val);

    @:to
    inline function toInt():Int
        return Std.int(this);
}