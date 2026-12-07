import 'package:flutter/material.dart';

class NavItem {
  const NavItem(this.label, this.id);

  final String label;
  final String id;
}

class ServiceItem {
  const ServiceItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.points,
    required this.stack,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<String> points;
  final List<String> stack;
}

enum ProjectKind { web, mobile }

/// Which set of demo screens a project opens.
enum DemoStyle {
  studioSite('Studio Website'),
  dashboard('Operations Dashboard'),
  storefront('E-commerce Storefront'),
  clinic('Clinic Booking App'),
  queue('Queue & Commerce App'),
  fitness('Fitness Tracker App');

  const DemoStyle(this.title);
  final String title;
}

enum ProjectStatus {
  /// A real, existing studio project.
  studio('STUDIO PROJECT'),

  /// A studio-built sample used to show our approach; not a client project.
  sample('SAMPLE BUILD');

  const ProjectStatus(this.label);
  final String label;
}

class Project {
  const Project({
    required this.title,
    required this.summary,
    required this.details,
    required this.kind,
    required this.demo,
    required this.status,
    required this.tags,
    this.liveUrl,
  });

  final String title;
  final String summary;
  final List<String> details;
  final ProjectKind kind;
  final DemoStyle demo;
  final ProjectStatus status;
  final List<String> tags;

  /// Public URL when the project is live. `null` opens the in-site preview.
  final String? liveUrl;
}

class TechGroup {
  const TechGroup(this.label, this.icon, this.items);

  final String label;
  final IconData icon;
  final List<String> items;
}

class Pillar {
  const Pillar(this.icon, this.title, this.body);

  final IconData icon;
  final String title;
  final String body;
}

abstract final class StudioContent {
  static const brand = 'ZYRO APP STUDIO';
  static const tagline = 'Building Digital Experiences.';
  static const headline =
      'We Build Digital Experiences That Move Businesses Forward.';
  static const description =
      'ZYRO APP STUDIO is a digital development studio designing and '
      'engineering fast websites, mobile apps and custom software — '
      'from first idea to a production release you can scale.';

  static const location = 'Tamil Nadu, India';

  /// Where enquiries are delivered. Override at build time if needed:
  /// `flutter build web --dart-define=CONTACT_EMAIL=hello@yourdomain.com`
  static const contactEmail = String.fromEnvironment(
    'CONTACT_EMAIL',
    defaultValue: 'zyroappstudio@gmail.com',
  );

  static const nav = <NavItem>[
    NavItem('Home', 'home'),
    NavItem('Systems', 'systems'),
    NavItem('Services', 'services'),
    NavItem('Work', 'work'),
    NavItem('About', 'about'),
    NavItem('Technologies', 'technologies'),
    NavItem('Contact', 'contact'),
  ];

  static const services = <ServiceItem>[
    ServiceItem(
      icon: Icons.language_rounded,
      title: 'Website Development',
      description:
          'Fast, responsive business websites and web platforms built to '
          'load quickly and rank well.',
      points: ['Responsive on every device', 'SEO-ready structure'],
      stack: ['Flutter Web', 'Next.js', 'TypeScript'],
    ),
    ServiceItem(
      icon: Icons.smartphone_rounded,
      title: 'Mobile App Development',
      description:
          'Cross-platform iOS and Android apps from a single codebase, '
          'designed for smooth, native-feeling performance.',
      points: ['iOS & Android', 'Store-ready release'],
      stack: ['Flutter', 'Dart', 'Firebase'],
    ),
    ServiceItem(
      icon: Icons.shopping_bag_outlined,
      title: 'E-commerce Development',
      description:
          'Online stores with secure checkout, catalogue and order '
          'management, ready to grow with your business.',
      points: ['Payment integration', 'Admin & order tools'],
      stack: ['Razorpay', 'Node.js', 'PostgreSQL'],
    ),
    ServiceItem(
      icon: Icons.draw_outlined,
      title: 'UI/UX Design',
      description:
          'Clear interfaces and interactive prototypes, validated before a '
          'single line of production code is written.',
      points: ['Design systems', 'Interactive prototypes'],
      stack: ['Material 3', 'Rive', 'Prototyping'],
    ),
    ServiceItem(
      icon: Icons.terminal_rounded,
      title: 'Custom Software Development',
      description:
          'Dashboards, portals and internal tools tailored to how your '
          'team actually works.',
      points: ['Role-based access', 'Built to scale'],
      stack: ['Node.js', 'Express', 'Prisma'],
    ),
    ServiceItem(
      icon: Icons.hub_outlined,
      title: 'API Integration',
      description:
          'Secure REST APIs and third-party integrations for payments, '
          'maps, messaging and your existing systems.',
      points: ['Secure auth (JWT)', 'Third-party services'],
      stack: ['REST', 'Node.js', 'AWS'],
    ),
  ];

