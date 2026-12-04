let ok = function Ok value -> value | Error error -> failwith error
let check condition message = if not condition then failwith message

(* The dune rule points SEMANTIC_SQLITE_VEC1_EXTENSION at a missing file: the
   index works only if the compiled-in Vec1 is used. *)
let () =
  Semantic_sqlite_vec1_static.register ();
  Semantic_sqlite_vec1_static.register ();
  let db = Sqlite3.db_open ":memory:" in
  Fun.protect ~finally:(fun () -> ignore (Sqlite3.db_close db)) (fun () ->
    let index = Semantic_sqlite_sqlite3.attach ~model_id:"test-model" db |> ok in
    let rows =
      List.init 64 (fun i ->
        let angle = float i /. 64. in
        (Printf.sprintf "doc-%02d" i, Printf.sprintf "text %d" i, [| cos angle; sin angle; 0.5 |])) in
    Semantic_sqlite_sqlite3.upsert_many index rows |> ok;
    let query = [| 1.; 0.; 0.5 |] in
    let exact = Semantic_sqlite_sqlite3.search_vector ~exact:true index ~query ~limit:3 |> ok in
    check (List.map fst exact = [ "doc-00"; "doc-01"; "doc-02" ]) "exact search with compiled-in Vec1";
    Semantic_sqlite_sqlite3.rebuild_ann index ~nbucket:4 ~training_limit:64 |> ok;
    let ann = Semantic_sqlite_sqlite3.search_vector ~nprobe:4. index ~query ~limit:3 |> ok in
    check (List.map fst ann = [ "doc-00"; "doc-01"; "doc-02" ]) "Vec1 search with compiled-in Vec1")
