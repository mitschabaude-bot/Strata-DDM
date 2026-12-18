/-
  Copyright Strata Contributors

  SPDX-License-Identifier: Apache-2.0 OR MIT
-/
module
set_option autoImplicit false

namespace Vector

@[inline]
def modify! {α n} (v : Vector α n) (i : Nat) (f : α → α) : Vector α n where
  toArray := v.toArray.modify i f
  size_toArray := Eq.trans Array.size_modify v.size_toArray


end Vector
