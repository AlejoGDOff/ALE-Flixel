package ale.flx;

import flixel.system.FlxAssets.FlxShader;
import flixel.graphics.frames.FlxFrame;
import flixel.math.FlxMatrix;
import flixel.util.FlxColor;
import flixel.FlxCamera;
import flixel.FlxG;

import openfl.filters.ShaderFilter;
import openfl.geom.ColorTransform;
import openfl.display.BitmapData;
import openfl.display.BlendMode;

class AleCamera extends FlxCamera
{
	public function new(?x:Float, ?y:Float, ?width:Int, ?height:Int, ?zoom:Float)
	{
		super(x, y, width, height, zoom);

		bgColor = FlxColor.TRANSPARENT;
	}
	
    override function set_angle(value:Float):Float
    {
        angle = value;

        return angle;
    }

	override public function drawPixels(?frame:FlxFrame, ?pixels:BitmapData, matrix:FlxMatrix, ?transform:ColorTransform, ?blend:BlendMode, ?smoothing:Bool = false, ?shader:FlxShader):Void
	{
        if (!FlxG.renderBlit && angle != 0)
        {
            matrix.translate(-width / 2, -height / 2);

            final rad:Float = angle * Math.PI / 180;

            matrix.rotateWithTrig(Math.cos(rad), Math.sin(rad));

            matrix.translate(width / 2, height / 2);
        }
        
        super.drawPixels(frame, pixels, matrix, transform, blend, smoothing, shader);
    }

    public var shaders(default, set):Array<FlxShader> = [];
    function set_shaders(value:Array<FlxShader>):Array<FlxShader>
    {
		filters = [for (shader in value) new ShaderFilter(shader)];

        return shaders = value;
    }

    public function addShader(shader:FlxShader)
    {
        shaders.push(shader);

        shaders = shaders;
    }

    public function removeShader(shader:FlxShader)
    {
        shaders.remove(shader);

        shaders = shaders;
    }
}