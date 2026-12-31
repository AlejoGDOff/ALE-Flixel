package ale.flx;

import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.FlxState;
import flixel.FlxBasic;
import flixel.FlxG;

import ale.flx.util.AleGroupUtil;
import ale.flx.AleG;

class AleState extends FlxState
{
    public var camGame:AleCamera;
    public var camHUD:AleCamera;

    var allowCamerasInit:Bool = true;

    override function create():Void
    {
        super.create();

        if (allowCamerasInit)
            initCameras();
    }

    function initCameras():Void
    {
		FlxG.cameras.reset(camGame = new AleCamera());
		FlxG.cameras.setDefaultDrawTarget(camGame, true);
		
		FlxG.cameras.add(camHUD = new AleCamera(), false);
    }

    public var allowMemoryCleaning:Bool = true;

    override function destroy():Void
    {
        super.destroy();

        cleanMemory();
    }

    function cleanMemory():Void
        AleG.assets.clear(allowMemoryCleaning);

    public inline function addBehind<T:FlxBasic>(target:FlxBasic, obj:T):T
        return AleGroupUtil.addBehind(this, target, obj);

    public inline function addAhead<T:FlxBasic>(target:FlxBasic, obj:T):T
        return AleGroupUtil.addAhead(this, target, obj);

    public inline function addBehindGroup<T:FlxBasic>(group:FlxTypedGroup<FlxBasic>, obj:T):T
        return AleGroupUtil.addBehindGroup(this, group, obj);

    public inline function addAheadGroup<T:FlxBasic>(group:FlxTypedGroup<FlxBasic>, obj:T):T
        return AleGroupUtil.addAheadGroup(this, group, obj);

    public inline function typedAdd<T:FlxBasic>(obj:T):T
        return AleGroupUtil.typedAdd(this, obj);

    public inline function typedInsert<T:FlxBasic>(index:Int, obj:T):T
        return AleGroupUtil.typedInsert(this, index, obj);
}