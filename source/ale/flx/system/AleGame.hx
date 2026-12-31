package ale.flx.system;

import flixel.FlxGame;
import flixel.FlxG;

import ale.flx.AleG;

class AleGame extends FlxGame
{
    public function new()
        super(AleG.main.windowWidth, AleG.main.windowHeight, AleG.main.mainState, AleG.main.frameRate, AleG.main.frameRate, true);

    override function update()
    {
        if (FlxG.keys.justPressed.N && FlxG.keys.pressed.SHIFT && FlxG.keys.pressed.CONTROL)
            AleG.reset();

        super.update();
    }
}