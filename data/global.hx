import funkin.backend.system.framerate.Framerate;
import openfl.system.Capabilities as Cap;
import openfl.text.TextFormat;
import funkin.backend.utils.MathUtil;
import openfl.Lib;

function new() {
    setResolution(1280, 960, 0.8);
}

function destroy() setResolution(1280, 720, 1);

function postStateSwitch() {
    var tracedLines = FlxG.random.int(0, 500);
    var errors = FlxG.random.int(0, 500);

    // Framerate.codenameBuildField.text = tracedLines + " traced lines | " + errors + " errors (F5 to open)";
    
}

function update() {
}

// slightly edited WinUtil.setResolution function
public static function setResolution(?width:Int, ?height:Int, ?winScale:Float = 1.0) {
    width ??= Flags.GAME_WIDTH;
    height ??= Flags.GAME_HEIGHT;

    FlxG.width = FlxG.initialWidth = width;
    FlxG.height = FlxG.initialHeight = height;

    final window = Lib.application.window;
    final scale = Math.min(window.display.bounds.width / width, window.display.bounds.height / height, 1.0);

    window.resize(Std.int(width * winScale), Std.int(height * winScale));
    window.move(
        Std.int(window.display.safeArea.x + (window.display.safeArea.width - window.width) * 0.5),
        Std.int(window.display.safeArea.y + (window.display.safeArea.height - window.height) * 0.5)
    );

    FlxG.scaleMode?.onMeasure(width, height);
}