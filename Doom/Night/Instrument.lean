/-! Third edition · AI-generated satire. The telescope has a single input, a Git commit. -/
namespace Night

abbrev Tape := List Bool

/-- A rule sees only the past, most recent reading first. -/
abbrev Rule := Tape → Bool

def persistence : Rule := fun past => past.headD false

/-- Tapes and error flags run in chronological order. A set bit records a miss. -/
def errors (rule : Rule) (past : Tape) : Tape → Tape
  | [] => []
  | x :: xs => (x ^^ rule past) :: errors rule (x :: past) xs

/-- Apply one correction per hour. A short grant buys only a partial score. -/
def residual : Tape → Tape → Tape
  | e :: es, f :: fs => (e ^^ f) :: residual es fs
  | _, _ => []

/-- No one may claim a perfect night by quietly running out of funding. -/
def perfect (rule : Rule) (flips data : Tape) : Prop :=
  flips.length = data.length ∧
    residual (errors rule [] data) flips = List.replicate data.length false

def display (bits : Tape) : String :=
  String.ofList (bits.map fun b => if b then '1' else '0')

#guard display (errors persistence [] [true, true, false, true]) == "1011"
#guard display (residual [true, false] [false, false]) == "10"

end Night
