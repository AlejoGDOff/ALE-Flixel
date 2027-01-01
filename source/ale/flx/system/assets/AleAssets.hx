package ale.flx.system.assets;

import ale.flx.AleG;

import flixel.graphics.FlxGraphic;
import flixel.util.FlxDestroyUtil;
import flixel.FlxG;

import openfl.display.BitmapData;
import openfl.utils.Assets;
import openfl.media.Sound;

import lime.utils.Bytes;

#if sys
import sys.FileSystem;
import sys.FileStat;
#end

#if cpp
import cpp.vm.Gc;
#end

class AleAssets
{
    @:access(openfl.display.BitmapData)
    public function new()
    {
        library = new AleAssetsLibrary(['assets']);

        config = [];

        final image:AleAssetsConfig<FlxGraphic> = {
            prefix: 'images/',
            suffix: '.png',
            get: (path, _) -> {
                final img = library.getImage(path);

                if (img == null)
                    return null;

                final btm = BitmapData.fromImage(img);

                if (btm.image != null && FlxG.stage.context3D != null)
                {
                    btm.lock();
                    btm.getTexture(FlxG.stage.context3D);
                    btm.getSurface();
                    btm.disposeImage();

                    btm.image.data = null;
                    btm.image = null;
                    
                    btm.readable = true;
                }

                final grp:FlxGraphic = FlxGraphic.fromBitmapData(btm, false, path);
                grp.persist = true;
                grp.destroyOnNoUse = false;

                return grp;
            }
        };

        addType(IMAGE, image);

        final font:AleAssetsConfig<String> = {
            prefix: 'fonts/',
            get: (path, _) -> path
        };

        addType(FONT, font);

        final video:AleAssetsConfig<String> = {
            prefix: 'videos/',
            suffix: '.mp4',
            get: (path, _) -> path
        };

        addType(VIDEO, video);

        final audio:AleAssetsConfig<Sound> = {
            suffix: '.ogg',
            get: (id, _) -> library.getSound(id)
        };

        addType(AUDIO, audio);
        
        final streamedAudio:AleAssetsConfig<Sound> = {
            suffix: '.ogg',
            get: (id, _) -> library.getStreamedSound(id)
        };

        addType(STREAMED_AUDIO, streamedAudio);
    }

    public var library(get, set):AleAssetsLibrary;
    function get_library():AleAssetsLibrary
        return cast Assets.getLibrary('default');

    function set_library(lib:AleAssetsLibrary):AleAssetsLibrary
    {
        Assets.registerLibrary('default', lib);

        return lib;
    }

    public var config(default, null):Map<String, AleAssetsConfig<Dynamic>>;
    
    function addType<T>(id:String, data:AleAssetsConfig<T>):AleAssetsConfig<T>
    {
        data.suffix ??= '';
        data.prefix ??= '';
        data.check ??= true;
        data.cache ??= [];

        config[id] = data;

        return data;
    }

    public function clear(cleanAll:Bool, ?permanent:Bool = false)
    {
        if (config == null)
            return;

        for (obj in config)
            if (cleanAll || obj.forceCleaning)
                for (id in obj.cache.keys())
                {
                    var result:Dynamic = obj.cache[id];

                    if (!result.permanent || permanent)
                    {
                        if (result.content is IFlxDestroyable)
                        {
                            @:privateAccess
                            FlxG.bitmap._cache.remove(id);

                            FlxDestroyUtil.destroy(result.content);
                        }

                        obj.cache.remove(id);
                    }
                }

        FlxG.bitmap.clearUnused();
        FlxG.bitmap.clearCache();

        #if cpp
        Gc.run(true);
        Gc.compact();
        #end
    }

    public function getPath(path:String):Null<String>
        return library.getPath(path);
    
    public function exists(path:String):Bool
        return library.exists(path, null);

    public function getContent(path:String):Null<String>
        return library.getText(path);

    public function getBytes(path:String):Null<Bytes>
        return library.getBytes(path);

    public function isDirectory(path:String):Bool
    {
        #if sys
        final fullPath:String = getPath(path);

        return fullPath == null ? false : FileSystem.isDirectory(fullPath);
        #else
        return false;
        #end
    }

    public function readDirectory(path:String, ?recursive:Bool = false):Array<String>
    {
        var result:Array<String> = [];

        #if sys
        for (folder in library.roots)
        {
            var finalPath:String = folder + '/' + path;

            if (FileSystem.exists(finalPath) && FileSystem.isDirectory(finalPath))
            {
                result = result.concat(AleFile.readDirectory(finalPath));

                if (!recursive && result.length > 0)
                    break;
            }
        }
        
        result.sort((a, b) -> return Reflect.compare(a, b));
        #end

        return result;
    }

    public function stat(path:String, ?missingPrint:Bool = true):Null< #if sys FileStat #else Dynamic #end >
    {
        #if sys
        if (exists(path))
            return FileSystem.stat(getPath(path));

        if (missingPrint)
            AleG.logs.print(path, MISSING_FILE);
        #end

        return null;
    }

    public function time(path:String, ?missingPrint:Bool):Null<Float>
        return stat(path, missingPrint)?.mtime?.getTime();

    public function get(file:String, type:String, persist:Bool = false, missingPrint:Bool = true, ?args:Array<Dynamic>, ?cache:Bool = true):Null<Dynamic>
    {
        final data = config[type];

        if (data == null)
            return null;

        final path:String = data.prefix + file + data.suffix;

        if (data.cache.exists(path))
            return data.cache[path].content;

        if (data.check && !exists(path))
        {
            if (missingPrint)
                AleG.logs.print(path, MISSING_FILE);

            return null;
        }

        final res = data.get(path, args);

        if (cache && res != null)
            data.cache[path] = {
                content: res,
                persist: persist
            };

        return res;
    }

    public function image(path:String, ?persist:Bool, ?missingPrint:Bool):Null<FlxGraphic>
        return get(path, IMAGE, persist, missingPrint);

    public function audio(path:String, ?persist:Bool, ?missingPrint:Bool):Null<Sound>
        return get(path, AUDIO, persist, missingPrint);

    public function streamedAudio(path:String, ?persist:Bool, ?missingPrint:Bool):Null<Sound>
        return get(path, STREAMED_AUDIO, persist, missingPrint);

    public function sound(path:String, ?persist:Bool, ?missingPrint:Bool):Null<Sound>
        return audio('sounds/' + path, persist, missingPrint);

    public function music(path:String, ?persist:Bool, ?missingPrint:Bool):Null<Sound>
        return streamedAudio('music/' + path, persist, missingPrint);

    public function font(path:String, ?persist:Bool, ?missingPrint:Bool):Null<String>
        return get(path, FONT, persist, missingPrint);

    public function video(path:String, ?persist:Bool, ?missingPrint:Bool):Null<String>
        return get(path, VIDEO, persist, missingPrint);
}


typedef AleAssetsConfig<T> = {
    ?suffix:String,
    ?prefix:String,
    ?check:Bool,
    ?cache:Map<String, AleAssetsCache<T>>,
    ?forceCleaning:Bool,
    get:String -> Null<Array<Dynamic>> -> T
}

typedef AleAssetsCache<T> = {
    content:T,
    ?persist:Bool
}


enum abstract AleAssetType(String) from String to String
{
    var IMAGE = 'image';
    var FONT = 'font';
    var AUDIO = 'audio';
    var STREAMED_AUDIO = 'streamedAudio';
    var VIDEO = 'video';
}