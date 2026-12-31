package ale.flx;

import ale.flx.system.config.AleMain;
import ale.flx.system.AleGame;

import flixel.util.typeLimit.NextState;
import flixel.FlxG;

class AleG
{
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

    static var skipTransitionIn:Bool = false;
    static var skipTransitionOut:Bool = false;

    public static function switchState(next:NextState, ?skipTransIn:Bool, ?skipTransOut:Bool)
        FlxG.switchState(next);
}