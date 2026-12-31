package;

import ale.flx.AleState;

import flixel.FlxSprite;

class State extends AleState
{
    public function new(arg:String)
    {
        super();

        trace(arg);
    }

    override function create()
    {
        super.create();

        add(new FlxSprite(100, 100).makeGraphic(100, 100));
    }
}