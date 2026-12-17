import flixel.text.FlxBitmapText;
import flixel.graphics.frames.FlxBitmapFont;
import funkin.menus.FreeplaySonglist;
using StringTools;

var songs = FreeplaySonglist.get().songs; // array of song objects
var songVersions = { // each version containss s ss d a d array of song metadata objects
	v1: [], 
	v2: []
};
var selectedIndex:Int = 0; // index of the currently selected song version
var curVersionSongs:Array<ChartMetaData>; // array of song metadata for the selected version like [legacy, oldest, etc]

var selectCam = new FlxCamera();
// var wiggleShader = new CustomShader('wiggle');

var selectedVersion:String = data; // data - var from gamebreakerState.hx, like v1 or v2

var sonicHudFont:FlxBitmapFont = FlxBitmapFont.fromXNA(Assets.getBitmapData(Paths.image('hud/hudFont-v2'), true, false), "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'\"% +-:,<>");

function create() {
	// fucking hell
	for (song in songs) {
		if (song.name.contains('gamebreaker-v2')) songVersions.v2.push(song);
		else if (song.name.contains('gamebreaker-v1')) songVersions.v1.push(song);
	}
    
    curVersionSongs = (selectedVersion == "v1") ? songVersions.v1 : (selectedVersion == "v2") ? songVersions.v2 : null;
	
	FlxG.cameras.add(selectCam, false).bgColor = 0;

	add(selectBox = new FlxSprite().makeSolid(860, 100, FlxColor.BLACK)).screenCenter();
	selectBox.y -= 5;
	selectBox.alpha = 0.8;
	selectBox.camera = selectCam;

	add(selectText = new FlxBitmapText(0, 0, '<VERSION:' + curVersionSongs[selectedIndex].displayName.toUpperCase() + '>', sonicHudFont)).screenCenter();
	selectText.autoSize = false;
	selectText.alignment = 'center';
	selectText.fieldWidth = FlxG.width;
	selectText.scale.set(4, 4);
	selectText.camera = selectCam;
	selectText.screenCenter();

	// selectCam.addShader(wiggleShader);
}

function update() {
	var left = controls.LEFT_P;
    var right = controls.RIGHT_P;
    var scroll = FlxG.mouse.wheel;

    if (left || right || scroll != 0) changeItem((left ? -1 : 0) + (right ? 1 : 0) - scroll);

	if (controls.ACCEPT) enterSong(curVersionSongs[selectedIndex].name);

	if (controls.BACK) {
		CoolUtil.playMenuSFX(2);
		close();
	}

	// wiggleShader.iTime = Conductor.songPosition * 0.001;
}

function changeItem(control:Int = 0) {
    selectedIndex = FlxMath.wrap(selectedIndex + control, 0, curVersionSongs.length - 1);
	selectText.text = '<VERSION:' + curVersionSongs[selectedIndex].displayName.toUpperCase() + '>';
    trace("Current Selected: " + curVersionSongs[selectedIndex].name);
    CoolUtil.playMenuSFX('0', 0.7);
}

function enterSong(songName:String) {
	CoolUtil.playMenuSFX(1).persist = true;
	PlayState.loadSong(songName, "normal", null, null);
	FlxG.switchState(new PlayState());
}
