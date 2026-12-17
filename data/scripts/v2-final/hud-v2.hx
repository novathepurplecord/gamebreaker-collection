import flixel.effects.FlxFlicker;
import flixel.util.FlxStringUtil;
import flixel.text.FlxBitmapText;
import flixel.graphics.frames.FlxBitmapFont;
import flixel.math.FlxPoint;

public var camSonic = new FlxCamera(0, 0, 1920, 960, 1);
var sonicHudFont = FlxBitmapFont.fromXNA(Assets.getBitmapData(Paths.image('hud/hudFont-v2-dsi'), true, false), "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'\"% +-:,<>");
var sonicHealthFont = FlxBitmapFont.fromMonospace(Assets.getBitmapData(Paths.image('hud/healthFont'), true, false), "0123456789%", FlxPoint.weak(7, 7));
var sonicLifeFont = FlxBitmapFont.fromXNA(Assets.getBitmapData(Paths.image('hud/lifeFont'), true, false), "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890*.;-=!?");

var hudXPadding:Int = 20;
var hudYPadding:Int = 40;
var ySpacing:Int = 70;

function create() {
    // new cam for hud
    FlxG.cameras.insert(camSonic, members.indexOf(camHUD), false).bgColor = 0;
    
    // text (yellow one)
    add(scoreText = new FlxBitmapText(hudXPadding, hudYPadding, 'SCORE', sonicHudFont));
    add(timeText = new FlxBitmapText(scoreText.x, scoreText.y + ySpacing, 'TIME', sonicHudFont));
    add(missesText = new FlxBitmapText(scoreText.x, timeText.y + ySpacing, 'MISSES', sonicHudFont));

    for (text in [scoreText, timeText, missesText]) {
        text.scale.set(5, 5);
        text.updateHitbox();
        text.color = FlxColor.YELLOW;
        text.autoSize = false;
        text.alignment = 'left';
        text.camera = camSonic;
    }

    // numbers (white ones)
    add(scoreNum = new FlxBitmapText(scoreText.x + 475, scoreText.y, null, sonicHudFont));
    add(timeNum = new FlxBitmapText(timeText.x + 355, timeText.y, null, sonicHudFont));
    add(missesNum = new FlxBitmapText(missesText.x + 355, missesText.y, null, sonicHudFont));

    for (num in [scoreNum, timeNum, missesNum]) {
        num.scale.set(5, 5);
        num.updateHitbox();
        num.autoSize = false;
        num.alignment = 'right';
        num.camera = camSonic;
    };

    //sonic life icon
    add(lifeIcon = new FlxSprite(scoreText.x, 0, Paths.image("hud/sonicLifeCounter-v2")));

    add(lifeText = new FlxBitmapText(lifeIcon.x + 85, 0, "PICO", sonicLifeFont));
    lifeText.color = FlxColor.YELLOW;
    lifeText.autoSize = false;
    lifeText.alignment = 'left';

    //healthbar
    add(healthNum = new FlxBitmapText(lifeIcon.x + 170, 0, null, sonicHealthFont));
    healthNum.autoSize = false;
    healthNum.alignment = 'left';

    for (num in [lifeIcon, lifeText, healthNum]) {
        num.scale.set(5, 5);
        num.updateHitbox();
        num.camera = camSonic;
    }

    lifeIcon.y = FlxG.height - lifeIcon.height - hudYPadding * 0.5; // height - something i forgot
    lifeText.y = lifeIcon.y + 5;
    healthNum.y = lifeIcon.y + lifeIcon.height - 35; // letter height * scale
}

function postCreate()
    healthBar.visible = healthBarBG.visible = iconP1.visible = iconP2.visible = scoreTxt.visible = accuracyTxt.visible = missesTxt.visible = false;

function update() if (curBeat >= 140) camSonic.zoom = CoolUtil.fpsLerp(camSonic.zoom, 1, 0.045);

function beatHit(_) if (_ >= 140 && (_ % 2 == 0)) camSonic.zoom += 0.02;

function postUpdate() {
    var curTime = FlxStringUtil.formatTime(inst.time * 0.001);
    var curHealth = Math.floor(health * 50);

    timeNum.text = curTime;
    scoreNum.text = Math.max(songScore);
    missesNum.text = misses;
    healthNum.text = curHealth + "%";

    if (curHealth <= 25) {
        FlxFlicker.flicker(healthNum, 0, 0.15, true, false, () -> healthNum.color = 0xFFE80000, () -> {
            healthNum.visible = true;
            healthNum.color = (healthNum.color == 0xFFE80000) ? FlxColor.WHITE : 0xFFE80000;
        });
    } else {
        FlxFlicker.stopFlickering(healthNum);
        healthNum.color = FlxColor.WHITE;
    }
}

function onPlayerMiss() FlxFlicker.flicker(missesText, 0, 0.15, true, false, () -> missesText.color = 0xFFE80000, () -> {
    missesText.visible = true;
    missesText.color = (missesText.color == 0xFFE80000) ? FlxColor.YELLOW : 0xFFE80000;
});