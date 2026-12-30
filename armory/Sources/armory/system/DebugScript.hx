package armory.system;

#if arm_debug
import hscript.Expr;

/** Runs the scripts typed in the debug console. **/
class DebugScript extends hscript.Interp {

	static var interp: DebugScript;

	public static function run(code: String) {
		if (interp == null) interp = new DebugScript();
		interp.execute(new hscript.Parser().parseString(code));
	}

	function new() {
		super();
		// HL has no reflection for native functions
		variables.set("Math", {
			PI: Math.PI, abs: Math.abs, min: Math.min, max: Math.max, pow: Math.pow, sqrt: Math.sqrt,
			sin: Math.sin, cos: Math.cos, tan: Math.tan, asin: Math.asin, acos: Math.acos, atan2: Math.atan2,
			floor: Math.floor, ceil: Math.ceil, round: Math.round, random: Math.random
		});
	}

	/** Finds classes by their full name, like `iron.system.Time`. **/
	override function expr(e: Expr): Dynamic {
		switch (e) {
			case EField(_, _):
				var c = Type.resolveClass(getPath(e));
				if (c != null) return c;
			default:
		}
		return super.expr(e);
	}

	static function getPath(e: Expr): String {
		return switch (e) {
			case EIdent(id): id;
			case EField(e, f): getPath(e) + "." + f;
			default: "";
		}
	}
}
#end
