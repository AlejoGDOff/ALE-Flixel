package ale.flx.system;

#if js
import js.Browser.console;
#end

import haxe.Log;

@:publicFields
class AleSys
{
    static function print(log:String)
    {
        #if sys
        Sys.println(log);
        #elseif js
        console.log(log);
        #else
        Log.trace(log, null);
        #end
    }

    static function exit(code:Int)
    {
        #if sys
        Sys.exit(code);
        #end
    }
}