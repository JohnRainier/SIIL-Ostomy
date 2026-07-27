# SIIL Ostomy — Operating Notes

Durable facts for Claude sessions on this account. This file persists; the
session container does not.

## Access held by John (j.rainier@siilostomy.com)

- **John has access to the `hola@siilostomy.com` mailbox.** When something can
  only be actioned from `hola@`, John can do it himself — do not route it to
  someone else or treat it as blocked.

## Group chats

- **"GC" means a WhatsApp group.** These live under the **EL SIIL** WhatsApp
  community. Known groups: `SIIL - STOCKS&LOGISTICS`, `Hetzner - WatchDog`.
- **Always ask which GC before sending.** Never assume. It is not Google Chat
  and not Telegram.

## Carrier / customs

- **UPS Customer Information Exchange (UCIX)** authorises only
  `elena.gea@siilostomy.com` and `hola@siilostomy.com`. `j.rainier@` is NOT an
  authorised addressee — alerts forwarded to it cannot be actioned from there.
- UCIX links expire **5 days** after the email is issued. Always use the newest
  notice.
- UPS Spain desks:
  | Desk | Address |
  |---|---|
  | Imports (goods held entering Spain) | `brokeragees@ups.com` |
  | Exports | `expes@ups.com` |
  | Customer service | `clientespain@ups.com` |
  | Account exec (Abraham Clemente) | `aclemente@ups.com` |
  | Urgent cover for Abraham | `aandrino@ups.com` |
- A shipment **into** Spain is an import — use the brokerage desk, not exports.
- UPS Spain commercial-invoice checklist: sender address, consignee address,
  exporter NIF/CIF, product description incl. tariff heading, country of origin,
  **value per product with currency (minimum 1.00 EUR)**, total value with
  currency. Invoices to the USA must be in English.

## Entity identifiers (NAGAE LINE S.L.)

- CIF / NIF: `B88479480` (written `B-88479480` on customs letters)
- EORI (ES): `ESB88479480`
- UK VAT / EORI: `GB 503220651` / `GB503220651000`
- Registered address: Calle Santiago Bernabéu 10, 4ºA, 28036 Madrid, Spain
- Administradora / signatory on customs declarations: **Dña. María Elena Gea García**
- Do NOT use `ES8884479480` — it appears in some old emails and is malformed.

## Warehouses

- **TC Logistics (Wilkes-Barre, PA, USA)** — 180 Courtright St, Unit F,
  Wilkes-Barre PA 18702-1827. Contacts: Kenny Russell (`wilkes@` /
  `kenny@tclogisticsgroup.com`), Levi Cohen (`support@` /
  `lcohen@tclogisticsgroup.com`, ext. 310). Work is requested via Slack; WMS
  references show as "Slack Request <date>". TC does **not** handle
  international freight or customs itself.
- **Turylogistics, S.L. (Daganzo, Spain)** — C. Pedro Duque 1, Módulo 6B,
  28814 Daganzo de Arriba, Madrid. Inbound mailbox
  `logistica.siilostomy@turyelectro.es`. Key contact Virginia Durán
  (`v.duran@turylogisticsecommerce.com`, ext. 490).
  - Tury will **not** book stock in until an *entrada* is generated in their
    platform. They have 48h from physical receipt to process it. This step is
    routinely missed on inbound transfers — always confirm it.
  - `Turyelectro Galicia, S.L.` (O Porriño, Pontevedra) is a different site,
    not the Daganzo warehouse.

## Known defects in `export_docs` (Hetzner)

The document generator that produces proforma invoices, packing lists and
labels has two hard-coded values that cause customs holds:

1. Declared value `0.10/unit` — below UPS Spain's 1.00 EUR per-product minimum.
2. HS code `62129000` (abdominal support garments) applied to every SKU.

Correct code for AP02000 (adhesive velour hook-and-loop tape) is **`5806 10 00`**.
`62129000` is only right for the WW wrap / lingerie family.

## Tooling constraints in remote sessions

- `api.telegram.org` is **blocked** by egress policy (403 on CONNECT). Do not
  try to route around it.
- Zapier's Gmail connector is authenticated as **`hola@siilostomy.com`**, not
  `j.rainier@`. The Gmail MCP reads `j.rainier@`. They see different mailboxes.
- Zapier Gmail can send mail and fetch attachments; the Gmail MCP can only
  create drafts and cannot download attachments.
- Shippo's Zapier connector cannot buy labels (only creates order records).
- Scheduled routines created from a remote session may carry **no MCP
  connectors** — they will fire but cannot read mail. Create them from the
  claude.ai Routines UI if they need Gmail.
