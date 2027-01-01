package ale.flx.modding;

#if ale_hscript
import ale.hscript.interp.Scope;
import ale.hscript.Script;

class AleScript extends Script implements IAleScript
{
    public function new(path:String, ?args:Array<Dynamic>, ?context:Scope, ?superInstance:Dynamic)
    {
        super(path, path, null, context, superInstance);

        execute();

        if (!failedExecution)
            call('new', args);
    }
}
#end