package;

import openfl.Assets;
import sys.FileSystem;
import sys.io.File.*;
import polymod.Polymod.Framework;
import polymod.Polymod;

class Mods
{
    public static var mods:Array<FunkinMod> = [];

    public static function init() 
    {
        if (!FileSystem.isDirectory('mods/'))
        {
            trace('Creating mod folder');
            FileSystem.createDirectory('mods/');
        }

        loadMods();
    }

    public static function loadMods()
    {
       	var modDir:String = './mods'; // change this if you prefer
        // find mods inside of the mod folder you specified above
        var modList = Polymod.scan({
			modRoot: modDir
		});
        trace('mods found: ' + modList.length);

		var modIDS:Array<String> = [];
        // get the foldername of the mods polymod found and add them to the modIDS list
		for (i=>mod in modList)
			if (mod != null)
				modIDS.push(mod.id);
            
            // var MOD = new FunkinMod(modIDS[i]);
            // mods.push(MOD);
        trace(modList[0]);
  
        //initialize polymod with our found mods
		Polymod.init({
			modRoot: modDir,
			dirs: modIDS
		});

		trace(modIDS);
    }
}