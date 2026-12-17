function update()  for (strums in player.members) {
    strums.color = CoolUtil.lerpColor(strums.color, 0xFFFFFF, 0.01, true);
    // i was trying to do test modchart but i fucked up so im gonna kill myself ok
    strums.angle = CoolUtil.fpsLerp(strums.angle, -359 + FlxMath.fastSin(Conductor.songPosition * 0.001 * Math.PI) * 10 + strums.ID * 7, 0.06);
}

function onDadHit(e) if (!e.note.isSustainNote) {
    var strum = player.members[e.direction];
    strum.angle = FlxG.random.bool() ? 360 : strum.angle;
    strum.color = FlxG.random.int(0, 0xFFFFFF);
}