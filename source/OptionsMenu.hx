package;

import Controls.Control;
import flash.text.TextField;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.addons.display.FlxGridOverlay;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.input.keyboard.FlxKey;
import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import lime.utils.Assets;

class OptionsMenu extends MusicBeatState
{
	var selector:FlxText;
	var curSelected:Int = 0;

	var controlsStrings:Array<String> = [];

	private var grpControls:FlxTypedGroup<Alphabet>;
	var fpsControl:Alphabet;

	override function create()
	{
		var menuBG:FlxSprite = new FlxSprite().loadGraphic('assets/images/menuDesat.png');
		controlsStrings = CoolUtil.coolTextFile('controls');
		menuBG.color = 0xFFea71fd;
		menuBG.setGraphicSize(Std.int(menuBG.width * 1.1));
		menuBG.updateHitbox();
		menuBG.screenCenter();
		menuBG.antialiasing = true;
		add(menuBG);

		fpsControl = new Alphabet(0, 70 + 30, 'FPS: ${FlxG.drawFramerate}', false, false);
		fpsControl.isMenuItem = true;

		add(fpsControl);

		super.create();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.BACK)
			FlxG.switchState(new MainMenuState());
		
		if (controls.LEFT_P)
		{
			if (FlxG.updateFramerate >= 40)
				FlxG.updateFramerate -= 10;
			FlxG.drawFramerate = FlxG.updateFramerate;
		}

		if (controls.RIGHT_P)
		{
			if (FlxG.updateFramerate <= 230)
				FlxG.updateFramerate += 10;
			FlxG.drawFramerate = FlxG.updateFramerate;
		}

		fpsControl.text = 'FPS: ${FlxG.drawFramerate}';
	}
}
