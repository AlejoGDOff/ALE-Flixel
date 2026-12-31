package ale.flx.system.assets;

import flixel.util.typeLimit.OneOfTwo;

import lime.media.VideoSource;

abstract AleVideoAsset(OneOfTwo<VideoSource, String>)
{
    public inline function resolve():VideoSource
        return this is VideoSource ? this :
            this is String ? {
                final path:String = AleG.assets.video(this);

                if (path == null)
                    return null;

                final source:VideoSource = new VideoSource();

                if (!source.open(path, BGRA))
                    return null;

                source;
            } : null;
}