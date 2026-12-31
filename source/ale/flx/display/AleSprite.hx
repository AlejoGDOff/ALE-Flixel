package ale.flx.display;

import ale.flx.system.assets.AleGraphicAsset;

import flixel.FlxSprite;

class AleSprite extends FlxSprite
{
    public function new(?x:Float, ?y:Float, ?graphic:AleGraphicAsset)
        super(x, y, graphic.resolve());
}