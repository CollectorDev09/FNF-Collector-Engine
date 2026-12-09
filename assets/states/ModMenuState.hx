var modText:FlxText;

function onCreate()
{
    modText = new FlxText(40, 40);
    modText.text = "Friday Night Funkin' Mods";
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