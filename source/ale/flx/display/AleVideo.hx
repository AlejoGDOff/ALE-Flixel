package ale.flx.display;

import ale.flx.system.assets.AleVideoAsset;
import ale.flx.util.typeLimit.Number;

import flixel.graphics.FlxGraphic;
import flixel.math.FlxMath;
import flixel.FlxG;

import lime.media.VideoFrameFormat;
import lime.media.VideoSource;
import lime.media.VideoFrame;

import openfl.display.BitmapData;
import openfl.utils.ByteArray;

class AleVideo extends AleSprite
{
    final initialWidth:Null<Number>;
    final initialHeight:Null<Number>;

    public var onComplete:Void -> Void;

    var videoFrame:VideoFrame;

    public function new(?x:Float, ?y:Float, ?src:AleVideoAsset, ?play:Bool = false, ?width:Number, ?height:Number, ?looped:Bool = false)
    {
        this.looped = looped;

        initialWidth = width;
        initialHeight = height;

        super(x, y);

        videoFrame = new VideoFrame();

        dispose();

        load(src);

        if (play)
            this.play();

        FlxG.signals.focusLost.add(onFocusLost);
        FlxG.signals.focusGained.add(onFocusGained);
    }

    public function load(src:AleVideoAsset):AleVideo
    {
        dispose();

        videoSource = src.resolve();

        if (videoSource == null)
            return this;

        makeGraphic(initialWidth ?? videoSource.width, initialHeight ?? videoSource.height, 0x0);

        videoSource.onComplete.add(() -> if (onComplete != null) onComplete());

        looped = looped;
        volume = volume;
        rate = rate;

        return this;
    }

    public inline function play()
        videoSource?.play();

    public inline function pause()
        videoSource?.pause();

    public inline function resume()
        videoSource?.play();

    public inline function stop()
        videoSource?.stop();

    public var looped(default, set):Bool = false;
    function set_looped(val:Bool):Bool
    {
        if (videoSource != null)
            videoSource.loops = val ? 0x3FFFFFFF : 0;

        return looped = val;
    }

    public var volume(default, set):Float = 1;
    function set_volume(val:Float):Float
    {
        volume = FlxMath.bound(val, 0, 1);

        updateVolume();

        return volume;
    }

    public var rate(default, set):Float = 1;
    function set_rate(val:Float):Float
    {
        videoSource.rate = val;

        return rate = val;
    }

    public var time(get, set):Int;
    function get_time():Int
        return videoSource?.currentTime ?? -1;
    function set_time(val:Int):Int
        return videoSource == null ? -1 : videoSource.currentTime = val;

    public var frameRate(get, never):Float;
    inline function get_frameRate():Float
        return videoSource?.frameRate ?? -1;

    public var playing(get, never):Bool;
    inline function get_playing():Bool
        return videoSource?.playing ?? false;

    public var length(get, never):Float;
    inline function get_length():Float
        return videoSource?.length ?? -1;

    var videoSource:VideoSource;

    override function update(elapsed:Float)
    {
        updateVolume();

        super.update(elapsed);

        uploadFrame();
    }

    override function destroy()
    {
        dispose();

        super.destroy();
    }

    override function draw()
        if (videoSource != null)
            super.draw();

    function updateVolume()
        if (videoSource != null)
            videoSource.gain = FlxG.sound.muted ? 0 : FlxG.sound.applySoundCurve(volume * FlxG.sound.volume);

    var bitmapData:BitmapData;

    function uploadFrame()
    {
        if (videoSource == null || !videoSource.readFrame(videoFrame))
            return;

        final first = bitmapData == null || bitmapData.width != videoFrame.width || bitmapData.height != videoFrame.height;

        if (first)
        {
            bitmapData = new BitmapData(videoFrame.width, videoFrame.height, true, 0x0);

            loadGraphic(FlxGraphic.fromBitmapData(bitmapData, false, null, false));

            if (initialWidth != null || initialHeight != null)
            {
                setGraphicSize(initialWidth, initialHeight);

                updateHitbox();
            }
        }

        bitmapData.image.buffer.data.set(videoFrame.data.subarray(0, videoFrame.length));
        bitmapData.image.dirty = true;
        bitmapData.image.version++;

        dirty = true;
    }

    function dispose()
    {
        stop();

        makeGraphic(initialWidth ?? 1, initialHeight ?? 1, 0x0);

        videoSource?.dispose();
        videoSource = null;
    }

    var focusPlaying:Null<Bool> = null;

    function onFocusGained()
    {
        if (focusPlaying == null)
            return;

        if (focusPlaying)
            videoSource?.play();

        focusPlaying = null;
    }

    function onFocusLost()
    {
        focusPlaying = playing;

        if (focusPlaying)
            videoSource?.pause();
    }
}