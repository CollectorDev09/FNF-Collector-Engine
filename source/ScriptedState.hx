package;

import crowplexus.iris.Iris;
import crowplexus.iris.IrisConfig;

class ScriptedState extends MusicBeatState
{
    var state:Iris;
    public var stateName:String;
    var start:Float;
    var end:Float;

    public function new(_state:String) 
    {
        super();
        start = Sys.time();
        final rules:RawIrisConfig = {name: '$_state', autoRun: true, autoPreset: true};
		state = new Iris(FunkinUtils.parseText(Paths.scriptedState(_state)), rules);

        setVariables();
        end = Sys.time();
        var duration:Float = end - start;

        trace('Initialized State and Variables in $duration seconds');
    }

    override public function create()
    {
        state.call("onCreate");

        super.create();
        state.call("postCreate");
    }

    override public function update(elapsed:Float)
    {
        state.call("onUpdate");

        super.update(elapsed);
        state.call("postUpdate");
    }

    override function beatHit()
    {
        state.call("onBeatHit");
        super.beatHit();
    }

    override public function destroy()
    {
        state.call("onDestroy");
        super.destroy();
    }

    public function setVariables()
    {
        // Haxe related stuff
        state.set("Std", Std);
        state.set("Reflect", Reflect);
        state.set("StringTools", StringTools);
        state.set("Json", haxe.Json);
        state.set("Xml", Xml);
        state.set("Type", Type);
        state.set("Date", Date);
        state.set("Lambda", Lambda);
        state.set("Sys", Sys);

        // OpenFL & Lime related stuff
        state.set("Assets", openfl.utils.Assets);
        state.set("Application", lime.app.Application);

        // Flixel related stuff
        state.set("add", add);
        state.set("FlxG", flixel.FlxG);
        state.set("FlxSprite", flixel.FlxSprite);
        state.set("FlxBasic", flixel.FlxBasic);
        state.set("FlxCamera", flixel.FlxCamera);
        state.set("FlxEase", flixel.tweens.FlxEase);
        state.set("FlxTween", flixel.tweens.FlxTween);
        state.set("FlxSound", flixel.sound.FlxSound);
        state.set("FlxAssets", flixel.system.FlxAssets);
        state.set("FlxMath", flixel.math.FlxMath);
        state.set("FlxGroup", flixel.group.FlxGroup);
        state.set("FlxTypedGroup", flixel.group.FlxGroup.FlxTypedGroup);
        state.set("FlxSpriteGroup", flixel.group.FlxSpriteGroup);
        state.set("FlxTypeText", flixel.addons.text.FlxTypeText);
        state.set("FlxText", flixel.text.FlxText);
        state.set("FlxTimer", flixel.util.FlxTimer);

        // Engine Stuff
        state.set("Alphabet", Alphabet);
        state.set("controls", controls);
        state.set("Paths", Paths);
        state.set("FunkinUtils", FunkinUtils);
        state.set("CoolUtil", CoolUtil);
    }
}