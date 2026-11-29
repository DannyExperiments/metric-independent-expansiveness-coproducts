# Partial Lean verification

The Lean lemmas prove the height-controlled coordinate bound over the rationals and, on abstract action data, that the corresponding expansive inequality allows at most one orbit point whose height always stays low. The handwritten proof handles the real metric embedding, compatibility, and the coproduct theorem.

From this directory run:

    lake build
    lean -DwarningAsError=true Orbit.lean
