package;

import ale.flx.modding.AleScriptManager;

import ale.flx.display.AleSprite;

class State extends ale.flx.AleState implements ale.flx.modding.IAleScripted
{
    public var scripts:AleScriptManager;

    public function new()
    {
        super();

        scripts = new AleScriptManager(this);
        scripts.loadFolder('scripts');
    }

    override function create()
    {
        if (scripts.callback(ON, 'Create'))
            super.create();

        scripts.callback(POST, 'Create');
    }

    override function update(elapsed:Float)
    {
        if (scripts.callback(ON, 'Update', [elapsed]))
            super.update(elapsed);

        scripts.callback(POST, 'Update', [elapsed]);
    }

    override function draw()
    {
        if (scripts.callback(ON, 'Draw'))
            super.draw();

        scripts.callback(POST, 'Draw');
    }
}