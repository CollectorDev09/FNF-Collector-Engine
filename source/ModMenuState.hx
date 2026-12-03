package;

class ModMenuState extends MusicBeatState
{
    public var text:FlxText;

    override public function create() 
    {
        text = new FlxText();
        for (folder in Mods.modFolders)
        {
            text.text += '$folder\n';
        }
        text.setFormat("VCR OSD Mono", 32, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        text.antialiasing = true;
        add(text);
        text.screenCenter();

        super.create();
    }

    override public function update(elapsed:Float)
    {
		if (controls.BACK)
		{
			FlxG.sound.play('assets/sounds/cancelMenu' + TitleState.soundExt);
			FlxG.switchState(new MainMenuState());
		}

        super.update(elapsed);
    }
}