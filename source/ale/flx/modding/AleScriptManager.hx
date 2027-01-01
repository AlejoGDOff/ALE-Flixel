package ale.flx.modding;

#if ale_hscript
import ale.hscript.interp.Scope;
import ale.hscript.Config;
#end

import ale.flx.AleG;

import haxe.io.Path;

using StringTools;

class AleScriptManager
{
    var list:Array<IAleScript> = [];

    #if ale_hscript
    var context:Scope = new Scope();

    var script:String -> Array<Dynamic> -> Scope -> Dynamic -> IAleScript = (path, args, context, superInstance) -> new AleScript(path, args, context, superInstance);
    #end
    
    public var arguments:Array<Dynamic>;
    public var superInstance:Dynamic;

    public function new(?arguments:Array<Dynamic>, ?superInstance:Dynamic)
    {
        this.arguments = arguments;
        this.superInstance = superInstance;
    }

    public function load(path:String, ?args:Array<Dynamic>)
    {
        args ??= arguments;

        #if ale_hscript
        final fullPath:String = Config.SCRIPT_PATH + path + Config.SCRIPT_EXTENSION;

        if (Config.FILE_CHECKER(fullPath))
        {
            final script = script(path, args, context, superInstance);

            if (!script.failedExecution)
                list.push(script);
        }
        #end
    }

    public function loadFolder(path:String, ?args:Array<Dynamic>, ?recursive:Bool = true)
    {
        #if ale_hscript
        final basePath:String = Config.SCRIPT_PATH + path;

        for (file in AleG.assets.readDirectory(basePath))
        {
            final fullPath:String = Path.join([basePath, file]);
            final curPath:String = Path.join([path, file]);

            if (AleG.assets.isDirectory(fullPath) && recursive)
                loadFolder(curPath, args, recursive);
            else {
                final fixed:Null<String> = checkExtension(curPath);

                if (fixed != null)
                    load(fixed, args);
            }

        }
        #end
    }

    function checkExtension(path:String):Null<String>
    {
        #if ale_hscript
        if (path.endsWith(Config.SCRIPT_EXTENSION))
            path = path.substring(0, path.length - Config.SCRIPT_EXTENSION.length);
        #end

        return path;
    }

    public function set(name:String, value:Dynamic)
        forEach(script -> script.set(name, value));

    public function call(name:String, ?args:Array<Dynamic>):Array<Dynamic>
        return arrayForEach(script -> script.call(name, args));

    public function callback(type:AleCallbackType, name:String, ?args:Array<Dynamic>):Bool
    {
        var result:Bool = true;

        forEach(script -> if (script.call(type + name, args)) result = false);

        return result;
    }

    inline function forEach(cb:IAleScript -> Void)
        for (script in list)
            if (script != null)
                cb(script);

    inline function arrayForEach(cb:IAleScript -> Dynamic):Array<Dynamic>
        return [
            for (script in list)
                if (script != null)
                    cb(script)
        ];
}


enum abstract AleCallbackType(String) from String to String
{
    var ON = 'on';
    var POST = 'post';
}