public var camBG = new FlxCamera(0, 0, FlxG.width, FlxG.height, 1);

function create() FlxG.cameras.insert(camBG, 1, false).bgColor = 0;

function postCreate() pillar1.camera = pillar2.camera = ground.camera = camBG;

function onStageXMLParsed(e) if (PlayState.SONG.meta.name == 'gamebreaker-v2-gay') e.stage.spritesParentFolder = 'stages/gaybreakin/';

function postUpdate() {
    var targetHill = (curCameraTarget == 0) ? 0.525 : 0.56;
    hillScale = CoolUtil.fpsLerp(hill.scale.y, targetHill, 0.05);
    hill.scale.set(hillScale, hillScale);
    hill.y = hillScale;

    var targetTree = (curCameraTarget == 0) ? 0.64 : 0.66;
    treeScale = CoolUtil.fpsLerp(trees.scale.x, targetTree, 0.05);
    trees.scale.set(treeScale, treeScale);
    trees.y = treeScale * 134;

    camBG.scroll.set(camera.scroll.x, camera.scroll.y);
    camBG.zoom = camera.zoom;
}

function beatHit(_:Int) {
    switch (PlayState.SONG.meta.name) {
        case 'gamebreaker-v1-impersonator':
            switch (_) {
                case 108: for (obj in [bg, hill, trees]) FlxTween.color(obj, 2, 0xFFFFFFFF, 0xFFFFAAAA, {ease: FlxEase.quadInOut});
                case 240: for (obj in stage.stageSprites) obj.color = 0xFFFF3333;
            } 
        case 'gamebreaker-v2-traced':
            switch (_) {
                case 72: for (obj in [bg, hill, trees]) FlxTween.color(obj, 2, 0xFFFFFFFF, 0xFFA89FFC, {ease: FlxEase.quadInOut});
                case 204: for (obj in stage.stageSprites) obj.color = FlxColor.BLUE;
            }
        case 'gamebreaker-v2-gay':
            switch (_) {
                case 30: for (obj in [bg, hill, trees]) FlxTween.color(obj, 0.5, 0xFFFFFFFF, 0xFFFFAAAA, {ease: FlxEase.quadInOut});
                case 162: for (obj in stage.stageSprites) obj.color = 0xFFFF3333;
            }
        default:
            switch (_) {
                case 72: for (obj in [bg, hill, trees]) FlxTween.color(obj, 2, 0xFFFFFFFF, 0xFFFFAAAA, {ease: FlxEase.quadInOut});
                case 204: for (obj in stage.stageSprites) obj.color = 0xFFFF3333;
            }
    }
}