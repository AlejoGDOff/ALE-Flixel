package ale.flx.system.debug;

import ale.flx.util.AleColorUtil.colorToAnsi;
import ale.flx.system.AleSys;

import flixel.util.typeLimit.OneOfTwo;
import flixel.util.FlxColor;
import flixel.FlxG;

import haxe.PosInfos;

class AleLogs
{
    var config:Map<String, AleLogsConfig>;

    public function new()
        config = [
            ERROR => {
                title: 'ERROR',
                color: 0xFFFF5555
            },
            WARNING => {
                title: 'WARNING',
                color: 0xFFFFA500
            },
            DEPRECATED => {
                title: 'DEPRECATED',
                color: 0xFF8000
            },
            TRACE => {
                title: 'TRACE',
                color: 0xFFFFFFFF
            },
            MISSING_FILE => {
                title: 'MISSING FILE',
                color: 0xFFFF7F00
            },
            MISSING_FOLDER => {
                title: 'MISSING FOLDER',
                color: 0xFFFF7F00
            }
        ];

    public function print(text:Dynamic, ?type:AleLogsType = TRACE, ?pos:PosInfos)
    {
        final data:AleLogsConfig = config[type] ?? config[TRACE];

        AleSys.print(colorToAnsi(data.title, data.color) + colorToAnsi(' | ' + Date.now().toString().split(' ')[1] + ' | ', 0xFF505050) + (pos == null ? '' : colorToAnsi(pos.fileName + ':' + pos.lineNumber + ': ', 0xFF888888)) + text);
    }

    public function popUp(title:String, message:String, ?type:AleLogsType)
    {
        print(title + ' | ' + message, type);

        FlxG.stage.window.alert(message, title);
    }
}

typedef AleLogsConfig = {
    ?title:String,
    ?color:FlxColor
}

enum abstract AleLogsType(String) from String to String
{
    var TRACE = 'trace';
    var ERROR = 'error';
    var WARNING = 'warning';
    var MISSING_FILE = 'missing_file';
    var MISSING_FOLDER = 'missing_folder';
    var DEPRECATED = 'deprecated';
}