# [001] Local resources directory + finished home page

## Objective
Add a `/resources` page that lists verified breast cancer resources for Madison County, Idaho and the surrounding Upper Valley / eastern Idaho region, organized into anchored category sections. Add site navigation, wire the six existing home-page cards to the matching resource sections, and replace the home page's placeholder contact block with real helplines.

## Context
This is a Phoenix 1.8 app. The home page is currently a single static template; there is no resources page, no navigation links, and the home cards point at `#` placeholders.

- The app layout component is `BcResourcesWeb.Layouts.app/1` in `lib/bc_resources_web/components/layouts.ex:36`. Every page wraps its content in `<Layouts.app flash={@flash}>`. The header (lines 39–49) contains only a logo link and `<.theme_toggle />` — no nav.
- The home template is `lib/bc_resources_web/controllers/page_html/home.html.heex`. It has six topic cards (lines 31–97) all with `href="#"`, and a "Talk to someone" section (lines 101–127) with a placeholder `<dl>` and a `<!-- TODO -->` comment.
- The page controller is `lib/bc_resources_web/controllers/page_controller.ex` (action `home/2`). HTML templates are embedded by `lib/bc_resources_web/controllers/page_html.ex` via `embed_templates "page_html/*"`.
- The router's browser scope is `lib/bc_resources_web/router.ex:17` (`scope "/", BcResourcesWeb`).
- Available components (`lib/bc_resources_web/components/core_components.ex`): `<.icon name="hero-..." />` (line 497), `<.button>` (line 114). Use `<.icon>` for all icons (never Heroicons modules).
- Design tokens (from `assets/css/app.css`): use semantic Tailwind classes already used in the home template — `bg-card`, `bg-muted`, `bg-accent`, `text-muted-foreground`, `text-foreground`, `text-primary`, `ring-black/5 dark:ring-white/10`, `border-black/5 dark:border-white/10`. These make dark mode work automatically. Reuse the existing card pattern from the home template (lines 32–41) for resource cards.
- `@conn` is available in these controller-rendered (dead view) templates, so `@conn.request_path` can be passed to the layout for active-nav highlighting.
- `AGENTS.md` rule: **never define multiple modules in one file** — the `Resource` struct goes in its own file. HEEx rules from `AGENTS.md`: use `{...}` for attribute interpolation and tag-body values, `<%= for ... %>` for comprehensions in tag bodies, list syntax for conditional classes, `<%!-- --%>` for comments.
- No database. Resource data lives in a plain Elixir module (the Postgres/Ecto setup stays unused and untouched).
- All contact details below were verified against primary sources during research. **Transcribe them exactly. Do not invent, "correct", or add resources, phone numbers, or addresses beyond this list.**

## Requirements

### Data module: `BcResources.Resources`

1. A `BcResources.Resources.Resource` struct (own file) with fields: `:category`, `:name`, `:description`, `:scope`, `:phone`, `:website`, `:address`, `:email`, `:note`. `@enforce_keys [:category, :name, :description, :scope]`. All other fields default to `nil`. `:scope` is one of `:local`, `:regional`, `:national`.

2. `BcResources.Resources` defines the categories (ordered) and the resources, with functions:
   - `categories/0` → ordered list of category maps, each `%{slug: String.t(), title: String.t(), icon: String.t(), blurb: String.t()}`.
   - `get_category/1` → category map for a slug, or `nil`.
   - `list_by_category/0` → ordered list of `{category_map, [%Resource{}]}` tuples, one per category in `categories/0` order. Within each category, resources are ordered `:local` first, then `:regional`, then `:national`; resources of the same scope keep their authored order.

