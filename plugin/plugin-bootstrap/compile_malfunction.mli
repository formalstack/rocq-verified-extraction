open Rocq_verified_extraction_plugin.Verified_extraction

type t = Bytestring.String.t
type nat = Datatypes.nat
type 'a with_proof = { this : 'a; is_ok : int }

(* Field order must match the Rocq records passed to the bootstrapped compiler. *)
type unsafe_passes = {
  unboxing : bool;
  inductives_extraction : bool;
  betared : bool;
}

type erasure_configuration = {
  enable_unsafe : unsafe_passes;
  enable_typed_erasure : bool;
  dearging_config : dearging_config;
  inlining : bool;
  inlined_constants : Kernames.KernameSet.t with_proof;
  extracted_inductives : extract_inductives;
}

type prim_def = Global of t * t | Primitive of t * nat | Erased

type malfunction_pipeline_config = {
  erasure_config : erasure_configuration;
  reorder_cstrs : (Kernames.inductive * (t * nat list)) list;
  prims : (t * prim_def) list;
}

type program_type = Standalone | Shared_lib of t * t

val compile_malfunction_gen :
  malfunction_pipeline_config -> program_type ->
  TemplateProgram.template_program -> unit -> t list * t
