defmodule BcResources.Resources do
  @moduledoc """
  Verified breast cancer resources for Madison County, Idaho and the
  surrounding Upper Valley / eastern Idaho region.

  Data is defined in source — there is no database.
  """

  alias BcResources.Resources.Resource

  @categories [
    %{
      slug: "understanding",
      title: "Understanding Breast Cancer",
      icon: "hero-book-open",
      blurb: "Plain-language, trustworthy information about diagnosis and treatment."
    },
    %{
      slug: "screening",
      title: "Screening & Mammograms",
      icon: "hero-magnifying-glass",
      blurb: "Where to get a mammogram nearby, including free and low-cost options."
    },
    %{
      slug: "treatment",
      title: "Treatment & Oncology Care",
      icon: "hero-clipboard-document-list",
      blurb: "Cancer care teams in the area and the wider region."
    },
    %{
      slug: "support",
      title: "Support & Someone to Talk To",
      icon: "hero-users",
      blurb: "People to talk to — locally and through national helplines."
    },
    %{
      slug: "financial",
      title: "Financial & Practical Help",
      icon: "hero-banknotes",
      blurb: "Help with the cost of screening, treatment, medication, and everyday needs."
    },
    %{
      slug: "transportation",
      title: "Transportation & Lodging",
      icon: "hero-truck",
      blurb: "Getting to treatment and places to stay when care is far from home."
    },
    %{
      slug: "appearance",
      title: "Wigs, Prostheses & Appearance",
      icon: "hero-sparkles",
      blurb: "Wigs, head coverings, breast prostheses, and appearance support."
    },
    %{
      slug: "caregivers",
      title: "For Caregivers & Family",
      icon: "hero-heart",
      blurb: "Support for the people caring for someone through breast cancer."
    }
  ]

  @resources [
    # understanding
    %Resource{
      category: "understanding",
      name: "National Cancer Institute",
      scope: :national,
      website: "https://www.cancer.gov/types/breast",
      description: "In-depth, trusted information on breast cancer from the U.S. government."
    },
    %Resource{
      category: "understanding",
      name: "American Cancer Society — Breast Cancer",
      scope: :national,
      website: "https://www.cancer.org/cancer/types/breast-cancer.html",
      description: "What breast cancer is, the types, and what to expect at each step."
    },
    %Resource{
      category: "understanding",
      name: "Susan G. Komen",
      scope: :national,
      website: "https://www.komen.org/breast-cancer/",
      description: "Plain-language guides covering diagnosis, treatment, and survivorship."
    },
    %Resource{
      category: "understanding",
      name: "Breastcancer.org",
      scope: :national,
      website: "https://www.breastcancer.org/",
      description: "Medically reviewed guides plus a large community of patients and survivors."
    },
    %Resource{
      category: "understanding",
      name: "Comprehensive Cancer Alliance for Idaho (CCAI)",
      scope: :regional,
      website: "https://ccaiidaho.org/resources",
      description: "A statewide partnership with an Idaho-specific cancer resource directory."
    },

    # screening
    %Resource{
      category: "screening",
      name: "Idaho Women's Health Check (Eastern Idaho Public Health)",
      scope: :local,
      phone: "208-522-0310",
      website: "https://eiph.id.gov/clinical-services-program/womens-health-check/",
      address: "1250 Hollipark Dr, Idaho Falls, ID 83401",
      email: "WHC@dhw.idaho.gov",
      note:
        "Free for women who meet income guidelines (generally under 200% of the federal poverty level) and have no insurance. Covers Madison County. Statewide line: 208-334-5805.",
      description:
        "Free breast and cervical cancer screening — including mammograms — for income-eligible, uninsured women."
    },
    %Resource{
      category: "screening",
      name: "Teton Radiology Madison",
      scope: :local,
      phone: "208-356-4888",
      address: "425 E 4th N, Rexburg, ID 83440",
      description:
        "Mammograms in Rexburg; the site where grant-funded mammograms are performed and the annual Brake for Breakfast is held."
    },
    %Resource{
      category: "screening",
      name: "Idaho Medical Imaging Center (Madisonhealth)",
      scope: :local,
      phone: "208-359-6900",
      website: "https://madisonhealth.org/",
      address: "450 E Main St, Rexburg, ID 83440",
      note: "Ask about the Patient Assistance Application (available in English and Spanish).",
      description: "Medical imaging in Rexburg, including breast imaging."
    },
    %Resource{
      category: "screening",
      name: "Madison Memorial Hospital Foundation — Mammogram Assistance",
      scope: :local,
      phone: "208-359-6900",
      note:
        "Grant funds help cover the cost of a mammogram for those who can't afford one; performed at Teton Radiology Madison.",
      description: "Financial help so cost isn't a barrier to getting screened."
    },
    %Resource{
      category: "screening",
      name: "EIRMC Women's Imaging",
      scope: :regional,
      phone: "208-227-2612",
      website: "https://www.eirmc.com/specialties/womens-care/breast-health",
      address: "3100 Channing Way, Idaho Falls, ID 83404",
      description:
        "3D mammography, breast ultrasound, biopsy, and breast cancer risk assessment in Idaho Falls."
    },
    %Resource{
      category: "screening",
      name: "Mountain View Hospital Imaging",
      scope: :regional,
      phone: "208-557-2864",
      website: "https://www.mountainviewhospital.org/services/imaging/digital-mammography/",
      address: "2325 Coronado St, Idaho Falls, ID 83404",
      description: "ACR-accredited 3D mammography in Idaho Falls."
    },

    # treatment
    %Resource{
      category: "treatment",
      name: "Madisonhealth Cancer Care & Nurse Navigators",
      scope: :local,
      phone: "208-359-9848",
      website: "https://madisonhealth.org/madisonhealth-cancer-care/",
      address: "450 E Main St, Rexburg, ID 83440",
      note:
        "Madisonhealth is a Huntsman Cancer Institute affiliate — ask about referrals, clinical trials, and genetic counseling. Huntsman affiliate coordinator: 801-646-4204.",
      description:
        "Local oncology care in Rexburg. Nurse navigators coordinate appointments, answer questions, and connect you to advanced care."
    },
    %Resource{
      category: "treatment",
      name: "Teton Cancer Institute — Rexburg",
      scope: :local,
      phone: "208-356-9559",
      website: "https://www.tetoncancer.com/",
      address: "380 Walker Dr, Rexburg, ID 83440",
      description: "Medical oncology in Rexburg, affiliated with Mountain View Hospital."
    },
    %Resource{
      category: "treatment",
      name: "Teton Cancer Institute — Idaho Falls",
      scope: :regional,
      phone: "208-523-1100",
      website: "https://www.tetoncancer.com/",
      address: "1957 17th St, Idaho Falls, ID 83404",
      description: "Medical oncology in Idaho Falls."
    },
    %Resource{
      category: "treatment",
      name: "Teton Cancer Institute — Radiation Oncology",
      scope: :regional,
      phone: "208-542-7220",
      website: "https://www.tetoncancer.com/",
      address: "1550 Hoopes Ave, Idaho Falls, ID 83404",
      description: "Radiation oncology in Idaho Falls."
    },
    %Resource{
      category: "treatment",
      name: "Idaho Cancer Center at EIRMC",
      scope: :regional,
      phone: "844-706-8773",
      website: "https://www.eirmc.com/specialties/oncology",
      address: "3100 Channing Way, Idaho Falls, ID 83404",
      note: "Phone reaches EIRMC's 24/7 Consult-A-Nurse line.",
      description:
        "Full oncology program in Idaho Falls: medical and radiation oncology, surgery, nurse navigator, and genetic counseling."
    },
    %Resource{
      category: "treatment",
      name: "Huntsman Cancer Institute (University of Utah)",
      scope: :regional,
      phone: "801-646-4204",
      website: "https://healthcare.utah.edu/huntsmancancerinstitute",
      note:
        "Phone is the Madisonhealth Huntsman affiliate coordinator, who can help with referrals.",
      description:
        "The only NCI-designated comprehensive cancer center serving Idaho — advanced treatment, clinical trials, and genetic counseling in Salt Lake City."
    },

    # support
    %Resource{
      category: "support",
      name: "Madisonhealth Social Work & Emotional Support",
      scope: :local,
      phone: "208-206-2937",
      description: "Talk with a social worker about the emotional side of a diagnosis."
    },
    %Resource{
      category: "support",
      name: "Madisonhealth Ostomy Support Group",
      scope: :local,
      phone: "208-359-9848",
      description: "A monthly support group plus ostomy nurse consults, in person or by phone."
    },
    %Resource{
      category: "support",
      name: "EIRMC Support Groups",
      scope: :regional,
      website: "https://eirmc.com/service/resources",
      description: "Cancer support groups in Idaho Falls."
    },
    %Resource{
      category: "support",
      name: "American Cancer Society — Reach to Recovery",
      scope: :national,
      phone: "1-800-227-2345",
      website: "https://www.cancer.org/",
      description: "One-on-one support from trained breast cancer survivors who have been there."
    },
    %Resource{
      category: "support",
      name: "Susan G. Komen Breast Care Helpline",
      scope: :national,
      phone: "1-877-465-6636",
      website: "https://www.komen.org/support-resources/breast-cancer-helpline/",
      email: "helpline@komen.org",
      description: "Talk to someone about diagnosis, treatment, and finding local help."
    },
    %Resource{
      category: "support",
      name: "Living Beyond Breast Cancer Helpline",
      scope: :national,
      phone: "1-888-753-5222",
      website: "https://www.lbbc.org/",
      description: "Free, confidential support from people who understand breast cancer."
    },
    %Resource{
      category: "support",
      name: "Young Survival Coalition",
      scope: :national,
      phone: "1-877-972-1011",
      website: "https://youngsurvival.org/",
      description: "Support and resources focused on young women diagnosed with breast cancer."
    },

    # financial
    %Resource{
      category: "financial",
      name: "Madisonhealth Medication Assistance Coordinator",
      scope: :local,
      phone: "208-359-9882",
      description: "Help paying for cancer medications."
    },
    %Resource{
      category: "financial",
      name: "United Way 2-1-1 Idaho",
      scope: :local,
      phone: "211",
      website: "https://www.211.org/",
      note: "Dial 211 to reach a local resource specialist.",
      description:
        "A free, confidential line connecting you to local help with food, housing, utilities, and more."
    },
    %Resource{
      category: "financial",
      name: "Susan G. Komen — Financial & Treatment Assistance",
      scope: :national,
      phone: "1-877-465-6636",
      website: "https://www.komen.org/support-resources/financial-assistance/",
      email: "helpline@komen.org",
      note:
        "For people in active treatment, generally with household income at or below 300% of the federal poverty level.",
      description:
        "Grants ($500–$750) to help with everyday costs during treatment, plus help finding local assistance."
    },
    %Resource{
      category: "financial",
      name: "American Cancer Society",
      scope: :national,
      phone: "1-800-227-2345",
      website: "https://www.cancer.org/",
      description: "A 24/7 helpline with referrals to programs and services across Idaho."
    },
    %Resource{
      category: "financial",
      name: "CancerCare",
      scope: :national,
      phone: "1-800-813-4673",
      website: "https://www.cancercare.org/",
      description:
        "Free professional counseling plus financial assistance for treatment-related costs."
    },
    %Resource{
      category: "financial",
      name: "PAN Foundation FundFinder",
      scope: :national,
      website: "https://fundfinder.panfoundation.org/",
      description: "A free tool that alerts you when assistance funds open for treatment costs."
    },
    %Resource{
      category: "financial",
      name: "Family Reach",
      scope: :national,
      website: "https://familyreach.org/",
      description: "Financial help for families facing cancer — bills, transportation, and food."
    },
    %Resource{
      category: "financial",
      name: "Triage Cancer",
      scope: :national,
      website: "https://triagecancer.org/",
      description:
        "Free education on the legal and financial side of cancer: insurance, work, and finances."
    },

    # transportation
    %Resource{
      category: "transportation",
      name: "American Cancer Society — Road To Recovery",
      scope: :national,
      phone: "1-800-227-2345",
      website: "https://www.cancer.org/support-programs-and-services/road-to-recovery.html",
      description: "Free rides to and from treatment from trained volunteer drivers."
    },
    %Resource{
      category: "transportation",
      name: "American Cancer Society — Hope Lodge (Salt Lake City)",
      scope: :regional,
      phone: "1-800-227-2345",
      website:
        "https://www.cancer.org/support-programs-and-services/patient-lodging/hope-lodge/salt-lake-city.html",
      description: "Free lodging when treatment in Salt Lake City is far from home."
    },
    %Resource{
      category: "transportation",
      name: "Huntsman Cancer Institute — Patient & Family Housing",
      scope: :regional,
      website: "https://healthcare.utah.edu/huntsmancancerinstitute/patient-services",
      description:
        "Affordable lodging for patients and families traveling to Salt Lake City for care."
    },

    # appearance
    %Resource{
      category: "appearance",
      name: "Madisonhealth Wig Assistance",
      scope: :local,
      phone: "208-359-9848",
      note: "Ask the nurse navigators.",
      description:
        "Help finding wigs and head coverings, through the Madisonhealth nurse navigators."
    },
    %Resource{
      category: "appearance",
      name: "The Medicine Shoppe (Rexburg)",
      scope: :local,
      phone: "208-356-4481",
      website: "https://rexburg.medicineshoppe.com/",
      description: "Breast prostheses and post-surgery fitting in Rexburg."
    },
    %Resource{
      category: "appearance",
      name: "American Cancer Society — Wigs & EverYou",
      scope: :national,
      phone: "1-800-227-2345",
      website: "https://www.cancer.org/support-programs-and-services/everyou.html",
      description:
        "Free wig resources and an online shop for wigs, headwear, and post-surgery products."
    },
    %Resource{
      category: "appearance",
      name: "Look Good Feel Better",
      scope: :national,
      website: "https://lookgoodfeelbetter.org/",
      description: "Free workshops on managing appearance changes during treatment."
    },
    %Resource{
      category: "appearance",
      name: "Heavenly Hats",
      scope: :national,
      website: "https://www.heavenlyhats.org/",
      description: "Free hats for people losing their hair during treatment."
    },

    # caregivers
    %Resource{
      category: "caregivers",
      name: "Madisonhealth Social Work",
      scope: :local,
      phone: "208-206-2937",
      description: "Help for families navigating a diagnosis."
    },
    %Resource{
      category: "caregivers",
      name: "American Cancer Society — Caregiver Resources",
      scope: :national,
      phone: "1-800-227-2345",
      website: "https://www.cancer.org/cancer/caregivers.html",
      description: "Practical guidance for caring for someone with cancer."
    },
    %Resource{
      category: "caregivers",
      name: "CancerCare — Support for Caregivers",
      scope: :national,
      phone: "1-800-813-4673",
      website: "https://www.cancercare.org/",
      description: "Free counseling and support groups for family and friends."
    },
    %Resource{
      category: "caregivers",
      name: "Family Reach",
      scope: :national,
      website: "https://familyreach.org/",
      description: "Financial help for families facing the costs of cancer."
    }
  ]

  @scope_order %{local: 0, regional: 1, national: 2}

  @doc """
  Ordered list of category maps.
  """
  def categories, do: @categories

  @doc """
  Returns the category map for `slug`, or `nil` if there is no match.
  """
  def get_category(slug) do
    Enum.find(@categories, fn category -> category.slug == slug end)
  end

  @doc """
  Ordered list of `{category_map, [%Resource{}]}` tuples, one per category.

  Within each category, resources are ordered `:local`, then `:regional`,
  then `:national`; resources of the same scope keep their authored order.
  """
  def list_by_category do
    Enum.map(@categories, fn category ->
      resources =
        @resources
        |> Enum.filter(fn resource -> resource.category == category.slug end)
        |> Enum.sort_by(fn resource -> @scope_order[resource.scope] end)

      {category, resources}
    end)
  end
end
