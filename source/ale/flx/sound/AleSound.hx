package ale.flx.sound;

import ale.flx.system.assets.AleSoundAsset;

import flixel.sound.FlxSound;
import flixel.FlxG;

class AleSound extends FlxSound
{
    public function new(?src:AleSoundAsset, ?volume:Float = 1, ?looped:Bool = false, ?addToFrontend:Bool = true)
    {
        super();

        loadEmbedded(src.resolve(), looped);

        this.volume = volume;
        
        if (addToFrontend)
        {
            FlxG.sound.defaultSoundGroup.add(this);
            FlxG.sound.list.add(this);
        }
    }
}