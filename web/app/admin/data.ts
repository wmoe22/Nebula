import { getSupabaseClient } from "@/lib/supabase";
import { parseEditorialRow, parseSpecificationRow, type EditorialRow, type SpecificationRow } from "@/lib/gedAdmin";

const ITEM_COLUMNS = "id,item,source_key,revision";
const SPEC_COLUMNS = "id,spec,revision";
const FIGURES = "ged-admin-figures";

export async function getEditor() {
  const { data, error } = await getSupabaseClient().auth.getUser();
  if (error || !data.user) throw new Error("Sign in again to open the GED workspace.");
  return { id: data.user.id, label: data.user.email ?? data.user.id };
}

export async function loadEditorialRows(signal: AbortSignal): Promise<EditorialRow[]> {
  const rows: EditorialRow[] = [];
  const size = 500;
  for (let from = 0; ; from += size) {
    const { data, error } = await getSupabaseClient().from("ged_admin_items")
      .select(ITEM_COLUMNS).order("id").range(from, from + size - 1).abortSignal(signal);
    if (error) throw new Error(error.message);
    rows.push(...data.map(parseEditorialRow));
    if (data.length < size) return rows;
  }
}

export async function loadSpecifications(signal: AbortSignal): Promise<SpecificationRow[]> {
  const { data, error } = await getSupabaseClient().from("ged_admin_specs")
    .select(SPEC_COLUMNS).abortSignal(signal);
  if (error) throw new Error(error.message);
  return data.map(parseSpecificationRow);
}

export async function saveEditorialRow(row: EditorialRow): Promise<EditorialRow> {
  const table = getSupabaseClient().from("ged_admin_items");
  const data = { item: row.item, source_key: row.source_key };
  const result = row.revision === 0
    ? await table.insert({ ...data, id: row.id }).select(ITEM_COLUMNS).single()
    : await table.update(data).eq("id", row.id).eq("revision", row.revision)
        .select(ITEM_COLUMNS).maybeSingle();
  if (result.error) throw new Error(result.error.message);
  if (!result.data) throw new Error("Another editor saved this item. Copy any unsaved changes, then reload the workspace.");
  return parseEditorialRow(result.data);
}

export async function saveSpecification(row: SpecificationRow): Promise<SpecificationRow> {
  const table = getSupabaseClient().from("ged_admin_specs");
  const result = row.revision === 0
    ? await table.insert({ id: row.id, spec: row.spec }).select(SPEC_COLUMNS).single()
    : await table.update({ spec: row.spec }).eq("id", row.id).eq("revision", row.revision)
        .select(SPEC_COLUMNS).maybeSingle();
  if (result.error) throw new Error(result.error.message);
  if (!result.data) throw new Error("Another editor saved this specification. Copy any unsaved changes, then reload the workspace.");
  return parseSpecificationRow(result.data);
}

export async function uploadFigure(file: File) {
  const signature = [137, 80, 78, 71, 13, 10, 26, 10];
  const header = new Uint8Array(await file.slice(0, signature.length).arrayBuffer());
  if (file.size > 5 * 1024 * 1024 || !signature.every((byte, index) => header[index] === byte)) {
    throw new Error("Choose a PNG file under 5 MB.");
  }
  const id = crypto.randomUUID();
  const name = `${id}.png`;
  const { error } = await getSupabaseClient().storage.from(FIGURES)
    .upload(name, file, { contentType: "image/png" });
  if (error) throw new Error(error.message);
  return { file: name, path: name };
}

export async function signedFigure(path: string, download?: string) {
  const { data, error } = await getSupabaseClient().storage.from(FIGURES)
    .createSignedUrl(path, 60 * 5, { download });
  if (error) throw new Error(error.message);
  return data.signedUrl;
}

export async function exportFigure(path: string) {
  const { data, error } = await getSupabaseClient().storage.from(FIGURES).download(path);
  if (error) throw new Error(error.message);
  return data;
}

export async function insertDraftBatch(rows: EditorialRow[]): Promise<EditorialRow[]> {
  const { data, error } = await getSupabaseClient().from("ged_admin_items")
    .insert(rows.map(({ id, item }) => ({ id, item, source_key: null })))
    .select(ITEM_COLUMNS);
  if (error) throw new Error(error.message);
  return data.map(parseEditorialRow);
}
