import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app.dart';
import '../../core/theme/pixora_theme.dart';
import '../../core/widgets/brand_mark.dart';
import '../../core/widgets/network_photo.dart';
import '../editor/project_editor_view.dart';
import '../auth/auth_service.dart';
import '../home/home_view.dart';
import '../projects/pixora_project.dart';
import '../projects/project_controller.dart';
import 'app_controller.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const _items = [
    _NavItem('Home', Icons.home_rounded, Icons.home_outlined),
    _NavItem(
      'Create',
      Icons.add_circle_rounded,
      Icons.add_circle_outline_rounded,
    ),
    _NavItem('Projects', Icons.folder_rounded, Icons.folder_outlined),
    _NavItem('Templates', Icons.dashboard_rounded, Icons.dashboard_outlined),
    _NavItem('Profile', Icons.person_rounded, Icons.person_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final wide = constraints.maxWidth >= 900;
      return Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              if (wide) _Sidebar(items: _items),
              Expanded(
                child: Obx(
                  () => IndexedStack(
                    index: Get.find<AppController>().selectedTab.value,
                    children: const [
                      HomeView(),
                      _CreateView(),
                      _ProjectsView(),
                      _TemplatesView(),
                      _ProfileView(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: wide ? null : _BottomBar(items: _items),
      );
    },
  );
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.items});
  final List<_NavItem> items;

  @override
  Widget build(BuildContext context) => Obx(() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: PixoraColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (index) {
              final item = items[index];
              final active =
                  Get.find<AppController>().selectedTab.value == index;
              return Expanded(
                child: InkWell(
                  onTap: () => Get.find<AppController>().selectTab(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        active ? item.activeIcon : item.icon,
                        size: 22,
                        color: active
                            ? PixoraColors.purple
                            : PixoraColors.muted,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 10,
                          color: active
                              ? PixoraColors.purple
                              : PixoraColors.muted,
                          fontWeight: active
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  });
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.items});
  final List<_NavItem> items;

  @override
  Widget build(BuildContext context) => Container(
    width: 248,
    padding: const EdgeInsets.fromLTRB(22, 24, 16, 20),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(right: BorderSide(color: PixoraColors.border)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 42),
          child: BrandMark(),
        ),
        const Padding(
          padding: EdgeInsets.only(left: 12, bottom: 12),
          child: Text(
            'WORKSPACE',
            style: TextStyle(
              color: PixoraColors.muted,
              fontSize: 9,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        ...List.generate(
          items.length,
          (index) => Obx(() {
            final active = Get.find<AppController>().selectedTab.value == index;
            final item = items[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Material(
                color: active ? PixoraColors.lavender : Colors.transparent,
                borderRadius: BorderRadius.circular(13),
                child: InkWell(
                  onTap: () => Get.find<AppController>().selectTab(index),
                  borderRadius: BorderRadius.circular(13),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          active ? item.activeIcon : item.icon,
                          size: 20,
                          color: active
                              ? PixoraColors.purple
                              : PixoraColors.muted,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          item.label,
                          style: TextStyle(
                            color: active
                                ? PixoraColors.purpleDark
                                : PixoraColors.ink,
                            fontWeight: active
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                        if (active) const Spacer(),
                        if (active)
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: PixoraColors.purple,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F2FF),
            borderRadius: BorderRadius.circular(17),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.auto_awesome, color: PixoraColors.purple),
              SizedBox(height: 9),
              Text(
                'A little more room to create',
                style: TextStyle(
                  fontSize: 13,
                  color: PixoraColors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Plans and extra tools are coming soon.',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.35,
                  color: PixoraColors.muted,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _CreateView extends StatelessWidget {
  const _CreateView();
  @override
  Widget build(BuildContext context) => const ProjectEditorView();
}

class _ProjectsView extends StatelessWidget {
  const _ProjectsView();
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final columns = bounds.maxWidth > 1000
          ? 4
          : bounds.maxWidth > 680
          ? 3
          : 2;
      return Obx(() {
        final projects = Get.find<ProjectController>().projects;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your projects',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '${projects.length} saved on this device',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => Get.find<AppController>().selectTab(1),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('New project'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  if (projects.isEmpty)
                    const _ProjectEmpty()
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: projects.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        mainAxisExtent: 245,
                      ),
                      itemBuilder: (context, index) =>
                          _ProjectCard(project: projects[index]),
                    ),
                ],
              ),
            ),
          ),
        );
      });
    },
  );
}

class _TemplatesView extends StatelessWidget {
  const _TemplatesView();
  static const _templates = <_TemplateData>[
    _TemplateData(
      'E-commerce',
      'Clean product photography',
      'https://images.unsplash.com/photo-1541643600914-78b084683601?auto=format&fit=crop&w=700&q=80',
      1,
    ),
    _TemplateData(
      'Instagram',
      'Square social post',
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=700&q=80',
      1,
    ),
    _TemplateData(
      'Facebook',
      'Landscape post',
      'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=700&q=80',
      1.91,
    ),
    _TemplateData(
      'YouTube',
      'Thumbnail canvas',
      'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=700&q=80',
      16 / 9,
    ),
    _TemplateData(
      'TikTok',
      'Vertical short video cover',
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=700&q=80',
      9 / 16,
    ),
    _TemplateData(
      'LinkedIn',
      'Professional portrait post',
      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=700&q=80',
      4 / 5,
    ),
    _TemplateData(
      'Passport photo',
      'Portrait crop',
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=700&q=80',
      35 / 45,
    ),
    _TemplateData(
      'Business ads',
      'Polished brand creative',
      'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=700&q=80',
      4 / 5,
    ),
    _TemplateData(
      'Product banner',
      'Wide product layout',
      'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=700&q=80',
      16 / 9,
    ),
    _TemplateData(
      'Social post',
      'Portrait story layout',
      'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?auto=format&fit=crop&w=700&q=80',
      4 / 5,
    ),
  ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final columns = bounds.maxWidth > 800 ? 3 : 2;
      return SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Templates',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 7),
                const Text(
                  'Choose a format, then crop your photo for that channel.',
                ),
                const SizedBox(height: 24),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _templates.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 100,
                  ),
                  itemBuilder: (context, index) =>
                      _TemplateCard(template: _templates[index]),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({required this.template});
  final _TemplateData template;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(18),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => Get.bottomSheet(
        _TemplateDetails(template: template),
        isScrollControlled: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: NetworkPhoto(url: template.imageUrl)),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  template.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: PixoraColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  template.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: PixoraColors.muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _TemplateDetails extends StatelessWidget {
  const _TemplateDetails({required this.template});
  final _TemplateData template;
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: PixoraColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              height: 180,
              child: NetworkPhoto(url: template.imageUrl),
            ),
          ),
          const SizedBox(height: 15),
          Text(template.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 5),
          Text(
            '${template.subtitle} · ${template.aspectLabel}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () {
              Get.back();
              Get.find<ProjectController>().importImage(
                aspectRatio: template.aspectRatio,
              );
            },
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: const Text('Choose photo and use this format'),
          ),
          const SizedBox(height: 6),
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
        ],
      ),
    ),
  );
}

