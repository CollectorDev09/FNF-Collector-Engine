package;

import flixel.FlxGame;
import openfl.display.FPS;
import openfl.display.Sprite;

class Main extends Sprite
{
	public function new()
	{
		super();
		
		addChild(new FlxGame(0, 0, PreloadingState));

		#if !mobile
		addChild(new FPS_Mem(10, 3, 0xFFFFFF));
		#end
	}
}
