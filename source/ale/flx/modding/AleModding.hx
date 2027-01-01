package ale.flx.modding;

#if ale_hscript
#if (ALE_HS_MODULES == 'true')
import ale.hscript.module.Module;
#end

import ale.hscript.Config;
#end

import ale.flx.AleG;

class AleModding
{
    public function new()
    {
        #if ale_hscript
        Config.reset();

        Config.FILE_TIME = id -> AleG.assets.time(id);
        Config.FILE_CHECKER = id -> AleG.assets.exists(id);
        Config.FILE_READER = id -> AleG.assets.getContent(id);

        Config.SCRIPT_TRACE = (name, line, texts) -> AleG.logs.print(texts.join(', '), {fileName: name, lineNumber: line, methodName: '', className: ''});

        Config.ERROR_HANDLER = (name, error) -> AleG.logs.print(name + ': ' + error?.toString() ?? Std.string(error), ERROR, null);

        #if (ALE_HS_MODULES == 'true')
        Module.reset();
        #end
        #end
    }

    public function instance(cls:Class<Dynamic>, ?args:Array<Dynamic>):Dynamic
    {
        args ??= [];

        #if (ale_hscript && ALE_HS_MODULES == 'true')
        final res = try
        {
            Module.createInstance(Type.getClassName(cls), args);
        } catch(_) {
            null;
        }

        return res ?? Type.createInstance(cls, args);
        #else
        return Type.createInstance(cls, args);
        #end
    }
}