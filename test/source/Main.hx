package;

import ale.flx.system.config.AleMain;

class Main extends AleMain
{
    override function preInit()
    {
        initialState = () -> scriptableInstance(State, ['ola']);

        super.preInit();
    }
}