3. Categories, in this exact order (`slug` → `title` → `icon` → `blurb`):
   - `"understanding"` → "Understanding Breast Cancer" → `"hero-book-open"` → "Plain-language, trustworthy information about diagnosis and treatment."
   - `"screening"` → "Screening & Mammograms" → `"hero-magnifying-glass"` → "Where to get a mammogram nearby, including free and low-cost options."
   - `"treatment"` → "Treatment & Oncology Care" → `"hero-clipboard-document-list"` → "Cancer care teams in the area and the wider region."
   - `"support"` → "Support & Someone to Talk To" → `"hero-users"` → "People to talk to — locally and through national helplines."
   - `"financial"` → "Financial & Practical Help" → `"hero-banknotes"` → "Help with the cost of screening, treatment, medication, and everyday needs."
   - `"transportation"` → "Transportation & Lodging" → `"hero-truck"` → "Getting to treatment and places to stay when care is far from home."
   - `"appearance"` → "Wigs, Prostheses & Appearance" → `"hero-sparkles"` → "Wigs, head coverings, breast prostheses, and appearance support."
   - `"caregivers"` → "For Caregivers & Family" → `"hero-heart"` → "Support for the people caring for someone through breast cancer."

4. The resources, by category. Format below is `name` — scope — `phone` — `website` — `address` — `email` — note — description. A blank field means `nil`.

   **understanding**
   - "National Cancer Institute" — `:national` — — `https://www.cancer.gov/types/breast` — — — — "In-depth, trusted information on breast cancer from the U.S. government."
   - "American Cancer Society — Breast Cancer" — `:national` — — `https://www.cancer.org/cancer/types/breast-cancer.html` — — — — "What breast cancer is, the types, and what to expect at each step."
   - "Susan G. Komen" — `:national` — — `https://www.komen.org/breast-cancer/` — — — — "Plain-language guides covering diagnosis, treatment, and survivorship."
   - "Breastcancer.org" — `:national` — — `https://www.breastcancer.org/` — — — — "Medically reviewed guides plus a large community of patients and survivors."
   - "Comprehensive Cancer Alliance for Idaho (CCAI)" — `:regional` — — `https://ccaiidaho.org/resources` — — — — "A statewide partnership with an Idaho-specific cancer resource directory."

   **screening**
   - "Idaho Women's Health Check (Eastern Idaho Public Health)" — `:local` — `208-522-0310` — `https://eiph.id.gov/clinical-services-program/womens-health-check/` — `1250 Hollipark Dr, Idaho Falls, ID 83401` — `WHC@dhw.idaho.gov` — "Free for women who meet income guidelines (generally under 200% of the federal poverty level) and have no insurance. Covers Madison County. Statewide line: 208-334-5805." — "Free breast and cervical cancer screening — including mammograms — for income-eligible, uninsured women."
   - "Teton Radiology Madison" — `:local` — `208-356-4888` — — `425 E 4th N, Rexburg, ID 83440` — — — "Mammograms in Rexburg; the site where grant-funded mammograms are performed and the annual Brake for Breakfast is held."
   - "Idaho Medical Imaging Center (Madisonhealth)" — `:local` — `208-359-6900` — `https://madisonhealth.org/` — `450 E Main St, Rexburg, ID 83440` — — "Ask about the Patient Assistance Application (available in English and Spanish)." — "Medical imaging in Rexburg, including breast imaging."
   - "Madison Memorial Hospital Foundation — Mammogram Assistance" — `:local` — `208-359-6900` — — — — "Grant funds help cover the cost of a mammogram for those who can't afford one; performed at Teton Radiology Madison." — "Financial help so cost isn't a barrier to getting screened."
   - "EIRMC Women's Imaging" — `:regional` — `208-227-2612` — `https://www.eirmc.com/specialties/womens-care/breast-health` — `3100 Channing Way, Idaho Falls, ID 83404` — — — "3D mammography, breast ultrasound, biopsy, and breast cancer risk assessment in Idaho Falls."
   - "Mountain View Hospital Imaging" — `:regional` — `208-557-2864` — `https://www.mountainviewhospital.org/services/imaging/digital-mammography/` — `2325 Coronado St, Idaho Falls, ID 83404` — — — "ACR-accredited 3D mammography in Idaho Falls."

   **treatment**
   - "Madisonhealth Cancer Care & Nurse Navigators" — `:local` — `208-359-9848` — `https://madisonhealth.org/madisonhealth-cancer-care/` — `450 E Main St, Rexburg, ID 83440` — — "Madisonhealth is a Huntsman Cancer Institute affiliate — ask about referrals, clinical trials, and genetic counseling. Huntsman affiliate coordinator: 801-646-4204." — "Local oncology care in Rexburg. Nurse navigators coordinate appointments, answer questions, and connect you to advanced care."
   - "Teton Cancer Institute — Rexburg" — `:local` — `208-356-9559` — `https://www.tetoncancer.com/` — `380 Walker Dr, Rexburg, ID 83440` — — — "Medical oncology in Rexburg, affiliated with Mountain View Hospital."
   - "Teton Cancer Institute — Idaho Falls" — `:regional` — `208-523-1100` — `https://www.tetoncancer.com/` — `1957 17th St, Idaho Falls, ID 83404` — — — "Medical oncology in Idaho Falls."
   - "Teton Cancer Institute — Radiation Oncology" — `:regional` — `208-542-7220` — `https://www.tetoncancer.com/` — `1550 Hoopes Ave, Idaho Falls, ID 83404` — — — "Radiation oncology in Idaho Falls."
   - "Idaho Cancer Center at EIRMC" — `:regional` — `844-706-8773` — `https://www.eirmc.com/specialties/oncology` — `3100 Channing Way, Idaho Falls, ID 83404` — — "Phone reaches EIRMC's 24/7 Consult-A-Nurse line." — "Full oncology program in Idaho Falls: medical and radiation oncology, surgery, nurse navigator, and genetic counseling."
   - "Huntsman Cancer Institute (University of Utah)" — `:regional` — `801-646-4204` — `https://healthcare.utah.edu/huntsmancancerinstitute` — — — "Phone is the Madisonhealth Huntsman affiliate coordinator, who can help with referrals." — "The only NCI-designated comprehensive cancer center serving Idaho — advanced treatment, clinical trials, and genetic counseling in Salt Lake City."

   **support**
   - "Madisonhealth Social Work & Emotional Support" — `:local` — `208-206-2937` — — — — — "Talk with a social worker about the emotional side of a diagnosis."
   - "Madisonhealth Ostomy Support Group" — `:local` — `208-359-9848` — — — — — "A monthly support group plus ostomy nurse consults, in person or by phone."
   - "EIRMC Support Groups" — `:regional` — — `https://eirmc.com/service/resources` — — — — "Cancer support groups in Idaho Falls."
   - "American Cancer Society — Reach to Recovery" — `:national` — `1-800-227-2345` — `https://www.cancer.org/` — — — — "One-on-one support from trained breast cancer survivors who have been there."
   - "Susan G. Komen Breast Care Helpline" — `:national` — `1-877-465-6636` — `https://www.komen.org/support-resources/breast-cancer-helpline/` — — `helpline@komen.org` — — "Talk to someone about diagnosis, treatment, and finding local help."
   - "Living Beyond Breast Cancer Helpline" — `:national` — `1-888-753-5222` — `https://www.lbbc.org/` — — — — "Free, confidential support from people who understand breast cancer."
   - "Young Survival Coalition" — `:national` — `1-877-972-1011` — `https://youngsurvival.org/` — — — — "Support and resources focused on young women diagnosed with breast cancer."

   **financial**
   - "Madisonhealth Medication Assistance Coordinator" — `:local` — `208-359-9882` — — — — — "Help paying for cancer medications."
   - "United Way 2-1-1 Idaho" — `:local` — `211` — `https://www.211.org/` — — — "Dial 211 to reach a local resource specialist." — "A free, confidential line connecting you to local help with food, housing, utilities, and more."
   - "Susan G. Komen — Financial & Treatment Assistance" — `:national` — `1-877-465-6636` — `https://www.komen.org/support-resources/financial-assistance/` — — `helpline@komen.org` — "For people in active treatment, generally with household income at or below 300% of the federal poverty level." — "Grants ($500–$750) to help with everyday costs during treatment, plus help finding local assistance."
   - "American Cancer Society" — `:national` — `1-800-227-2345` — `https://www.cancer.org/` — — — — "A 24/7 helpline with referrals to programs and services across Idaho."
   - "CancerCare" — `:national` — `1-800-813-4673` — `https://www.cancercare.org/` — — — — "Free professional counseling plus financial assistance for treatment-related costs."
   - "PAN Foundation FundFinder" — `:national` — — `https://fundfinder.panfoundation.org/` — — — — "A free tool that alerts you when assistance funds open for treatment costs."
   - "Family Reach" — `:national` — — `https://familyreach.org/` — — — — "Financial help for families facing cancer — bills, transportation, and food."
   - "Triage Cancer" — `:national` — — `https://triagecancer.org/` — — — — "Free education on the legal and financial side of cancer: insurance, work, and finances."

   **transportation**
   - "American Cancer Society — Road To Recovery" — `:national` — `1-800-227-2345` — `https://www.cancer.org/support-programs-and-services/road-to-recovery.html` — — — — "Free rides to and from treatment from trained volunteer drivers."
   - "American Cancer Society — Hope Lodge (Salt Lake City)" — `:regional` — `1-800-227-2345` — `https://www.cancer.org/support-programs-and-services/patient-lodging/hope-lodge/salt-lake-city.html` — — — — "Free lodging when treatment in Salt Lake City is far from home."
   - "Huntsman Cancer Institute — Patient & Family Housing" — `:regional` — — `https://healthcare.utah.edu/huntsmancancerinstitute/patient-services` — — — — "Affordable lodging for patients and families traveling to Salt Lake City for care."

   **appearance**
   - "Madisonhealth Wig Assistance" — `:local` — `208-359-9848` — — — — "Ask the nurse navigators." — "Help finding wigs and head coverings, through the Madisonhealth nurse navigators."
   - "The Medicine Shoppe (Rexburg)" — `:local` — `208-356-4481` — `https://rexburg.medicineshoppe.com/` — — — — "Breast prostheses and post-surgery fitting in Rexburg."
   - "American Cancer Society — Wigs & EverYou" — `:national` — `1-800-227-2345` — `https://www.cancer.org/support-programs-and-services/everyou.html` — — — — "Free wig resources and an online shop for wigs, headwear, and post-surgery products."
   - "Look Good Feel Better" — `:national` — — `https://lookgoodfeelbetter.org/` — — — — "Free workshops on managing appearance changes during treatment."
   - "Heavenly Hats" — `:national` — — `https://www.heavenlyhats.org/` — — — — "Free hats for people losing their hair during treatment."

   **caregivers**
   - "Madisonhealth Social Work" — `:local` — `208-206-2937` — — — — — "Help for families navigating a diagnosis."
   - "American Cancer Society — Caregiver Resources" — `:national` — `1-800-227-2345` — `https://www.cancer.org/cancer/caregivers.html` — — — — "Practical guidance for caring for someone with cancer."
   - "CancerCare — Support for Caregivers" — `:national` — `1-800-813-4673` — `https://www.cancercare.org/` — — — — "Free counseling and support groups for family and friends."
   - "Family Reach" — `:national` — — `https://familyreach.org/` — — — — "Financial help for families facing the costs of cancer."

