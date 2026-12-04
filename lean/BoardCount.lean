import Std

/-! OEIS A296550. Row masks are read from the low bit to the high bit.
The allowed diagonals are northeast/southwest. Missing neighbours are zero.
-/
namespace FourColumns

abbrev Row := Fin 16
def rows : List Row := List.finRange 16
def bit (r : Row) (j : Nat) : Nat := if j < 4 then (r.val / 2^j) % 2 else 0
def left (r : Row) (j : Nat) : Nat := if j=0 then 0 else bit r (j-1)

def neighbours (a b c : Row) (j : Nat) : Nat :=
  left b j + bit b (j+1) + bit a j + bit a (j+1) + bit c j + left c j

def legal (a b c : Row) : Bool :=
  (List.range 4).all fun j =>
    bit b j == 0 || neighbours a b c j == 3 || neighbours a b c j == 6

/-- Test the centres of all consecutive three-row windows and the lower boundary. -/
def legalFrom (a b : Row) : List Row → Bool
  | [] => legal a b 0
  | c::cs => legal a b c && legalFrom b c cs

/-- Enumerate every height-n board, regardless of legality. -/
def boards : Nat → List (List Row)
  | 0 => [[]]
  | n+1 => rows.flatMap fun r => (boards n).map (r :: ·)

private theorem rows_complete : ∀ r : Row, r ∈ rows := by decide
private theorem rows_distinct : rows.Nodup := by decide

theorem boards_complete (n : Nat) (rs : List Row) : rs ∈ boards n ↔ rs.length = n := by
  induction n generalizing rs with
  | zero => cases rs <;> simp [boards]
  | succ n ih =>
    cases rs with
    | nil => simp [boards]
    | cons r rs =>
      simp only [boards,List.mem_flatMap,List.mem_map,List.cons.injEq,List.length_cons,
                 Nat.succ.injEq]
      constructor
      · rintro ⟨_,_,_,hm,_,rfl⟩
        exact (ih _).1 hm
      · intro h
        exact ⟨r,rows_complete r,rs,(ih _).2 h,rfl,rfl⟩

theorem boards_distinct (n : Nat) : (boards n).Nodup := by
  induction n with
  | zero => simp [boards]
  | succ n ih =>
    apply List.pairwise_flatMap.2
    constructor
    · intro r _
      apply List.pairwise_map.2
      exact ih.imp (by intro a b h e; exact h (List.cons.inj e).2)
    · apply rows_distinct.imp
      intro a b hab x hx y hy hxy
      obtain ⟨_,_,rfl⟩ := List.mem_map.1 hx
      obtain ⟨_,_,rfl⟩ := List.mem_map.1 hy
      exact hab (List.cons.inj hxy).1

/-- Literal count by testing each binary board. The leading zero row satisfies
    the local rule vacuously and supplies the upper boundary. -/
def count (n : Nat) : Nat := (boards n).countP (legalFrom 0 0)

