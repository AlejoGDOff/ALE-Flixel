package ale.flx.system.assets;

import flixel.util.typeLimit.OneOfTwo;

import openfl.media.Sound;

abstract AleSoundAsset(OneOfTwo<Sound, String>)
{
    public inline function resolve():Sound
        return this is Sound ? this :
            this is String ? AleG.assets.sound(this) :
            null;
}