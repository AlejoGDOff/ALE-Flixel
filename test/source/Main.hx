package;

import ale.flx.system.config.AleMain;
import ale.flx.display.AleSprite;
import ale.flx.display.AleVideo;
import ale.flx.sound.AleSound;
import ale.flx.AleG;

class Main extends AleMain
{
    override function preInit()
    {
        initialState = () -> AleG.modding.instance(State);

        super.preInit();
    }
}