external auto_extension : unit -> int = "semantic_sqlite_vec1_static_register"

let register () =
  match auto_extension () with
  | 0 -> ()
  | rc ->
      failwith
        (Printf.sprintf "Semantic_sqlite_vec1_static: sqlite3_auto_extension failed (code %d)" rc)
