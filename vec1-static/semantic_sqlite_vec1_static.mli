(** Vec1 compiled into the program, for static linking.

    Linking this library puts the bundled Vec1 source in the executable, so the
    program needs neither [vec1.so] nor SQLite's [load_extension]. *)

val register : unit -> unit
(** Register the compiled-in Vec1 as an SQLite automatic extension
    ([sqlite3_auto_extension]). Call it once, before opening the connections
    given to [Semantic_sqlite_sqlite3.attach] or [open_readonly]: every SQLite
    connection the process opens afterwards has Vec1, and those functions then
    use it without loading [vec1.so]. A connection opened earlier does not get
    it. Calling it again has no effect. Raises [Failure] if SQLite refuses the
    registration. *)
