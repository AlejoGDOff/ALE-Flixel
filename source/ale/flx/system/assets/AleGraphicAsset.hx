package ale.flx.system.assets;

import flixel.graphics.frames.FlxFramesCollection;
import flixel.graphics.frames.FlxFrame;
import flixel.graphics.FlxGraphic;

import ale.flx.util.typeLimit.OneOfSix;

import openfl.display.BitmapData;

abstract AleGraphicAsset(OneOfSix<FlxGraphic, String, BitmapData, Class<BitmapData>, FlxFrame, FlxFramesCollection>)
{
    public inline function resolve():FlxGraphic
        return this is FlxGraphic ? this :
            this is String ? AleG.assets.image(this) :
            this is BitmapData ? FlxGraphic.fromBitmapData(this) :
            this is Class ? FlxGraphic.fromClass(this) :
            this is FlxFrame ? FlxGraphic.fromFrame(this) :
            this is FlxFramesCollection ? FlxGraphic.fromFrames(cast this) :
            null;
}