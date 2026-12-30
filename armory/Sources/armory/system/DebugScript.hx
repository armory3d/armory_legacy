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
		variables.set("Math", getMath());
	}

	/** Finds classes without a package, like `Std`. **/
	override function resolve(id: String): Dynamic {
		var c = variables.exists(id) ? null : Type.resolveClass(id);
		return c != null ? c : super.resolve(id);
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

	/** HL has no reflection for native functions, so they are listed while compiling. **/
	static macro function getMath() {
		var fields = switch (haxe.macro.Context.getType("Math")) {
			case TInst(c, _): c.get().statics.get();
			default: [];
		}
		return {
			expr: haxe.macro.Expr.ExprDef.EObjectDecl([for (f in fields) if (f.isPublic) { var name = f.name; {field: name, expr: macro Math.$name}; }]),
			pos: haxe.macro.Context.currentPos()
		};
	}
}
#end
