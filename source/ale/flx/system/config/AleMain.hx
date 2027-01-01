package ale.flx.system.config;

import openfl.events.UncaughtErrorEvent;
import openfl.display.Sprite;
import openfl.Lib;

import ale.flx.system.debug.AleCrashHandler;
import ale.flx.system.config.AleMainState;
import ale.flx.util.typeLimit.Number;
import ale.flx.util.AleAppUtil;
import ale.flx.AleState;
import ale.flx.AleG;

import flixel.FlxState;

@:unreflective
class AleMain extends Sprite
{
    public var initialState:Void -> FlxState = AleState.new;
    public var mainState:Void -> AleMainState = AleMainState.new;

    public var windowWidth:Number = 1280;
    public var windowHeight:Number = 720;

    public var frameRate:Number = 120;

    public var crashHandler:Null<AleCrashHandler> = new AleCrashHandler();

    public function new()
    {
        AleG.main = this;

        super();

        preInit();

        init();

        postInit();
    }

    function preInit()
    {
        if (crashHandler != null)
            Lib.current.loaderInfo.uncaughtErrorEvents.addEventListener(UncaughtErrorEvent.UNCAUGHT_ERROR, crashHandler.error);
    }

    function init()
        addChild(new AleGame());
    
    function postInit() {}

    function destroy() {}

    public function preReset() {}

    public function postReset()
    {
        AleAppUtil.resize(windowWidth, windowHeight);

        AleG.init();
    }

    #if dox
    static function main() {}
    #end
}