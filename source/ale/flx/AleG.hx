package ale.flx;

import ale.flx.system.assets.AleMusicAsset;
import ale.flx.system.assets.AleAssets;
import ale.flx.system.config.AleMain;
import ale.flx.system.debug.AleLogs;
import ale.flx.system.AleGame;

import ale.flx.modding.AleModding;

import flixel.util.typeLimit.NextState;
import flixel.sound.FlxSoundGroup;
import flixel.FlxG;

class AleG
{
    public static var assets:AleAssets;
    public static var logs:AleLogs;

    public static var modding:AleModding;

    static var skipTransitionIn:Bool = false;
    static var skipTransitionOut:Bool = false;

    @:unreflective
    @:allow(ale.flx.system.config.AleMain)
    static function init()
    {
        assets = new AleAssets();
        logs = new AleLogs();
        
        modding = new AleModding();

        skipTransitionIn = false;
        skipTransitionOut = false;
    }

    public static var main(default, set):AleMain;
    static function set_main(val:AleMain):AleMain
    {
        if (main != null)
            throw 'Project\'s "main" can\'t be reassigned';

        return main = val;
    }

    public static var game(get, never):AleGame;
    static function get_game():AleGame
        return cast FlxG.game;

    public static function reset()
    {
        main.preReset();

        FlxG.resetGame();
    }

    public static function switchState(next:NextState, ?skipTransIn:Bool, ?skipTransOut:Bool)
        FlxG.switchState(next);

    public static function playMusic(src:AleMusicAsset, ?volume:Float = 1, ?looped:Bool = true, ?group:FlxSoundGroup)
        FlxG.sound.playMusic(src.resolve(), volume, looped, group);
}