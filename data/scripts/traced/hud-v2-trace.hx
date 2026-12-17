import flixel.effects.FlxFlicker;
import flixel.util.FlxStringUtil;
import flixel.text.FlxBitmapText;
import flixel.graphics.frames.FlxBitmapFont;
import flixel.math.FlxPoint;

var camSonic = new FlxCamera(0, 0, 1920, 960, 1);
var sonicHudFont = FlxBitmapFont.fromXNA(Assets.getBitmapData(Paths.image('hud/hudFont-v2'), true, false), "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'\"% +-:,<>");
var sonicHealthFont = FlxBitmapFont.fromMonospace(Assets.getBitmapData(Paths.image('hud/healthFont'), true, false), "0123456789%", FlxPoint.weak(7, 7));

function create() {
    //new cam for hud
    FlxG.cameras.insert(camSonic, members.indexOf(camHUD), false).bgColor = 0;

    //text (yellow one)
    add(scoreText = new FlxBitmapText(130, 90, 'GAME', sonicHudFont)).camera = camSonic;
    add(timeText = new FlxBitmapText(scoreText.x - 12, scoreText.y + 65, 'BREAKER', sonicHudFont)).camera = camSonic;
    add(missesText = new FlxBitmapText(scoreText.x + 12, timeText.y + 62, 'T', sonicHudFont)).camera = camSonic;

    for (text in [scoreText, timeText, missesText]) {
        text.scale.set(4, 4);
        text.color = FlxColor.YELLOW;
    }

    //sonic life icon
    add(lifeIcon = new FlxSprite(55, 800, Paths.image("hud/sonicLifeCounter-v2"))).camera = camSonic;

    //numbers (white ones)
    add(scoreNum = new FlxBitmapText(scoreText.x + 350, scoreText.y, 'scor', sonicHudFont)).camera = camSonic;
    scoreNum.autoSize = false;
    scoreNum.alignment = 'right';
    add(timeNum = new FlxBitmapText(timeText.x + 190, timeText.y, 'tim', sonicHudFont)).camera = camSonic;
    add(missesNum = new FlxBitmapText(missesText.x + 230, missesText.y, 'miss', sonicHudFont)).camera = camSonic;

    //healthbar
    add(healthNum = new FlxBitmapText(lifeIcon.x + 145, 852, 'heal', sonicHealthFont)).camera = camSonic;
    healthNum.scale.set(0.95, 0.95);

    for (num in [scoreNum, timeNum, missesNum]) num.scale.set(4, 4);
}

function postCreate() {
    //hidin everything
    healthBar.visible = healthBarBG.visible = iconP1.visible = iconP2.visible = false;
    scoreTxt.visible = accuracyTxt.visible = missesTxt.visible = false;
}

function update() if (curBeat >= 140) camSonic.zoom = CoolUtil.fpsLerp(camSonic.zoom, 1, 0.045);

function beatHit(_) if (_ >= 140 && _ % 2 == 0) camSonic.zoom += 0.03;

function postUpdate() {
    var curTime = FlxStringUtil.formatTime(inst.time);
    var curHealth = Math.floor(health * 50);
    timeNum.text = curTime;
    scoreNum.text = songScore;
    missesNum.text = misses;
    healthNum.text = curHealth + "%";
}

function onPlayerMiss() FlxFlicker.flicker(missesText, 0, 0.15, true, false, () -> missesText.color = FlxColor.RED, () -> {
    missesText.visible = true;
    missesText.color = (missesText.color == FlxColor.RED) ? FlxColor.YELLOW : FlxColor.RED;
});