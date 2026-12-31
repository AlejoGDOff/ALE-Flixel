package ale.flx.modding;

#if ale_hscript
#if (ALE_HS_MODULES == 'true')
import ale.hscript.module.Module;
#end
#end

class AleModding
{
    #if (ale_hscript && ALE_HS_MODULES == 'true')
    public static function scriptableInstance(cls:Class<Dynamic>, ?args:Array<Dynamic>):Dynamic
    {
        args ??= [];

        final res = try
        {
            Module.createInstance(Type.getClassName(cls), args);
        } catch(_) {
            null;
        }

        return res ?? Type.createInstance(cls, args);
    }
    #end
}