package ale.flx.modding;

#if ale_hscript
#if (ALE_HS_MODULES == 'true')
import ale.hscript.module.Module;
#end

import ale.hscript.Config;
#end

class AleModding
{
    public function new() {}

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