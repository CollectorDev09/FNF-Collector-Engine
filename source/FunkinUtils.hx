import lime.utils.Assets;
import haxe.DynamicAccess;
import haxe.Json;
import sys.io.File.*;

class FunkinUtils
{
    public static function parseJSON(path:String)
    {
        var json = Json.parse(Assets.getText('$path'));
        return json;
    }

    public static function parseText(path:String)
    {
        var text = Assets.getText('$path');
        return text;
    }

    public static function parseScript(path:String)
    {
        var text = Assets.getText('$path');
        return text;
    }

    public static function getAverage(array:Array<Float>) 
    {
        var sum:Float = 0;
        var average:Float = 0;

        for (number in array)
        {
            sum += number;
        }

        average = sum/array.length;
        return average;
    }

    public static function playMenuSound(sound:String)
    {
        FlxG.sound.play(Paths.sound('${sound}Menu'));
    }
}