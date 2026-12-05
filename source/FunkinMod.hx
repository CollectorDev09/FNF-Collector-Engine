package;

import sys.FileSystem;

class FunkinMod
{
    public static var name:String;
    public static var id:String;
    public static var desc:String;
    public static var api_ver:String;
    public static var mod_ver:String;

    public function new(_name:String)
    {
        name = _name;

        var folder = FileSystem.readDirectory('./mods/$name');
        trace(folder);
    }
}