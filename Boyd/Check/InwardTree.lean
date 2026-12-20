import Boyd.Check.Inward

namespace BoydClean.BelowCert.InwardCheck

inductive Tree where
  | leaf
  | splitU (left right : Tree)
  | splitY (left right : Tree)

def decode (data : String) : Option Tree := do
  let stack ← data.toList.foldlM (fun stack token =>
    match token, stack with
    | '.', _ => some (Tree.leaf :: stack)
    | 'u', right :: left :: rest => some (Tree.splitU left right :: rest)
    | 'y', right :: left :: rest => some (Tree.splitY left right :: rest)
    | _, _ => none) []
  match stack with
  | [tree] => some tree
  | _ => none

theorem of_decode {P : Prop} {d : String} {f : Tree → Bool} (hf : ∀ t, f t = true → P)
    (h : (match decode d with | some t => f t | none => false) = true) : P := by
  split at h
  · exact hf _ h
  · cases h

end BoydClean.BelowCert.InwardCheck
