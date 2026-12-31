import '../models/policy_topic.dart';

/// Sample workplace policy reference topics for PolicyVA.
const List<PolicyTopic> samplePolicies = [
  PolicyTopic(
    id: 'code-of-conduct',
    title: 'Code of Conduct',
    category: 'Ethics & Governance',
    summary:
        'Sets the standards for professional behavior, integrity, conflict of interest, and ethical decision-making across the organization.',
    plainExplanation:
        'Every employee is expected to act honestly, treat colleagues and clients with respect, and avoid situations where personal interests clash with company duties. When in doubt, disclose potential conflicts early and seek guidance from HR or Legal.',
    examples: [
      'Declining a high-value gift from a vendor and reporting it to Compliance.',
      'Disclosing a family relationship with a job applicant before participating in interviews.',
      'Using company time and resources strictly for authorized business purposes.',
    ],
    keyPoints: [
      'Act with integrity, fairness, and transparency in all business dealings.',
      'Disclose any actual or perceived conflict of interest immediately.',
      'Protect company reputation and confidential business information.',
      'Report suspected ethical violations without fear of retaliation.',
    ],
    policyReferences: [
      'Employee Handbook §1.1 – Business Ethics & Integrity',
      'Conflict of Interest Policy (CORP-ETH-002)',
      'Whistleblower & Non-Retaliation Policy (CORP-ETH-005)',
    ],
  ),
  PolicyTopic(
    id: 'data-privacy',
    title: 'Data Privacy',
    category: 'Privacy & Compliance',
    summary:
        'Governs how personal, employee, and customer data is collected, stored, processed, shared, and deleted.',
    plainExplanation:
        'We only collect personal data that is strictly necessary for a legitimate business or legal purpose. Employees must keep sensitive records encrypted, never share customer data over unapproved channels, and report any suspected data breach immediately.',
    examples: [
      'Sending customer spreadsheets only via encrypted company-approved drives, never personal email.',
      'Locking your workstation whenever stepping away from your desk.',
      'Deleting temporary exported CSVs containing employee IDs once a report is complete.',
    ],
    keyPoints: [
      'Follow data minimization: collect and retain only what is needed.',
      'Never share personal or client data with unauthorized third parties.',
      'Report lost devices or suspected data breaches to InfoSec within 1 hour.',
      'Respect data subject rights (access, correction, and deletion requests).',
    ],
    policyReferences: [
      'Global Data Protection Policy (PRIV-001)',
      'Data Retention & Disposal Schedule (PRIV-004)',
      'Incident & Breach Response SOP (SEC-INC-002)',
    ],
  ),
  PolicyTopic(
    id: 'anti-harassment-posh',
    title: 'Anti-Harassment / POSH',
    category: 'Workplace Respect',
    summary:
        'Zero-tolerance policy against workplace harassment, discrimination, and sexual harassment (POSH), ensuring a safe and inclusive environment.',
    plainExplanation:
        'Everyone has the right to work in an environment free from verbal, physical, visual, or digital harassment. Unwelcome conduct—whether in person, on chat, or during off-site events—is strictly prohibited, and all complaints are investigated confidentially by the Internal Committee.',
    examples: [
      'Speaking up or reporting repeated unwelcome comments or jokes in team chat.',
      'Ensuring performance reviews and promotions are based solely on merit, not gender or background.',
      'Treating off-site conferences and work travel with the same professional standards as the office.',
    ],
    keyPoints: [
      'Zero tolerance for harassment, bullying, or discrimination of any kind.',
      'Applies to all employees, contractors, vendors, and workplace-related events.',
      'Complaints can be filed confidentially with HR or the Internal Committee (IC).',
      'Strict protection against retaliation for anyone raising a concern in good faith.',
    ],
    policyReferences: [
      'Prevention of Sexual Harassment (POSH) Policy (HR-POSH-001)',
      'Equal Employment Opportunity & Anti-Discrimination Policy (HR-EEO-003)',
      'Internal Committee (IC) Grievance Procedure (HR-IC-002)',
    ],
  ),
  PolicyTopic(
    id: 'health-and-safety',
    title: 'Health and Safety',
    category: 'Operations & Well-being',
    summary:
        'Outlines workplace safety standards, emergency procedures, ergonomic guidelines, and hazard reporting.',
    plainExplanation:
        'Your physical safety and well-being come first. Follow posted safety signs, keep emergency exits clear, report unsafe conditions right away, and participate in scheduled fire or evacuation drills.',
    examples: [
      'Reporting a loose electrical cable or wet floor to Facilities immediately.',
      'Adjusting your chair and monitor height according to ergonomic guidelines.',
      'Following the assembly-point checklist during a building evacuation drill.',
    ],
    keyPoints: [
      'Keep walkways, fire exits, and safety equipment unobstructed at all times.',
      'Report workplace injuries, near-misses, or hazards within 24 hours.',
      'Follow visitor sign-in and badge-access rules for physical security.',
    ],
    policyReferences: [
      'Occupational Health & Safety Manual (OPS-EHS-001)',
      'Emergency Evacuation & Fire Safety Plan (OPS-EHS-003)',
      'Ergonomics & Remote Workspace Guidelines (HR-WEL-002)',
    ],
  ),
  PolicyTopic(
    id: 'it-acceptable-use',
    title: 'IT / Acceptable Use',
    category: 'Information Security',
    summary:
        'Defines responsible use of company devices, networks, software, passwords, and AI/cloud tools.',
    plainExplanation:
        'Company laptops, email, and networks are provided for work. Use strong unique passwords with MFA, install only approved software, and never paste confidential company or client data into unapproved external tools.',
    examples: [
      'Enabling multi-factor authentication (MFA) on all work accounts.',
      'Submitting an IT ticket before installing third-party browser extensions or software.',
      'Reporting a suspicious phishing email using the "Report Phish" button instead of clicking links.',
    ],
    keyPoints: [
      'Protect credentials; never share passwords or MFA tokens.',
      'Use only IT-approved cloud storage, messaging, and AI tools for work data.',
      'Keep operating systems and security patches up to date.',
      'Company systems may be monitored for security and compliance.',
    ],
    policyReferences: [
      'Acceptable Use Policy (IT-AUP-001)',
      'Password & Authentication Standard (SEC-AUTH-002)',
      'Approved Software & AI Usage Guidelines (IT-GOV-005)',
    ],
  ),
  PolicyTopic(
    id: 'attendance-and-leave',
    title: 'Attendance and Leave',
    category: 'HR & Time Off',
    summary:
        'Explains working hours, flexible/remote arrangements, sick leave, annual leave, and public holidays.',
    plainExplanation:
        'Plan your time off in advance through the HR portal so your team can cover your work. If you are sick or have an unexpected emergency, notify your manager as early as possible and log your leave when you return.',
    examples: [
      'Submitting an annual leave request at least 2 weeks before a planned vacation.',
      'Messaging your manager before your shift starts if you need an unplanned sick day.',
      'Logging hybrid or remote workdays in the attendance system as required by your team.',
    ],
    keyPoints: [
      'Submit planned leave requests in advance for manager approval.',
      'Notify your manager promptly for unplanned absences or late arrivals.',
      'Unused annual leave carryover follows annual HR calendar limits.',
      'Special leave categories (parental, bereavement, medical) are supported.',
    ],
    policyReferences: [
      'Attendance & Working Hours Policy (HR-ATT-001)',
      'Paid Time Off & Leave Policy (HR-LVE-002)',
      'Hybrid & Remote Work Policy (HR-REM-004)',
    ],
  ),
];
