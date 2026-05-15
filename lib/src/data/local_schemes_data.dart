import '../models/models.dart';

/// 📊 Comprehensive local database of real Indian government schemes
class LocalSchemesData {
  static List<GovernmentScheme> getAllSchemes() => _schemes;

  static final List<GovernmentScheme> _schemes = [
    // ━━━ EDUCATION ━━━
    GovernmentScheme(
      id: 'pm-vidyalakshmi',
      name: 'PM Vidyalakshmi Yojana',
      description:
          'Provides education loans up to ₹10 lakh for meritorious students from economically weaker sections pursuing higher education in quality institutions across India.',
      category: 'Education',
      eligibility:
          'Indian citizen, admitted to recognized institution, family income below ₹8 lakh/year, no collateral required for loans up to ₹7.5 lakh.',
      requiredDocuments: [
        'Aadhar Card',
        'PAN Card',
        '10th & 12th Marksheets',
        'College Admission Letter',
        'Family Income Certificate',
        'Bank Account Details',
        'Passport Size Photos (2)',
      ],
      applicationSteps: [
        'Visit the PM Vidyalakshmi portal',
        'Register with your Aadhar and mobile number',
        'Fill in academic and financial details',
        'Upload required documents',
        'Select preferred banks for loan',
        'Submit application and track status',
      ],
      officialWebsiteUrl: 'https://www.vidyalakshmi.co.in/',
      deadline: DateTime(2026, 7, 31),
      state: null,
      ministry: 'Ministry of Education',
      benefitAmount: 1000000,
      totalBeneficiaries: 500000,
      createdAt: DateTime(2024, 1, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'national-scholarship',
      name: 'National Scholarship Portal (NSP)',
      description:
          'Unified platform offering 100+ scholarship schemes from central and state governments for students at all levels from Class 1 to PhD.',
      category: 'Education',
      eligibility:
          'Indian citizen, enrolled in recognized institution, meets income criteria of specific scholarship (varies by scheme).',
      requiredDocuments: [
        'Aadhar Card',
        'Bank Account (linked to Aadhar)',
        'Previous Year Marksheet',
        'Income Certificate',
        'Caste Certificate (if applicable)',
        'Institution Verification',
        'Domicile Certificate',
      ],
      applicationSteps: [
        'Register on scholarships.gov.in',
        'Complete One-Time Registration',
        'Browse and select eligible scholarships',
        'Fill application with academic details',
        'Upload documents and submit',
        'Institute verifies application',
        'Scholarship disbursed to bank account',
      ],
      officialWebsiteUrl: 'https://scholarships.gov.in/',
      deadline: DateTime(2026, 10, 31),
      state: null,
      ministry: 'Ministry of Education',
      benefitAmount: 50000,
      totalBeneficiaries: 2000000,
      createdAt: DateTime(2024, 1, 15),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'student-credit-card',
      name: 'Student Credit Card Scheme',
      description:
          'Provides education loans up to ₹5 lakh to students for pursuing higher education with minimal documentation and no collateral requirement.',
      category: 'Education',
      eligibility:
          'Indian citizen aged 18-35, enrolled in government recognized institution, valid Aadhar/PAN, credit score above 650.',
      requiredDocuments: [
        'Aadhar Card',
        'PAN Card',
        'Bank Statement (Last 6 months)',
        'College Admission Letter',
        'Income Certificate',
        'Passport Size Photos (2)',
      ],
      applicationSteps: [
        'Register on the official portal',
        'Verify personal and financial details',
        'Upload all required documents',
        'Bank verifies your application',
        'Get approval and funds transferred',
      ],
      officialWebsiteUrl: 'https://www.7nishchay-yuvaupmission.bihar.gov.in/',
      deadline: DateTime(2026, 6, 30),
      state: 'Bihar',
      ministry: 'State Government - Bihar',
      benefitAmount: 500000,
      totalBeneficiaries: 100000,
      createdAt: DateTime(2024, 2, 1),
      isActive: true,
    ),

    // ━━━ AGRICULTURE ━━━
    GovernmentScheme(
      id: 'pm-kisan',
      name: 'PM-KISAN Samman Nidhi',
      description:
          'Direct income support of ₹6,000 per year to all landholding farmer families, paid in 3 equal installments of ₹2,000 each.',
      category: 'Agriculture',
      eligibility:
          'All landholding farmer families with cultivable land. Excludes institutional landholders, income tax payers, and government employees.',
      requiredDocuments: [
        'Aadhar Card',
        'Land Ownership Documents',
        'Bank Account (Aadhar linked)',
        'Mobile Number',
        'Khasra/Khatauni Number',
      ],
      applicationSteps: [
        'Visit pmkisan.gov.in or nearest CSC center',
        'Click on New Farmer Registration',
        'Enter Aadhar number and state',
        'Fill in land details and bank account',
        'Submit and note registration number',
        'Track payment status online',
      ],
      officialWebsiteUrl: 'https://pmkisan.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Agriculture',
      benefitAmount: 6000,
      totalBeneficiaries: 110000000,
      createdAt: DateTime(2024, 1, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'pm-fasal-bima',
      name: 'PM Fasal Bima Yojana',
      description:
          'Comprehensive crop insurance scheme providing financial support to farmers suffering crop loss due to natural calamities, pests, and diseases at very low premiums.',
      category: 'Agriculture',
      eligibility:
          'All farmers including sharecroppers and tenant farmers growing notified crops. Both loanee and non-loanee farmers eligible.',
      requiredDocuments: [
        'Aadhar Card',
        'Bank Account Details',
        'Land Records / Tenancy Agreement',
        'Sowing Certificate from Patwari',
        'Crop Details Declaration',
      ],
      applicationSteps: [
        'Visit pmfby.gov.in or nearest bank/CSC',
        'Register with Aadhar and land details',
        'Select crop and coverage amount',
        'Pay premium (2% Kharif, 1.5% Rabi)',
        'Get policy document',
        'Report crop loss within 72 hours if damage occurs',
      ],
      officialWebsiteUrl: 'https://pmfby.gov.in/',
      deadline: DateTime(2026, 7, 15),
      state: null,
      ministry: 'Ministry of Agriculture',
      benefitAmount: 200000,
      totalBeneficiaries: 50000000,
      createdAt: DateTime(2024, 3, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'kisan-credit-card',
      name: 'Kisan Credit Card (KCC)',
      description:
          'Provides affordable credit to farmers for agricultural needs, with interest subvention of 2% and prompt repayment incentive of 3%, making effective interest rate just 4%.',
      category: 'Agriculture',
      eligibility:
          'All farmers — individuals, joint borrowers, SHGs, tenant farmers, sharecroppers, and oral lessees.',
      requiredDocuments: [
        'Aadhar Card',
        'Land Documents',
        'Passport Size Photo',
        'Bank Account',
        'Crop Pattern Details',
      ],
      applicationSteps: [
        'Visit nearest bank branch',
        'Fill KCC application form',
        'Submit land and identity documents',
        'Bank processes and verifies',
        'KCC card issued with credit limit',
      ],
      officialWebsiteUrl: 'https://www.pmkisan.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Agriculture',
      benefitAmount: 300000,
      totalBeneficiaries: 70000000,
      createdAt: DateTime(2024, 2, 15),
      isActive: true,
    ),

    // ━━━ HEALTH ━━━
    GovernmentScheme(
      id: 'ayushman-bharat',
      name: 'Ayushman Bharat (PM-JAY)',
      description:
          'World\'s largest health insurance scheme providing free coverage of ₹5 lakh per family per year for secondary and tertiary hospitalization across 25,000+ empanelled hospitals.',
      category: 'Health',
      eligibility:
          'Families identified in SECC 2011 database. Covers deprived rural families and identified occupational categories in urban areas. No age or family size limit.',
      requiredDocuments: [
        'Aadhar Card / Ration Card',
        'SECC Database Entry Verification',
        'Family ID Proof',
        'Mobile Number',
      ],
      applicationSteps: [
        'Check eligibility at mera.pmjay.gov.in',
        'Visit nearest Ayushman Mitra at empanelled hospital',
        'Verify identity with Aadhar',
        'Get Ayushman Card generated',
        'Use card for cashless treatment at any empanelled hospital',
      ],
      officialWebsiteUrl: 'https://pmjay.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Health & Family Welfare',
      benefitAmount: 500000,
      totalBeneficiaries: 120000000,
      createdAt: DateTime(2024, 1, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'janani-suraksha',
      name: 'Janani Suraksha Yojana',
      description:
          'Cash assistance to pregnant women for delivery in government health facilities to reduce maternal and infant mortality.',
      category: 'Health',
      eligibility:
          'All pregnant women in BPL category, SC/ST women. Age 19+ for up to 2 live births. Must deliver in government or accredited private hospital.',
      requiredDocuments: [
        'Aadhar Card',
        'BPL Card / Income Certificate',
        'MCH Card (Mother and Child Health)',
        'Bank Account Details',
        'Delivery Certificate from Hospital',
      ],
      applicationSteps: [
        'Register at nearest government health center during pregnancy',
        'Get MCH card and attend at least 3 antenatal check-ups',
        'Deliver at government / accredited hospital',
        'Submit documents at hospital',
        'Cash benefit transferred to bank account',
      ],
      officialWebsiteUrl: 'https://nhm.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Health & Family Welfare',
      benefitAmount: 1400,
      totalBeneficiaries: 10000000,
      createdAt: DateTime(2024, 4, 1),
      isActive: true,
    ),

    // ━━━ EMPLOYMENT / SKILLS ━━━
    GovernmentScheme(
      id: 'pm-mudra',
      name: 'PM MUDRA Yojana',
      description:
          'Collateral-free loans up to ₹10 lakh for micro/small enterprises under 3 categories: Shishu (up to ₹50K), Kishore (₹50K-5L), Tarun (₹5L-10L).',
      category: 'Employment',
      eligibility:
          'Any Indian citizen with a business plan for non-farm income generating activity. Existing small business owners and aspiring entrepreneurs.',
      requiredDocuments: [
        'Aadhar Card',
        'PAN Card',
        'Business Plan / Project Report',
        'Identity and Address Proof',
        'Caste Certificate (if applicable)',
        'Passport Size Photos',
      ],
      applicationSteps: [
        'Visit any bank, NBFC, or MFI branch',
        'Fill MUDRA loan application form',
        'Submit business plan and documents',
        'Bank evaluates the proposal',
        'Loan sanctioned and disbursed',
        'Track on mudra.org.in',
      ],
      officialWebsiteUrl: 'https://www.mudra.org.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Finance',
      benefitAmount: 1000000,
      totalBeneficiaries: 40000000,
      createdAt: DateTime(2024, 1, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'skill-india',
      name: 'Skill India Mission (PMKVY)',
      description:
          'Free skill training and certification in 300+ job roles with placement assistance and ₹8,000 reward on certification.',
      category: 'Employment',
      eligibility:
          'Indian citizen aged 15-45, Class 10 pass (varies by trade). Priority to school dropouts, unemployed youth.',
      requiredDocuments: [
        'Aadhar Card',
        'Educational Certificates',
        'Bank Account Details',
        'Passport Size Photos',
        'Mobile Number',
      ],
      applicationSteps: [
        'Visit skillindia.gov.in',
        'Search for training centers near you',
        'Choose a skill course',
        'Register at the training center',
        'Complete training (150-300 hours)',
        'Pass assessment and get certified',
        'Receive monetary reward',
      ],
      officialWebsiteUrl: 'https://www.skillindia.gov.in/',
      deadline: DateTime(2026, 12, 31),
      state: null,
      ministry: 'Ministry of Skill Development',
      benefitAmount: 8000,
      totalBeneficiaries: 10000000,
      createdAt: DateTime(2024, 2, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'startup-india',
      name: 'Startup India',
      description:
          'Comprehensive support for startups including tax exemptions for 3 years, easier compliance, IPR support, and access to Fund of Funds worth ₹10,000 crore.',
      category: 'Startup',
      eligibility:
          'Entity incorporated as Private Ltd, Partnership, or LLP. Turnover under ₹100 crore. Working towards innovation/improvement of products/services.',
      requiredDocuments: [
        'Certificate of Incorporation',
        'PAN Card of Entity',
        'Business Plan',
        'Recommendation Letter (from incubator/industry body)',
        'IPR Details (if any)',
        'Directors/Partners Details',
      ],
      applicationSteps: [
        'Register on startupindia.gov.in',
        'Get DPIIT Recognition Number',
        'Apply for tax exemption (80-IAC)',
        'Access funding through Fund of Funds',
        'Utilize mentorship and networking resources',
      ],
      officialWebsiteUrl: 'https://www.startupindia.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Commerce & Industry',
      benefitAmount: 10000000,
      totalBeneficiaries: 100000,
      createdAt: DateTime(2024, 1, 15),
      isActive: true,
    ),

    // ━━━ HOUSING ━━━
    GovernmentScheme(
      id: 'pm-awas-urban',
      name: 'PM Awas Yojana (Urban)',
      description:
          'Affordable housing for urban poor with interest subsidy of 6.5% on home loans up to ₹6 lakh for EWS/LIG categories.',
      category: 'Housing',
      eligibility:
          'EWS: Income up to ₹3 lakh/year. LIG: ₹3-6 lakh/year. Beneficiary family should not own a pucca house anywhere in India.',
      requiredDocuments: [
        'Aadhar Card',
        'Income Certificate',
        'Proof of No House Ownership',
        'Bank Account Details',
        'Caste Certificate (if applicable)',
        'Address Proof',
      ],
      applicationSteps: [
        'Visit pmaymis.gov.in',
        'Check eligibility under applicable component',
        'Apply through Urban Local Body or online',
        'Submit documents for verification',
        'Get approval and subsidy credited to loan account',
      ],
      officialWebsiteUrl: 'https://pmaymis.gov.in/',
      deadline: DateTime(2026, 12, 31),
      state: null,
      ministry: 'Ministry of Housing & Urban Affairs',
      benefitAmount: 250000,
      totalBeneficiaries: 12000000,
      createdAt: DateTime(2024, 1, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'pm-awas-rural',
      name: 'PM Awas Yojana (Gramin)',
      description:
          'Financial assistance of ₹1.20 lakh (plains) and ₹1.30 lakh (hilly areas) for construction of pucca houses for rural homeless families.',
      category: 'Housing',
      eligibility:
          'Houseless families or those living in kutcha/dilapidated houses as per SECC 2011 data. Priority to SC/ST, minorities, and disabled.',
      requiredDocuments: [
        'Aadhar Card',
        'SECC Data Verification',
        'Bank Account (Aadhar linked)',
        'Land Ownership / Allotment Documents',
        'Passport Size Photo',
      ],
      applicationSteps: [
        'Identified through SECC 2011 data by Gram Sabha',
        'Verification by Block/District authorities',
        'Sanction order issued',
        'First installment released',
        'Construction monitored via geo-tagged photos',
        'Subsequent installments on milestone completion',
      ],
      officialWebsiteUrl: 'https://pmayg.nic.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Rural Development',
      benefitAmount: 120000,
      totalBeneficiaries: 29500000,
      createdAt: DateTime(2024, 3, 1),
      isActive: true,
    ),

    // ━━━ WOMEN & CHILD ━━━
    GovernmentScheme(
      id: 'sukanya-samriddhi',
      name: 'Sukanya Samriddhi Yojana',
      description:
          'Government-backed savings scheme for the girl child offering 8.2% interest rate with tax benefits under Section 80C. Deposit minimum ₹250/year.',
      category: 'Women & Child',
      eligibility:
          'Parents/guardians of a girl child below 10 years of age. Maximum 2 accounts for 2 girl children per family.',
      requiredDocuments: [
        'Birth Certificate of Girl Child',
        'Aadhar Card (Parent/Guardian)',
        'Address Proof',
        'PAN Card',
        'Passport Size Photos',
      ],
      applicationSteps: [
        'Visit nearest Post Office or authorized bank',
        'Fill Sukanya Samriddhi account opening form',
        'Submit girl child birth certificate',
        'Deposit minimum ₹250 to open account',
        'Get passbook for tracking deposits and interest',
        'Continue deposits until girl turns 15',
      ],
      officialWebsiteUrl: 'https://www.nsiindia.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Finance',
      benefitAmount: 0,
      totalBeneficiaries: 30000000,
      createdAt: DateTime(2024, 1, 1),
      isActive: true,
    ),

    // ━━━ PENSION & SOCIAL SECURITY ━━━
    GovernmentScheme(
      id: 'atal-pension',
      name: 'Atal Pension Yojana',
      description:
          'Guaranteed pension of ₹1,000-5,000/month after age 60 for unorganized sector workers. Government co-contributes 50% of premium for 5 years.',
      category: 'Pension',
      eligibility:
          'Indian citizen aged 18-40. Must have savings bank account and Aadhar linked. Not an income tax payer. Not covered under any statutory social security scheme.',
      requiredDocuments: [
        'Aadhar Card',
        'Bank Account (Savings)',
        'Mobile Number',
        'Nominee Details',
      ],
      applicationSteps: [
        'Visit your bank branch',
        'Fill APY registration form',
        'Choose pension amount (₹1,000-5,000/month)',
        'Set up auto-debit from bank account',
        'Get confirmation with PRAN number',
        'Track on enps.nsdl.com',
      ],
      officialWebsiteUrl: 'https://www.npscra.nsdl.co.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Finance',
      benefitAmount: 5000,
      totalBeneficiaries: 50000000,
      createdAt: DateTime(2024, 2, 1),
      isActive: true,
    ),

    // ━━━ ENERGY ━━━
    GovernmentScheme(
      id: 'pm-ujjwala',
      name: 'PM Ujjwala Yojana 2.0',
      description:
          'Free LPG connections to women from BPL households with a refill subsidy. First refill and stove provided free of cost.',
      category: 'Energy',
      eligibility:
          'Adult woman from BPL household. No existing LPG connection in the household. Must have Jan Dhan or savings bank account.',
      requiredDocuments: [
        'Aadhar Card',
        'BPL Ration Card / SECC List',
        'Bank Account Details',
        'Passport Size Photo',
        'Address Proof',
      ],
      applicationSteps: [
        'Visit nearest LPG distributor',
        'Fill Ujjwala application form',
        'Submit Aadhar and BPL proof',
        'Verification by distributor',
        'Free connection, stove, and first refill provided',
        'Subsequent refills at subsidized rates',
      ],
      officialWebsiteUrl: 'https://pmujjwala.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Petroleum & Natural Gas',
      benefitAmount: 1600,
      totalBeneficiaries: 95000000,
      createdAt: DateTime(2024, 4, 1),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'pm-surya-ghar',
      name: 'PM Surya Ghar Muft Bijli Yojana',
      description:
          'Rooftop solar installation scheme providing up to 300 units of free electricity per month with subsidy up to ₹78,000 for residential consumers.',
      category: 'Energy',
      eligibility:
          'Any residential electricity consumer with suitable rooftop. Priority for low-consumption households. Grid-connected residential premises.',
      requiredDocuments: [
        'Electricity Bill',
        'Aadhar Card',
        'Bank Account Details',
        'Property Ownership Proof',
        'Passport Size Photo',
      ],
      applicationSteps: [
        'Register on pmsuryaghar.gov.in',
        'Apply through your DISCOM portal',
        'Get feasibility approval',
        'Select empanelled vendor for installation',
        'Installation and net meter setup',
        'Inspection and commissioning',
        'Subsidy credited to bank account',
      ],
      officialWebsiteUrl: 'https://pmsuryaghar.gov.in/',
      deadline: DateTime(2026, 12, 31),
      state: null,
      ministry: 'Ministry of New & Renewable Energy',
      benefitAmount: 78000,
      totalBeneficiaries: 10000000,
      createdAt: DateTime(2024, 2, 13),
      isActive: true,
    ),

    // ━━━ FINANCIAL INCLUSION ━━━
    GovernmentScheme(
      id: 'jan-dhan',
      name: 'PM Jan Dhan Yojana',
      description:
          'Zero-balance bank accounts with free RuPay debit card, ₹1 lakh accident insurance, ₹30,000 life insurance, and overdraft facility up to ₹10,000.',
      category: 'Financial',
      eligibility:
          'Any Indian citizen aged 10+ without a bank account. Minors (10-18) can open with guardian.',
      requiredDocuments: [
        'Aadhar Card / Voter ID / Driving License',
        'Passport Size Photo',
        'Address Proof (if Aadhar not available)',
      ],
      applicationSteps: [
        'Visit any bank branch or Banking Correspondent',
        'Fill account opening form',
        'Submit identity and address proof',
        'Account opened instantly (zero balance)',
        'Receive RuPay debit card',
        'Link Aadhar for direct benefit transfer',
      ],
      officialWebsiteUrl: 'https://pmjdy.gov.in/',
      deadline: null,
      state: null,
      ministry: 'Ministry of Finance',
      benefitAmount: 0,
      totalBeneficiaries: 500000000,
      createdAt: DateTime(2024, 1, 1),
      isActive: true,
    ),

    // ━━━ STATE-SPECIFIC ━━━
    GovernmentScheme(
      id: 'ladli-behna-mp',
      name: 'Ladli Behna Yojana',
      description:
          'Monthly financial assistance of ₹1,250 to women aged 21-60 in Madhya Pradesh for economic empowerment and financial independence.',
      category: 'Women & Child',
      eligibility:
          'Women aged 21-60, resident of Madhya Pradesh, family annual income below ₹2.5 lakh, not a government employee or income tax payer.',
      requiredDocuments: [
        'Aadhar Card',
        'Samagra ID',
        'Bank Account (linked to Aadhar)',
        'Passport Size Photo',
        'Mobile Number',
      ],
      applicationSteps: [
        'Visit nearest camp or Gram Panchayat office',
        'Fill application form with Samagra ID',
        'Get photo and biometric captured',
        'Submit documents for verification',
        'Receive confirmation SMS',
        'Monthly ₹1,250 credited to bank account',
      ],
      officialWebsiteUrl: 'https://ladlibehna.mp.gov.in/',
      deadline: null,
      state: 'Madhya Pradesh',
      ministry: 'State Government - Madhya Pradesh',
      benefitAmount: 15000,
      totalBeneficiaries: 12500000,
      createdAt: DateTime(2024, 3, 15),
      isActive: true,
    ),
    GovernmentScheme(
      id: 'pm-vishwakarma',
      name: 'PM Vishwakarma Yojana',
      description:
          'Support for traditional artisans and craftspeople with free skill training, toolkit, credit up to ₹3 lakh at 5% interest, and digital marketing support.',
      category: 'Employment',
      eligibility:
          'Traditional artisans/craftspeople in 18 identified trades (carpenter, blacksmith, goldsmith, potter, tailor, etc.). Must be 18+ and registered with local bodies.',
      requiredDocuments: [
        'Aadhar Card',
        'Bank Account Details',
        'Mobile Number',
        'Skill Verification Certificate',
        'Caste Certificate (if applicable)',
        'Passport Size Photo',
      ],
      applicationSteps: [
        'Register on pmvishwakarma.gov.in',
        'Get verified by Gram Panchayat/ULB',
        'Receive PM Vishwakarma Certificate and ID',
        'Enroll in free skill training (5-15 days)',
        'Receive toolkit grant (up to ₹15,000)',
        'Apply for collateral-free credit support',
      ],
      officialWebsiteUrl: 'https://pmvishwakarma.gov.in/',
      deadline: DateTime(2026, 9, 30),
      state: null,
      ministry: 'Ministry of MSME',
      benefitAmount: 300000,
      totalBeneficiaries: 3000000,
      createdAt: DateTime(2024, 2, 17),
      isActive: true,
    ),
  ];

  /// Get unique categories
  static List<String> getCategories() {
    return _schemes.map((s) => s.category).toSet().toList()..sort();
  }

  /// Get unique states (non-null only)
  static List<String> getStates() {
    return _schemes
        .where((s) => s.state != null)
        .map((s) => s.state!)
        .toSet()
        .toList()
      ..sort();
  }

  /// Category icon mapping
  static Map<String, String> categoryIcons = {
    'Education': '🎓',
    'Agriculture': '🌾',
    'Health': '🏥',
    'Employment': '💼',
    'Startup': '🚀',
    'Housing': '🏠',
    'Women & Child': '👩‍👧',
    'Pension': '👴',
    'Energy': '⚡',
    'Financial': '🏦',
  };
}