def addOver (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

def ways : Nat → Row → Row → Nat
  | 0, a, b => if legal a b 0 then 1 else 0
  | n+1, a, b => addOver rows (fun c => if legal a b c then ways n b c else 0)

private theorem countBlocks (as : List α) (chunks : α → List β) (ok : β → Bool) :
    (as.flatMap chunks).countP ok = addOver as (fun a => (chunks a).countP ok) := by
  induction as with
  | nil => simp [addOver]
  | cons a as ih => simp [addOver, List.flatMap_cons, ih, Nat.add_comm]

private theorem addOver_congr (as : List α) (f g : α → Nat) (h : ∀ a, f a = g a) :
    addOver as f = addOver as g := by rw [funext h]

theorem literalToWays (n : Nat) (a b : Row) :
    (boards n).countP (legalFrom a b) = ways n a b := by
  induction n generalizing a b with
  | zero => cases h : legal a b 0 <;> simp [boards, legalFrom, ways, List.countP_cons, h]
  | succ n ih =>
    rw [boards, countBlocks, ways]
    apply addOver_congr
    intro c
    rw [List.countP_map]
    cases h : legal a b c
    · simp [Function.comp_def, legalFrom, h]
    · simpa [Function.comp_def, legalFrom, h] using ih b c

theorem finiteIdentity : ∀ a b : Row,
    ways 7 a b = ways 6 a b + 2 * ways 3 a b + ways 0 a b := by native_decide

private theorem linearSum (as : List α) (w x y z : α → Nat)
    (h : ∀ a, w a = x a + 2*y a + z a) :
    addOver as w = addOver as x + 2 * addOver as y + addOver as z := by
  induction as with
  | nil => simp [addOver]
  | cons a as ih =>
    simp only [addOver, List.map_cons, List.sum_cons] at *
    have ha := h a
    omega

theorem allStates (n : Nat) (a b : Row) :
    ways (n+7) a b = ways (n+6) a b + 2 * ways (n+3) a b + ways n a b := by
  induction n generalizing a b with
  | zero => exact finiteIdentity a b
  | succ n ih =>
    change addOver rows (fun c => if legal a b c then ways (n+7) b c else 0) =
      addOver rows (fun c => if legal a b c then ways (n+6) b c else 0) +
      2 * addOver rows (fun c => if legal a b c then ways (n+3) b c else 0) +
      addOver rows (fun c => if legal a b c then ways n b c else 0)
    apply linearSum
    intro c
    cases h : legal a b c <;> simp [h,ih]

/-- For every height, the recurrence holds for the number of legal binary boards. -/
theorem recurrence (n : Nat) :
    count (n+7) = count (n+6) + 2 * count (n+3) + count n := by
  unfold count
  simpa only [literalToWays] using allStates n 0 0

theorem initialValues :
    (List.range 8).map count = [1,1,1,3,5,7,10,17] := by
  have hc : count = fun n => ways n 0 0 := funext (fun n => literalToWays n 0 0)
  rw [hc]
  native_decide

/-- Ordered compositions of a width. At each step prepend a part of length
    one, or, when there is enough width, a part of length seven. -/
def compositions : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (compositions m).map (1 :: ·) ++
      (if 6 ≤ m then (compositions (m-6)).map (7 :: ·) else [])
termination_by n => n
decreasing_by all_goals omega

def allowed (w : List Nat) : Prop := ∀ x ∈ w, x = 1 ∨ x = 7

theorem compositions_complete (n : Nat) (w : List Nat) :
    w ∈ compositions n ↔ w.sum = n ∧ allowed w := by
  induction n using Nat.strongRecOn generalizing w with
  | ind n ih =>
    cases n with
    | zero =>
      cases w with
      | nil => simp [compositions,allowed]
      | cons x t =>
        simp only [compositions, List.mem_singleton, List.cons_ne_nil, false_iff,
          List.sum_cons]
        rintro ⟨hs,ha⟩
        have hx := ha x (by simp)
        omega
    | succ m =>
      rw [compositions]
      constructor
      · intro hw
        rcases List.mem_append.1 hw with h | h
        · obtain ⟨t,ht,rfl⟩ := List.mem_map.1 h
          obtain ⟨hs,ha⟩ := (ih m (by omega) t).1 ht
          exact ⟨by simp [hs,Nat.add_comm],by simpa [allowed] using ha⟩
        · by_cases hm : 6 ≤ m
          · simp only [hm,if_true] at h
            obtain ⟨t,ht,rfl⟩ := List.mem_map.1 h
            obtain ⟨hs,ha⟩ := (ih (m-6) (by omega) t).1 ht
            exact ⟨by simp only [List.sum_cons]; omega,by simpa [allowed] using ha⟩
          · simp [hm] at h
      · rintro ⟨hs,ha⟩
        cases w with
        | nil => simp at hs
        | cons x t =>
          simp only [List.sum_cons] at hs
          have ht : allowed t := fun v hv => ha v (by simp [hv])
          rcases ha x (by simp) with rfl | rfl
          · apply List.mem_append.2
            apply Or.inl
            exact List.mem_map.2 ⟨t,(ih m (by omega) t).2 ⟨by omega,ht⟩,rfl⟩
          · have hm : 6 ≤ m := by omega
            apply List.mem_append.2
            apply Or.inr
            simp only [hm,if_true]
            exact List.mem_map.2 ⟨t,(ih (m-6) (by omega) t).2 ⟨by omega,ht⟩,rfl⟩

private theorem prependDistinct {w : List (List Nat)} (h : w.Nodup) (v : Nat) :
    (w.map (v::·)).Nodup :=
  List.pairwise_map.2 (h.imp (by intro _ _ hn he; exact hn (List.cons.inj he).2))

theorem compositions_distinct (n : Nat) : (compositions n).Nodup := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [compositions]
    | succ m =>
      rw [compositions]
      by_cases h : 6 ≤ m
      · simp only [h, if_true]
        apply List.pairwise_append.2
        refine ⟨prependDistinct (ih m (by omega)) 1,
          prependDistinct (ih (m-6) (by omega)) 7,?_⟩
        intro a ha b hb heq
        obtain ⟨_,_,rfl⟩ := List.mem_map.1 ha
        obtain ⟨_,_,rfl⟩ := List.mem_map.1 hb
        have bad := (List.cons.inj heq).1
        omega
      · simpa [h] using prependDistinct (ih m (by omega)) 1

def compositionCount (m : Nat) : Nat := (compositions m).length

theorem widthStep (m : Nat) :
    compositionCount (m+7) = compositionCount (m+6) + compositionCount m := by
  unfold compositionCount
  rw [compositions]
  simp [show 6 ≤ m+6 by omega]

theorem doubledStep (n : Nat) :
    compositionCount (2*(n+7)+2) = compositionCount (2*(n+6)+2) +
    2*compositionCount (2*(n+3)+2) + compositionCount (2*n+2) := by
  have step (m : Nat) :
      compositionCount (m+14) = compositionCount (m+12) +
      2*compositionCount (m+6) + compositionCount m := by
    have h₁ : compositionCount (m+14) = compositionCount (m+13) +
        compositionCount (m+7) := widthStep (m+7)
    have h₂ : compositionCount (m+13) = compositionCount (m+12) +
        compositionCount (m+6) := widthStep (m+6)
    have h₃ := widthStep m
    omega
  rw [show 2*(n+7)+2 = (2*n+2)+14 by omega,
      show 2*(n+6)+2 = (2*n+2)+12 by omega,
      show 2*(n+3)+2 = (2*n+2)+6 by omega]
  exact step _

private theorem smallComposition :
    ∀ i : Fin 7, ways i.val 0 0 = compositionCount (2*i.val+2) := by native_decide

/-- Corrected shift: the literal board count equals the number of actual
    ordered 1/7 compositions of width 2n+2, including the empty-height case. -/
theorem boardToCompositions (n : Nat) : count n = compositionCount (2*n+2) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < 7
    · exact (literalToWays n 0 0).trans (smallComposition ⟨n,hn⟩)
    · obtain ⟨m,rfl⟩ : ∃ m, n=m+7 := ⟨n-7,by omega⟩
      rw [recurrence,doubledStep,ih (m+6) (by omega),ih (m+3) (by omega),ih m (by omega)]

/-- The published OGF starts at n=1 and omits the height-zero board. -/
def series (n : Nat) : Nat := if n=0 then 0 else count n
def shift (f : Nat → Nat) (k n : Nat) : Nat := if k ≤ n then f (n-k) else 0
def numerator : Nat → Nat
  | 1 | 6 | 7 => 1
  | 3 | 4 => 2
  | _ => 0

private theorem smallOGF : ∀ i : Fin 8,
    series i = numerator i + shift series 1 i + 2*shift series 4 i + shift series 7 i := by
  have hc : count = fun n => ways n 0 0 := funext (fun n => literalToWays n 0 0)
  unfold series shift
  rw [hc]
  native_decide

/-- Coefficientwise identity F = P + xF + 2x^4F + x^7F. This determines
    the published rational OGF uniquely since its denominator starts with 1. -/
theorem generatingFunctionCoefficients (n : Nat) :
    series n = numerator n + shift series 1 n + 2*shift series 4 n + shift series 7 n := by
  by_cases h : n < 8
  · exact smallOGF ⟨n,h⟩
  · obtain ⟨m,rfl⟩ : ∃ m, n=m+8 := ⟨n-8,by omega⟩
    have hn : numerator (m+8) = 0 := rfl
    rw [hn]
    simp [series,shift,show 1 ≤ m+8 by omega, show 4 ≤ m+8 by omega,
      show 7 ≤ m+8 by omega, show m+8-1=m+7 by omega,
      show m+8-4=m+4 by omega, show m+8-7=m+1 by omega]
    exact recurrence (m+1)

#print axioms recurrence
#print axioms initialValues
#print axioms boardToCompositions
#print axioms generatingFunctionCoefficients
end FourColumns