### Resources page: `/resources`

5. Add route `get "/resources", PageController, :resources` to the browser scope in the router.

6. Add a `resources/2` action to `PageController` that renders the `:resources` template. Set a page title (e.g. `assign(conn, :page_title, "Resources")`).

7. Create `resources.html.heex` that wraps content in `<Layouts.app flash={@flash} current_path={@conn.request_path}>` and renders, reading from `BcResources.Resources.list_by_category/0`:
   - A page heading ("Find resources near you") and a short intro paragraph.
   - A visible note: **"Details can change — please call ahead to confirm hours, costs, and services before you go."**
   - A quick-links row at the top: one link per category, each pointing to `#<slug>`, labeled with the category title.
   - One `<section id={slug}>` per category, each showing the category `icon`, `title`, and `blurb`, followed by a responsive grid of resource cards.
   - Each resource card shows: the resource `name`; a small scope badge reading "Local", "Regional", or "National" based on `scope`; the `description`; and whichever contact fields are present —
     - `phone` rendered as a `tel:` link (href = `"tel:" <> String.replace(phone, ~r/\D/, "")`),
     - `website` rendered as a link with `target="_blank"` and `rel="noopener"`,
     - `address` as text,
     - `email` as a `mailto:` link,
     - `note` as muted helper text.
   - Cards must only render a contact line when that field is non-`nil` (no empty "Phone:" labels).

