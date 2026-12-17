// really bAD yoshi hud recreation
import flixel.text.FlxTextBorderStyle;
graphicCache.cache(Paths.image("game/splashes/yoshi"));

var scoreWarningText:String = switch (PlayState.SONG.meta.name) {
    case 'gamebreaker-v2-gay': "/!\\ Player is GAY, Score will not be saved";
    case 'gamebreaker-v2-traced': "/!!!!\\ KILL YOURSELF KILL YOURSELF KILL YOURSELF";
    default: "/!\\ Player used Charter, Score will not be saved";
};

function postCreate() if (PlayState.chartingMode) {
    add(scoreWarning = new FunkinText(0, healthBarBG.y - 10, 1280, scoreWarningText)).camera = camHUD;
    scoreWarning.color = FlxColor.RED;
    scoreWarning.alignment = 'center';
    scoreWarning.antialiasing = true;
    scoreWarning.y -= scoreWarning.height;   
}

function update() if (PlayState.chartingMode) scoreWarning.alpha = (2 / 3) + (Math.sin(Conductor.songPosition * 0.001 * Math.PI * 0.75) / 3);
function onPlayerHit(e) e.note.splash = "yoshi";