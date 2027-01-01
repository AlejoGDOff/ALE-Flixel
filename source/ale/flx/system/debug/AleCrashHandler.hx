package ale.flx.system.debug;

import openfl.events.UncaughtErrorEvent;
import openfl.Lib;

import haxe.CallStack;

import ale.flx.AleG;

import flixel.FlxG;

class AleCrashHandler
{
    public function new() {}

    public function error(event:UncaughtErrorEvent)
    {
        final title:String = formatTitle();

        final error:String = 'Uncaught Error: ' + event.error;

        final message:StringBuf = new StringBuf();
        message.add(error + '\n');

        final print:StringBuf = new StringBuf();
        print.add(title + '\n\n' + error + '\n');

        for (stackItem in CallStack.exceptionStack(true))
        {
            switch (stackItem)
            {
                case FilePos(item, file, line, _):
                    message.add('\n' + formatMessageLine(item, file, line)); 

                    print.add('\n' + formatConsoleLine(file, line));

                default:
            }
        }

        FlxG.stage.window.alert(message.toString(), title);

        #if sys
        Sys.println(print);

        Sys.exit(1);
        #end
    }

    function formatTitle():String
    {
        final appMeta = Lib.application?.meta;

        return (appMeta?.get('title') ?? 'ALE Flixel') + ' ' + (appMeta?.get('version') ?? 'Unknown Version') + ' | Crash Handler';
    }

    function formatMessageLine(item:StackItem, file:String, line:Int):String
        return switch (item)
            {
                case Method(cls, func):
                    cls + '.' + func + ' - Line ' + line;

                default:
                    file + ':' + line; 
            }

    function formatConsoleLine(file:String, line:Int):String
        return file + '#' + line;
}