package ale.flx.modding;

#if ale_hscript
#if (ALE_HS_MODULES == 'true')
import ale.hscript.module.Module;
#end

import ale.hscript.Config;
#end

class AleModding
{
    #if (ale_hscript && ALE_HS_MODULES == 'true')
    public static var SCRIPTABLE_PATH:String = 'source/';

    public static function scriptableInstance(cls:Class<Dynamic>, ?args:Array<Dynamic>):Dynamic
    {
        final oldPath:String = Config.MODULE_PATH;

        Config.MODULE_PATH = SCRIPTABLE_PATH;

        args ??= [];

        final res = try
        {
            Module.createInstance(Type.getClassName(cls), args);
        } catch(_) {
            null;
        }

        Config.MODULE_PATH = oldPath;

        return res ?? Type.createInstance(cls, args);
    }
    #end
}