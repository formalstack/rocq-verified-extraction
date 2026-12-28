(* Distributed under the terms of the MIT license. *)
From MetaRocq.ErasurePlugin Require Import Extraction.
From Malfunction Require Import Pipeline.

Set Warnings "-extraction-opaque-accessed".
Set Warnings "-extraction-reserved-identifier".

(* The template plugin exports [eqb] and inlines [compare]. Byte constructors
   are ordered from 0 to 255, so OCaml's comparison has the same order. *)
Extract Inlined Constant MetaRocq.Utils.ByteCompare.eqb => "ByteCompare.eqb".
Extract Inlined Constant MetaRocq.Utils.ByteCompare.compare =>
  "(fun x y -> let c = Stdlib.compare x y in
               if c < 0 then Datatypes.Lt else if c = 0 then Datatypes.Eq else Datatypes.Gt)".

Extract Constant FFI.coq_msg_info => "Rocq_verified_extraction_plugin__Rocq_ffi.msg_info".
Extract Constant FFI.coq_user_error => "Rocq_verified_extraction_plugin__Rocq_ffi.user_error".
Extraction Inline FFI.coq_msg_info.
Extraction Inline FFI.coq_user_error.

Set Extraction Output Directory "plugin/plugin/extraction".

Separate Extraction compile_malfunction
         (* The following directives ensure separate extraction does not produce name clashes *)
         utils Template.UnivSubst ELiftSubst EGlobalEnv.
