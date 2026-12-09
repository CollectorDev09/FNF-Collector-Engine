import flixel.util.FlxColor;

var modText:FlxText;

function onCreate()
{
	var bg:FlxSprite = new FlxSprite(-80).loadGraphic('assets/images/menuBG.png');
	bg.scrollFactor.x = 0;
	bg.scrollFactor.y = 0.18;
	bg.setGraphicSize(Std.int(bg.width * 1.1));
	bg.updateHitbox();
	bg.screenCenter();
	bg.antialiasing = true;
	add(bg);

    modText = new FlxText(40, 40);
    modText.text = "Friday Night Funkin' Mods";
    modText.setFormat("VCR OSD Mono", 16, 0xFFFFFF, LEFT, FlxTextBorderStyle.OUTLINE, 0x000000);
}

function postCreate()
{
    add(modText);
}

function onUpdate()
{
	if (controls.BACK)
	{
		FlxG.sound.play('assets/sounds/cancelMenu.ogg');
		FlxG.switchState(new MainMenuState());
	}
}

function postUpdate()
{
    
}

function onBeatHit()
{
    
}