public var betterDXSustains:Bool = false;
public var betterPicoSustains:Bool = false;

function onNoteHit(e) if (e.noteType == "No Animation") e.animCancelled = true;

function onPlayerMiss(e) if (PlayState.SONG.meta.name != 'gamebreaker-v1' && PlayState.SONG.meta.name != 'gamebreaker-v1-impersonator') e.animCancelled = true;

function onPlayerHit(e) if (betterPicoSustains) {
    if (e.note.isSustainNote) {
        e.preventAnim();
        e.character.lastHit = Conductor.songPosition;
    }
}

function onDadHit(e) if (betterDXSustains && e.animSuffix != '-alt') {
    if (e.note.isSustainNote) {
        e.preventAnim();
        e.character.lastHit = Conductor.songPosition;
    }
}

function onCharacterChange(e) e.newChar.camera = e.oldChar.camera;