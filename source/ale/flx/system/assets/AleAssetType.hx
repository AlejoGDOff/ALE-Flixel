package ale.flx.system.assets;

enum abstract AleAssetType(String) from String to String
{
    var IMAGE = 'image';
    var FONT = 'font';
    var AUDIO = 'audio';
    var STREAMED_AUDIO = 'streamedAudio';
    var VIDEO = 'video';
}