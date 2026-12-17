import flixel.effects.FlxFlicker;
import flixel.util.FlxStringUtil;
import flixel.text.FlxBitmapText;
import flixel.graphics.frames.FlxBitmapFont;
import flixel.math.FlxPoint;

public var camSonic = new FlxCamera(0, 0, 1920, 960, 1);
var sonicHudFont = FlxBitmapFont.fromXNA(Assets.getBitmapData(Paths.image('hud/hudFont'), true, false), "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'\"% +-.,");

var hudPadding:Int = 67;
var ySpacing:Int = 64;

function create() {
    //new cam for hud
    FlxG.cameras.insert(camSonic, members.indexOf(camHUD), false).bgColor = 0;

    //text (yellow one)
    add(scoreText = new FlxBitmapText(hudPadding, hudPadding, 'SCORE', sonicHudFont));
    add(timeText = new FlxBitmapText(scoreText.x, scoreText.y + ySpacing, 'TIME', sonicHudFont));
    add(missesText = new FlxBitmapText(scoreText.x, timeText.y + ySpacing, 'MISSES', sonicHudFont));

    for (text in [scoreText, timeText, missesText]) {
        text.scale.set(4, 4);
        text.updateHitbox();
        text.color = 0xFFFCFC00;
        text.autoSize = false;
        text.alignment = 'left';
        text.camera = camSonic;
    }

    //numbers (white ones)
    add(scoreNum = new FlxBitmapText(scoreText.x + 370, scoreText.y, null, sonicHudFont));
    //scoreNum.fieldWidth = FlxG.width;
    add(timeNum = new FlxBitmapText(timeText.x + 245, timeText.y, null, sonicHudFont));
    add(missesNum = new FlxBitmapText(missesText.x + 340, missesText.y, null, sonicHudFont));

    for (num in [scoreNum, timeNum, missesNum]) {
        num.scale.set(4, 4);
        num.updateHitbox();
        num.autoSize = false;
        num.alignment = 'right';
        num.camera = camSonic;
    };

    //sonic life icon
    add(lifeIcon = new FlxSprite(67, 0, Paths.image("hud/sonicLifeCounter")));

    //healthbar
    add(healthNum = new FlxBitmapText(0, 0, null, sonicHudFont));
    healthNum.autoSize = false;
    healthNum.alignment = 'left';
    
    for (num in [healthNum, lifeIcon]) {
        num.scale.set(4, 4);
        num.updateHitbox();
        num.camera = camSonic;
    }

    lifeIcon.y = FlxG.height - lifeIcon.height - hudPadding; // height - something i forgot
    healthNum.setPosition(lifeIcon.x + lifeIcon.width, lifeIcon.y + lifeIcon.height - 44); // 44 - letter height * scale
}

function postCreate()
    healthBar.visible = healthBarBG.visible = iconP1.visible = iconP2.visible = scoreTxt.visible = accuracyTxt.visible = missesTxt.visible = false;

function update() if (curBeat >= 140) camSonic.zoom = CoolUtil.fpsLerp(camSonic.zoom, 1, 0.045);

function beatHit(_) if (_ >= ((PlayState.SONG.meta.name == 'gamebreaker-v1-impersonator') ? 146 : 140) && _ % 2 == 0) camSonic.zoom += 0.03;

function postUpdate() {
    var curTime = FlxStringUtil.formatTime(inst.time * 0.001);
    var curHealth = Math.floor(health * 50);

    timeNum.text = curTime;
    scoreNum.text = Math.max(songScore);
    missesNum.text = misses;
    healthNum.text = curHealth + "%";

    if (curHealth <= 25) FlxFlicker.flicker(healthNum, 0, 0.4, true, false);
    else {
        FlxFlicker.stopFlickering(healthNum);
        healthNum.visible = true;
    }
}

function onPlayerMiss() FlxFlicker.flicker(missesText, 0, 0.4, true, false);