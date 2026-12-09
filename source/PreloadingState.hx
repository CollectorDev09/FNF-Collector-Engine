class PreloadingState extends MusicBeatState
{
    override public function create()
    {
        super.create();

        preloadAssets();
    }

    override public function update(elapsed:Float)
    {
        super.update(elapsed);     
    }

    function preloadAssets()
    {
        var songs:Array<String> = CoolUtil.coolTextFile('freeplaySonglist');

		for (i in 0...songs.length)
		{
			FlxG.sound.cache(Paths.getInst(songs[i].toLowerCase()));
            trace('song cached: ${songs[i]}');
		}

        FlxG.sound.cache(Paths.music('freakyMenu'));
        FlxG.sound.cache(Paths.music('breakfast'));
        FlxG.sound.cache(Paths.music('gameOver'));

        FlxG.sound.cache(Paths.sound('scrollMenu'));
        FlxG.sound.cache(Paths.sound('cancelMenu'));
        FlxG.sound.cache(Paths.sound('confirmMenu'));

        FlxG.sound.cache(Paths.sound('missnote1'));
        FlxG.sound.cache(Paths.sound('missnote2'));
        FlxG.sound.cache(Paths.sound('missnote3'));

        FlxG.switchState(new TitleState());
    }
}