package ale.flx.system.config;

import flixel.FlxState;

import ale.flx.AleG;

class AleMainState extends FlxState
{
    override function create()
    {
        AleG.main.postReset();

        AleG.switchState(AleG.main.initialState);
    }
}