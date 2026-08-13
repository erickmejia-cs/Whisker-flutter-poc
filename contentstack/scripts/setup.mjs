// One-time (idempotent) Contentstack setup for the Whisker Flutter POC.
//
// Creates content types, uploads placeholder assets, creates entries, and
// publishes them to the target environment.
//
// Required env vars (do not commit real values):
//   CS_API_KEY            Stack API key
//   CS_MANAGEMENT_TOKEN   Management token (create/publish access)
//   CS_ENVIRONMENT        Environment name to publish to (default: development)
//   CS_REGION_BASE_URL    Management API base URL (default: https://api.contentstack.io)
//
// Usage:
//   CS_API_KEY=... CS_MANAGEMENT_TOKEN=... node contentstack/scripts/setup.mjs

import { readFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";
import path from "node:path";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const CONTENT_TYPES_DIR = path.join(__dirname, "..", "content_types");

const API_KEY = process.env.CS_API_KEY;
const MANAGEMENT_TOKEN = process.env.CS_MANAGEMENT_TOKEN;
const ENVIRONMENT = process.env.CS_ENVIRONMENT || "development";
const BASE_URL = process.env.CS_REGION_BASE_URL || "https://api.contentstack.io";
const LOCALE = "en-us";

if (!API_KEY || !MANAGEMENT_TOKEN) {
  console.error("CS_API_KEY and CS_MANAGEMENT_TOKEN env vars are required.");
  process.exit(1);
}

const headers = {
  api_key: API_KEY,
  authorization: MANAGEMENT_TOKEN,
};
const jsonHeaders = { ...headers, "Content-Type": "application/json" };

async function request(method, urlPath, body, extraHeaders = {}) {
  const res = await fetch(`${BASE_URL}${urlPath}`, {
    method,
    headers: { ...jsonHeaders, ...extraHeaders },
    body: body ? JSON.stringify(body) : undefined,
  });
  const data = await res.json().catch(() => ({}));
  return { ok: res.ok, status: res.status, data };
}

async function ensureContentType(uid) {
  const file = JSON.parse(await readFile(path.join(CONTENT_TYPES_DIR, `${uid}.json`), "utf8"));
  const existing = await request("GET", `/v3/content_types/${uid}`);
  if (existing.ok) {
    console.log(`= content type '${uid}' already exists, skipping create`);
    return;
  }
  const created = await request("POST", "/v3/content_types", file);
  if (!created.ok) {
    throw new Error(`Failed to create content type '${uid}': ${JSON.stringify(created.data)}`);
  }
  console.log(`+ created content type '${uid}'`);
}

async function uploadAsset(url, title) {
  const imgRes = await fetch(url);
  if (!imgRes.ok) throw new Error(`Failed to download placeholder image from ${url}`);
  const buf = await imgRes.arrayBuffer();
  const blob = new Blob([buf], { type: "image/png" });

  const form = new FormData();
  form.append("asset[upload]", blob, `${title.replace(/\s+/g, "_").toLowerCase()}.png`);
  form.append("asset[title]", title);

  const res = await fetch(`${BASE_URL}/v3/assets`, {
    method: "POST",
    headers, // do not set Content-Type; fetch sets the multipart boundary
    body: form,
  });
  const data = await res.json();
  if (!res.ok) throw new Error(`Failed to upload asset '${title}': ${JSON.stringify(data)}`);
  console.log(`+ uploaded asset '${title}' -> ${data.asset.uid}`);
  await publishAsset(data.asset.uid, title);
  return data.asset.uid;
}

async function publishAsset(assetUid, title) {
  const res = await request("POST", `/v3/assets/${assetUid}/publish`, {
    asset: { environments: [ENVIRONMENT], locales: [LOCALE] },
  });
  if (!res.ok) throw new Error(`Failed to publish asset '${title}': ${JSON.stringify(res.data)}`);
  console.log(`> published asset '${title}' to '${ENVIRONMENT}'`);
}

async function findEntryByTitle(contentTypeUid, title) {
  const res = await request(
    "GET",
    `/v3/content_types/${contentTypeUid}/entries?query=${encodeURIComponent(JSON.stringify({ title }))}`
  );
  if (res.ok && res.data.entries && res.data.entries.length > 0) return res.data.entries[0];
  return null;
}

async function ensureEntry(contentTypeUid, entryFields) {
  const existing = await findEntryByTitle(contentTypeUid, entryFields.title);
  if (existing) {
    console.log(`= entry '${entryFields.title}' already exists in '${contentTypeUid}', skipping create`);
    return existing;
  }
  const created = await request("POST", `/v3/content_types/${contentTypeUid}/entries`, { entry: entryFields });
  if (!created.ok) {
    throw new Error(`Failed to create entry '${entryFields.title}' in '${contentTypeUid}': ${JSON.stringify(created.data)}`);
  }
  console.log(`+ created entry '${entryFields.title}' in '${contentTypeUid}' -> ${created.data.entry.uid}`);
  return created.data.entry;
}

async function publishEntry(contentTypeUid, entryUid, title) {
  const res = await request(
    "POST",
    `/v3/content_types/${contentTypeUid}/entries/${entryUid}/publish`,
    { entry: { environments: [ENVIRONMENT], locales: [LOCALE] } }
  );
  if (!res.ok) {
    throw new Error(`Failed to publish entry '${title}': ${JSON.stringify(res.data)}`);
  }
  console.log(`> published '${title}' to '${ENVIRONMENT}'`);
}

async function main() {
  console.log(`Target stack: ${API_KEY}, environment: ${ENVIRONMENT}, base URL: ${BASE_URL}`);

  // 1. Content types
  for (const uid of ["device", "pet_profile", "blog_post", "home_page"]) {
    await ensureContentType(uid);
  }

  const ORANGE = "f2994a";
  const DARK = "2b2b2a";

  // 2. Assets (placeholder images for the POC)
  const deviceIconUrls = {
    "Litter-Robot": `https://placehold.co/256x256/${DARK}/${ORANGE}/png?text=Litter-Robot&font=roboto`,
    "LitterHopper": `https://placehold.co/256x256/${DARK}/${ORANGE}/png?text=LitterHopper&font=roboto`,
    "Feeder-Robot": `https://placehold.co/256x256/${DARK}/${ORANGE}/png?text=Feeder-Robot&font=roboto`,
    "PetTag": `https://placehold.co/256x256/${DARK}/${ORANGE}/png?text=PetTag&font=roboto`,
  };
  const deviceIconAssets = {};
  for (const [name, url] of Object.entries(deviceIconUrls)) {
    deviceIconAssets[name] = await uploadAsset(url, `${name} Icon`);
  }

  const fidoPhotoAsset = await uploadAsset(
    `https://placehold.co/512x512/8a6d3b/ffffff/png?text=Fido&font=roboto`,
    "Fido Photo"
  );

  const blogImageAsset = await uploadAsset(
    `https://placehold.co/800x450/1f6f66/ffffff/png?text=Everyday+Pet+Care+Tips&font=roboto`,
    "Everyday Pet Care Tips Featured Image"
  );

  // 3. Entries
  const deviceEntries = [
    { title: "Litter-Robot", icon: deviceIconAssets["Litter-Robot"], sort_order: 1 },
    { title: "LitterHopper", icon: deviceIconAssets["LitterHopper"], sort_order: 2 },
    { title: "Feeder-Robot", icon: deviceIconAssets["Feeder-Robot"], sort_order: 3 },
    { title: "PetTag", icon: deviceIconAssets["PetTag"], sort_order: 4 },
  ];
  for (const fields of deviceEntries) {
    const entry = await ensureEntry("device", fields);
    await publishEntry("device", entry.uid, fields.title);
  }

  const petFields = {
    title: "Fido",
    photo: fidoPhotoAsset,
    breed: "Shih Tzu",
    environment: "Indoor",
    sex: "Male",
    age_years: 6,
    zodiac_sign: "Leo",
  };
  const petEntry = await ensureEntry("pet_profile", petFields);
  await publishEntry("pet_profile", petEntry.uid, petFields.title);

  const blogFields = {
    title: "Everyday Pet Care Tips",
    featured_image: blogImageAsset,
    summary: "Simple daily habits to keep your cats and dogs happy and healthy.",
    cta_label: "Learn more",
    external_url: "https://www.whisker.com/blogs/pet-care",
  };
  const blogEntry = await ensureEntry("blog_post", blogFields);
  await publishEntry("blog_post", blogEntry.uid, blogFields.title);

  const homeFields = {
    title: "Home",
    devices_section_title: "Devices",
    devices_cta_label: "Add a Device",
    pets_section_title: "Pets",
    pets_cta_label: "Create a Pet Profile",
    blogs_section_title: "Blogs",
    featured_blogs: [{ uid: blogEntry.uid, _content_type_uid: "blog_post" }],
  };
  const homeEntry = await ensureEntry("home_page", homeFields);
  await publishEntry("home_page", homeEntry.uid, homeFields.title);

  console.log("\nDone.");
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