### Navigation (shared layout)

8. Add `attr :current_path, :string, default: nil` to `Layouts.app/1` and render a header `<nav>` (between the logo and `<.theme_toggle />`) with text links: "Home" → `/`, "Resources" → `/resources`. The link whose `href` equals `current_path` gets `aria-current="page"` and a visually-active style (e.g. `text-foreground font-medium`); the others use `text-muted-foreground`. The nav is responsive and does not overflow on small screens.

9. Update `home.html.heex` to pass `current_path={@conn.request_path}` to `<Layouts.app>` so the active-nav state is correct on the home page.

### Home page wiring

10. Change the six home-page cards' `href="#"` to point at the resources sections (keep card text and icons unchanged):
    - "Understanding breast cancer" → `/resources#understanding`
    - "Screening & early detection" → `/resources#screening`
    - "Local support & services" → `/resources#support`
    - "Treatment & what to expect" → `/resources#treatment`
    - "For caregivers & family" → `/resources#caregivers`
    - "Financial & practical help" → `/resources#financial`
    Remove the `<!-- TODO: point each card's href ... -->` comment.

11. Replace the placeholder `<dl>` and its `<!-- TODO: replace with verified local contact details ... -->` comment in the "Talk to someone" section with a list of helplines (each name + a `tel:` link). Keep the section heading and intro paragraph, and leave the "If it's an emergency / 911" aside unchanged. Helplines:
    - "American Cancer Society (24/7)" — `1-800-227-2345`
    - "Susan G. Komen Breast Care Helpline" — `1-877-465-6636`
    - "CancerCare" — `1-800-813-4673`
    - "Madisonhealth Nurse Navigators (local)" — `208-359-9848`

