var traceSpr:FlxSprite;

function create() {
    add(traceSpr = new FlxSprite(0, 0, Paths.image('accuratehud'))).camera = camSonic;
    traceSpr.setGraphicSize(FlxG.width);
    traceSpr.alpha = 0.6;
    traceSpr.updateHitbox();
    // traceSpr.screenCenter();
}

function update() if (controls.NOTE_LEFT_P) traceSpr.visible = !traceSpr.visible;