class _TemplateData {
  const _TemplateData(
    this.title,
    this.subtitle,
    this.imageUrl,
    this.aspectRatio,
  );
  final String title;
  final String subtitle;
  final String imageUrl;
  final double aspectRatio;
  String get aspectLabel => switch (aspectRatio) {
    1 => '1:1',
    1.91 => '1.91:1',
    _ when aspectRatio == 16 / 9 => '16:9',
    _ when aspectRatio == 9 / 16 => '9:16',
    _ when aspectRatio == .8 => '4:5',
    _ => 'Portrait',
  };
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});
  final PixoraProject project;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(18),
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: InkWell(
            onTap: () => Get.find<ProjectController>().open(project),
            child: Image.memory(project.previewBytes, fit: BoxFit.cover),
          ),
        ),
        ListTile(
          onTap: () => Get.find<ProjectController>().open(project),
          contentPadding: const EdgeInsets.only(left: 13, right: 4),
          title: Text(
            project.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            _date(project.updatedAt),
            style: const TextStyle(fontSize: 10),
          ),
          trailing: PopupMenuButton<String>(
            onSelected: _onAction,
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'rename', child: Text('Rename')),
              const PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
              PopupMenuItem(
                value: 'favorite',
                child: Text(
                  project.favorite ? 'Remove favorite' : 'Add favorite',
                ),
              ),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ),
      ],
    ),
  );

  String _date(DateTime value) =>
      '${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';

  Future<void> _onAction(String action) async {
    final controller = Get.find<ProjectController>();
    switch (action) {
      case 'duplicate':
        await controller.duplicate(project);
      case 'favorite':
        await controller.toggleFavorite(project);
      case 'delete':
        final confirmed = await Get.dialog<bool>(
          AlertDialog(
            title: const Text('Delete project?'),
            content: Text(
              '“${project.name}” will be removed from this device.',
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(result: false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Get.back(result: true),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        if (confirmed == true) await controller.delete(project);
      case 'rename':
        final field = TextEditingController(text: project.name);
        final name = await Get.dialog<String>(
          AlertDialog(
            title: const Text('Rename project'),
            content: TextField(
              controller: field,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Project name'),
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Get.back(result: field.text),
                child: const Text('Save'),
              ),
            ],
          ),
        );
        field.dispose();
        if (name != null) await controller.rename(project, name);
    }
  }
}

class _ProjectEmpty extends StatelessWidget {
  const _ProjectEmpty();

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(23),
    child: SizedBox(
      height: 260,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const NetworkPhoto(
            url: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1200&q=80',
          ),
          const ColoredBox(color: Color(0xB5191927)),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Your first project starts here',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Import a photo to create a private project saved on this device.',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () => Get.find<ProjectController>().importImage(),
                  icon: const Icon(Icons.add_photo_alternate_outlined),
                  label: const Text('Choose a photo'),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();
  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 610),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your profile',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 22),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 124,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const NetworkPhoto(
                      url: 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1200&q=80',
                    ),
                    const ColoredBox(color: Color(0x881D183B)),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Your creative workspace',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: PixoraColors.border),
              ),
              child: Column(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: const BoxDecoration(
                      color: PixoraColors.lavender,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person_outline_rounded,
                      color: PixoraColors.purple,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => Text(
                      Get.find<AppController>().displayName.value,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: PixoraColors.ink,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(
                    () => Text(
                      Get.find<AppController>().isGuest.value
                          ? 'Guest workspace'
                          : 'PIXORA AI account',
                      style: const TextStyle(
                        fontSize: 13,
                        color: PixoraColors.muted,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton.icon(
                    onPressed: () => _editName(context),
                    icon: const Icon(Icons.edit_outlined, size: 16),
                    label: const Text('Edit profile'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            _ProfileAction(
              icon: Icons.cloud_outlined,
              title: 'Account and project sync',
              subtitle: 'Manage account access and sync status',
              onTap: () {
                if (Get.find<AppController>().isGuest.value) {
                  Get.toNamed(AppRoutes.signIn);
                } else {
                  Get.dialog(
                    const AlertDialog(
                      title: Text('Cloud sync is not connected'),
                      content: Text(
                        'Your projects are saved on this device. Configure Firestore and Storage before enabling cloud backup.',
                      ),
                    ),
                  );
                }
              },
            ),
            _ProfileAction(
              icon: Icons.help_outline_rounded,
              title: 'Help and support',
              subtitle: 'Get help with PIXORA AI',
              onTap: () => Get.dialog(
                AlertDialog(
                  title: const Text('PIXORA AI help'),
                  content: const Text(
                    'Import a photo from Create, use the local adjustment and crop controls, then export a PNG. AI tools require a configured processing provider. Projects remain on this device.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: Get.back,
                      child: const Text('Got it'),
                    ),
                  ],
                ),
              ),
            ),
            _ProfileAction(
              icon: Icons.info_outline_rounded,
              title: 'About PIXORA AI',
              subtitle: 'Create professional photos with AI',
              onTap: () => Get.dialog(
                AlertDialog(
                  title: const Text('PIXORA AI'),
                  content: const Text(
                    'A creative photo studio for polished product imagery and social visuals.',
                  ),
                  actions: [
                    TextButton(onPressed: Get.back, child: const Text('Close')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _logout(context),
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Sign out / leave guest session'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: PixoraColors.red,
                  side: BorderSide(
                    color: PixoraColors.red.withValues(alpha: .35),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> _editName(BuildContext context) async {
    final controller = TextEditingController(
      text: Get.find<AppController>().displayName.value,
    );
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Your display name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (name != null) Get.find<AppController>().updateDisplayName(name);
  }

  Future<void> _logout(BuildContext context) async {
    await Get.find<AuthService>().signOut();
    Get.find<AppController>().selectTab(0);
    if (context.mounted) Get.offAllNamed(AppRoutes.onboarding);
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ListTile(
    onTap: onTap,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
    leading: Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: PixoraColors.lavender,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: PixoraColors.purple),
    ),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
    subtitle: Text(subtitle),
    trailing: const Icon(
      Icons.chevron_right_rounded,
      color: PixoraColors.muted,
    ),
  );
}

class _NavItem {
  const _NavItem(this.label, this.activeIcon, this.icon);
  final String label;
  final IconData activeIcon;
  final IconData icon;
}
