(EventsPath as text) as table =>
let
    Source = Csv.Document(File.Contents(EventsPath), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Names = Table.ColumnNames(Promoted),
    Trimmed = Table.TransformColumns(Promoted,List.Transform(Names, each {_, Text.Trim, type text})),
    Required = if List.AnyTrue(List.Transform(Table.ToRows(Trimmed), each List.ContainsAny(_, {null, ""}))) then error "Missing field" else Trimmed,
    Typed = Table.TransformColumnTypes(Required, {{"month", type text}, {"team", type text}, {"employee", Int64.Type}, {"joined", Int64.Type}, {"exited", Int64.Type}, {"weekdays", Int64.Type}, {"leave", Int64.Type}, {"absent", Int64.Type}, {"present", Int64.Type}, {"pay_inr", Int64.Type}}, "en-US"),
    Checked = if Table.RowCount(Table.Distinct(Typed,{"month", "team", "employee"})) <> Table.RowCount(Typed) then error "Duplicate event key" else Typed
in
    Checked
