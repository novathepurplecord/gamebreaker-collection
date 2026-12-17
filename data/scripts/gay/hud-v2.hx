import flixel.effects.FlxFlicker;
import flixel.util.FlxStringUtil;
import funkin.backend.utils.DiscordUtil;
import flixel.text.FlxBitmapText;
import flixel.graphics.frames.FlxBitmapFont;
import flixel.math.FlxPoint;

public var camSonic = new FlxCamera(0, 0, 1920, 960, 1);
var sonicHudFont = FlxBitmapFont.fromXNA(Assets.getBitmapData(Paths.image('hud/hudFont-v2'), true, false), "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'\"% +-:,<>");
var sonicHealthFont = FlxBitmapFont.fromMonospace(Assets.getBitmapData(Paths.image('hud/healthFont'), true, false), "0123456789%", FlxPoint.weak(7, 7));
var sonicLifeFont = FlxBitmapFont.fromXNA(Assets.getBitmapData(Paths.image('hud/lifeFont'), true, false), "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890*.;-=!?");

var gayShader2 = new CustomShader("gay");

var hudPadding:Int = 67;
var ySpacing:Int = 50;

function create() {
    // new cam for hud
    FlxG.cameras.insert(camSonic, members.indexOf(camHUD), false).bgColor = 0;
    camSonic.addShader(gayShader2);

    // text (yellow one)
    add(scoreText = new FlxBitmapText(hudPadding, hudPadding, 'YOU', sonicHudFont));
    add(timeText = new FlxBitmapText(scoreText.x, scoreText.y + ySpacing, 'ARE', sonicHudFont));
    add(missesText = new FlxBitmapText(scoreText.x, timeText.y + ySpacing, 'GAY', sonicHudFont));

   for (text in [scoreText, timeText, missesText]) {
        text.scale.set(4, 4);
        text.updateHitbox();
        text.color = 0xFFACFC0F;
        text.autoSize = false;
        text.alignment = 'left';
        text.camera = camSonic;
    }

    // numbers (white ones)
    add(scoreNum = new FlxBitmapText(scoreText.x + 210, scoreText.y, null, sonicHudFont));
    add(timeNum = new FlxBitmapText(timeText.x + 210, timeText.y, null, sonicHudFont));
    add(missesNum = new FlxBitmapText(missesText.x + 210, missesText.y, null, sonicHudFont));

    for (num in [scoreNum, timeNum, missesNum]) {
        num.scale.set(4, 4);
        num.updateHitbox();
        num.autoSize = false;
        num.alignment = 'center';
        num.camera = camSonic;
    };

    // sonic life icon
    add(lifeIcon = new FlxSprite(scoreText.x, 0, Paths.image("hud/gay/sonicLifeCounter-v2-gay")));
    
    // healthbar
    add(healthNum = new FlxBitmapText(lifeIcon.x + 135, 0, null, sonicHealthFont));
    healthNum.autoSize = false;
    healthNum.alignment = 'left';
    
    add(lifeText = new FlxBitmapText(lifeIcon.x + 68, 0, "GAY", sonicLifeFont));
    lifeText.color = FlxColor.YELLOW;
    lifeText.autoSize = false;
    lifeText.fieldWidth = FlxG.width;
    lifeText.alignment = 'left';

    if (DiscordUtil.ready) {
        lifeText.text =  '!${DiscordUtil.user.username} !is!gay!!'.toUpperCase();
        add(youaregay = new FlxSprite(scoreText.x, 0).loadGraphic(DiscordUtil.user.getAvatar())).camera = camSonic;
        CoolUtil.setSpriteSize(youaregay, 64, 64);
    }

    for (num in [lifeIcon, healthNum, lifeText]) {
        num.scale.set(4, 4);
        num.updateHitbox();
        num.camera = camSonic;
    }

    lifeIcon.y = youaregay.y = FlxG.height - lifeIcon.height - 64; // height - something i forgot
    lifeText.y = lifeIcon.y + 4;
    healthNum.y = lifeIcon.y + lifeIcon.height - 28; // letter height * scale
}

function postCreate() healthBar.visible = healthBarBG.visible = iconP1.visible = iconP2.visible = false;

function update() if (curBeat >= 131) camSonic.zoom = CoolUtil.fpsLerp(camSonic.zoom, 1, 0.045);

function beatHit(_) if (_ >= 131) {
    camSonic.zoom += (_ % 2 == 0) ? 0.03 : - 0.03;
    scoreNum.text = FlxG.random.int(100, 200) + ":"  + FlxG.random.int(100, 200) + ":" + FlxG.random.int(0, 3) + ":" + FlxG.random.int(0, 3);
}

function postUpdate() {
    var curTime = CoolUtil.getSizeString(Conductor.songPosition * 30);
    var curHealth = Math.floor(health * 50);

    timeNum.text = curTime;
    if (curBeat <= 130) scoreNum.text = Math.max(songScore);
    missesNum.text = "BREAKIN " + misses;
    healthNum.text = 69 + curHealth + "%";

    scoreTxt.text = "SCORE: GAY";
    accuracyTxt.text = "ACCURACY: GAY";
    missesTxt.text = "MISSES: GAY";

    if (curHealth <= 25) {
        FlxFlicker.flicker(healthNum, 0, 0.15, true, false, () -> healthNum.color = 0xFF000000, () -> {
            healthNum.visible = true;
            healthNum.color = (healthNum.color == 0xFF000000) ? FlxColor.WHITE : 0xFF000000;
        });
    } else {
        FlxFlicker.stopFlickering(healthNum);
        healthNum.color = FlxColor.WHITE;
    }
}

function onPlayerMiss() FlxFlicker.flicker(missesText, 0, 0.15, true, false, () -> missesText.color = FlxColor.RED, () -> {
    missesText.visible = true;
    missesText.color = (missesText.color == FlxColor.RED) ? FlxColor.YELLOW : FlxColor.RED;
});