  static const projects = <Project>[
    Project(
      title: 'ZYRO APP STUDIO Website',
      summary:
          'The studio website you are on — a responsive Flutter Web build '
          'with scroll-driven motion, accessible navigation and a validated '
          'enquiry form.',
      details: [
        'Single Flutter codebase for desktop, tablet and mobile.',
        'Scroll-scrubbed animation with reduced-motion support.',
        'SEO metadata, structured data and production web build.',
      ],
      kind: ProjectKind.web,
      demo: DemoStyle.studioSite,
      status: ProjectStatus.studio,
      tags: ['Flutter Web', 'Dart', 'Material 3'],
    ),
    Project(
      title: 'Operations Dashboard',
      summary:
          'A sample admin platform with role-based access, analytics '
          'surfaces and milestone tracking, showing how we structure data-'
          'heavy web products.',
      details: [
        'Responsive dashboard layout with sidebar navigation.',
        'Metric cards and charts designed for quick scanning.',
        'Typical stack: Node.js API with PostgreSQL.',
      ],
      kind: ProjectKind.web,
      demo: DemoStyle.dashboard,
      status: ProjectStatus.sample,
      tags: ['Web', 'Node.js', 'PostgreSQL'],
    ),
    Project(
      title: 'Queue & Commerce App',
      summary:
          'A sample Flutter mobile app concept with realtime queues, '
          'payments and push notifications, showing our mobile UI approach.',
      details: [
        'Single codebase for iOS and Android.',
        'Clean navigation with clear primary actions.',
        'Typical stack: Firebase with Razorpay payments.',
      ],
      kind: ProjectKind.mobile,
      demo: DemoStyle.queue,
      status: ProjectStatus.sample,
      tags: ['Flutter', 'Firebase', 'Razorpay'],
    ),
    Project(
      title: 'Clinic Booking App',
      summary:
          'A sample telehealth concept: find a doctor, book a slot and join '
          'a video consultation from one clean mobile flow.',
      details: [
        'Doctor discovery with categories and pricing.',
        'Date and time slot booking with a single primary action.',
        'In-app video consultation with call controls.',
      ],
      kind: ProjectKind.mobile,
      demo: DemoStyle.clinic,
      status: ProjectStatus.sample,
      tags: ['Flutter', 'Video calls', 'Firebase'],
    ),
    Project(
      title: 'Fitness Tracker App',
      summary:
          'A sample health app concept with daily activity rings, guided '
          'workouts and weekly progress charts.',
      details: [
        'Activity summary with steps, calories and sleep.',
        'Workout plans with exercise tracking.',
        'Weekly progress charts and goal tracking.',
      ],
      kind: ProjectKind.mobile,
      demo: DemoStyle.fitness,
      status: ProjectStatus.sample,
      tags: ['Flutter', 'Charts', 'Health data'],
    ),
    Project(
      title: 'Online Store',
      summary:
          'A sample e-commerce storefront with a product catalogue, cart '
          'and secure checkout, showing how we build online shops.',
      details: [
        'Responsive catalogue with search and categories.',
        'Cart, discounts and order summary.',
        'Typical stack: Razorpay payments with a Node.js backend.',
      ],
      kind: ProjectKind.web,
      demo: DemoStyle.storefront,
      status: ProjectStatus.sample,
      tags: ['E-commerce', 'Razorpay', 'Node.js'],
    ),
  ];

  static const aboutPillars = <Pillar>[
    Pillar(
      Icons.verified_outlined,
      'Quality',
      'Clean code, careful testing and attention to every detail, so what '
          'we hand over is dependable.',
    ),
    Pillar(
      Icons.bolt_rounded,
      'Innovation',
      'Modern tools and thoughtful design that give your product an '
          'edge instead of a template look.',
    ),
    Pillar(
      Icons.trending_up_rounded,
      'Scalability',
      'Architecture planned for growth, so your product keeps up as your '
          'users and ideas multiply.',
    ),
  ];

  static const techGroups = <TechGroup>[
    TechGroup('Mobile', Icons.smartphone_rounded, [
      'Flutter',
      'Dart',
      'Firebase',
      'Rive',
    ]),
    TechGroup('Web', Icons.language_rounded, [
      'Flutter Web',
      'Next.js',
      'TypeScript',
    ]),
    TechGroup('Backend', Icons.dns_outlined, [
      'Node.js',
      'Express',
      'Prisma',
      'PostgreSQL',
    ]),
    TechGroup('Cloud & Delivery', Icons.cloud_outlined, [
      'AWS',
      'RDS',
      'GitHub Actions',
      'Razorpay',
    ]),
  ];

  static const processSteps = <String>[
    'Tell us about your idea',
    'We reply with a plan and estimate',
    'Design, build and review together',
  ];
}