## Files
- `lib/bc_resources/resources/resource.ex` — Create. `BcResources.Resources.Resource` struct.
- `lib/bc_resources/resources.ex` — Create. `BcResources.Resources` context: category definitions, all resource data, and `categories/0`, `get_category/1`, `list_by_category/0`.
- `lib/bc_resources_web/router.ex` — Modify. Add the `/resources` route.
- `lib/bc_resources_web/controllers/page_controller.ex` — Modify. Add the `resources/2` action.
- `lib/bc_resources_web/controllers/page_html/resources.html.heex` — Create. The resources directory page.
- `lib/bc_resources_web/components/layouts.ex` — Modify. Add `current_path` attr and header nav (Home, Resources).
- `lib/bc_resources_web/controllers/page_html/home.html.heex` — Modify. Pass `current_path`, wire the six cards to `/resources#...`, replace the contact placeholder with helplines, remove TODO comments.
- `test/bc_resources/resources_test.exs` — Create. Tests for the `Resources` context.
- `test/bc_resources_web/controllers/page_controller_test.exs` — Modify. Add `/resources` tests and home-page wiring assertions.

## Test expectations
- `categories/0` returns the eight categories in the specified order; each has `:slug`, `:title`, `:icon`, `:blurb`.
- `get_category/1` returns the `"screening"` category map and `nil` for an unknown slug.
- `list_by_category/0` returns one tuple per category; within a category, `:local` resources come before `:regional` before `:national`.
- Every resource has non-nil `:category`, `:name`, `:description`, and a `:scope` in `[:local, :regional, :national]`.
- A known local resource is present — e.g. some resource has phone `"208-359-9848"`, and one is named `"Idaho Women's Health Check (Eastern Idaho Public Health)"`.
- `GET /resources` returns 200 and the HTML contains the section anchors `id="screening"` and `id="treatment"`, a known resource name (e.g. "Teton Cancer Institute — Rexburg"), and at least one `tel:` link.
- `GET /` returns 200; the six cards link to `/resources#understanding`, `/resources#screening`, `/resources#support`, `/resources#treatment`, `/resources#caregivers`, `/resources#financial`; the page contains the helpline number `1-800-227-2345`; no card in the topic grid still uses `href="#"`.
- The rendered layout contains a nav link to `/resources`.

## Boundaries
- Does NOT use a database or Ecto — resource data is defined in Elixir source.
- Does NOT add an events page or any event content.
- Does NOT add a search or filter feature on the resources page.
- Does NOT change the footer, the theme toggle, the hero buttons, or the emergency 911 aside.
- Does NOT add, remove, or alter any resource, phone number, address, or URL beyond the list in this spec.
- Does NOT add an admin UI or any way to edit resources at runtime.
