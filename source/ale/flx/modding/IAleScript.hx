package ale.flx.modding;

interface IAleScript
{
    public var failedExecution(default, null):Bool;

    public function set(name:String, value:Dynamic):Void;

    public function call(name:String, ?args:Array<Dynamic>):Dynamic;
}