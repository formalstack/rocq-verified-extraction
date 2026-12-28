From Malfunction.Plugin Require Import Extract.
From Malfunction Require Import Pipeline.

(* The guard checker expects inductive types even through aliases such as [primitives]. *)
Set MetaRocq Quote Reduce Fix Types.
Set Verified Extraction Build Directory "_build".

Unset Verified Extraction Use Opam.

(* Malfunction.Plugin.Extract binds all primitives to OCaml externals *)
Set Warnings "-primitive-turned-into-axiom".

(* Never fall back in the bootstrapped plugin. *)
Verified Extract Constants [
  unverified_malfunction_back =>
    "Rocq_verified_extraction_plugin__Rocq_ffi.reject_unverified" ].

Verified Extraction -fmt compile_malfunction_gen "compile_malfunction.mlf".
