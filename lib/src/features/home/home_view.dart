import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/pixora_theme.dart';
import '../../core/widgets/brand_mark.dart';
import '../../core/widgets/network_photo.dart';
import '../navigation/app_controller.dart';
import '../projects/pixora_project.dart';
import '../projects/project_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _search = TextEditingController();
  String _query = '';

  static const _tools = <_ToolData>[
    _ToolData(
      'Remove background',
      'Clean transparent cutouts',
      Icons.content_cut_rounded,
      Color(0xFFECE7FF),
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'AI background',
      'Create a new scene',
      Icons.wallpaper_rounded,
      Color(0xFFFFE9DE),
      'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'Object remover',
      'Erase unwanted details',
      Icons.auto_fix_high_rounded,
      Color(0xFFE1F5EE),
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'Image enhancer',
      'Bring out more detail',
      Icons.hdr_auto_rounded,
      Color(0xFFFFF2D6),
      'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'Product photography',
      'Build a studio scene',
      Icons.inventory_2_outlined,
      Color(0xFFE6EDFF),
      'https://images.unsplash.com/photo-1541643600914-78b084683601?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'AI shadows',
      'Add natural depth',
      Icons.wb_twilight_rounded,
      Color(0xFFFCE6F0),
      'https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'AI recolor',
      'Change colors selectively',
      Icons.palette_outlined,
      Color(0xFFFFE9DE),
      'https://images.unsplash.com/photo-1494438639946-1ebd1d20bf85?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'AI fashion models',
      'Style apparel on models',
      Icons.checkroom_outlined,
      Color(0xFFECE7FF),
      'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'Ghost mannequin',
      'Create catalog apparel',
      Icons.accessibility_new_rounded,
      Color(0xFFE1F5EE),
      'https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'AI image generator',
      'Turn words into visuals',
      Icons.draw_rounded,
      Color(0xFFFFF2D6),
      'https://images.unsplash.com/photo-1547891654-e66ed7ebb968?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'Batch editor',
      'Work through a set',
      Icons.dashboard_customize_outlined,
      Color(0xFFE6EDFF),
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=240&q=80',
    ),
    _ToolData(
      'AI photo editor',
      'Describe your next edit',
      Icons.auto_fix_high_rounded,
      Color(0xFFFCE6F0),
      'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=240&q=80',
    ),
  ];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tools = _tools
        .where(
          (tool) => tool.title.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth > 760;
        final columns = constraints.maxWidth > 1120
            ? 4
            : constraints.maxWidth > 760
            ? 3
            : 2;
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(wide ? 42 : 20, 28, wide ? 42 : 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1260),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Header(wide: wide),
                  const SizedBox(height: 30),
                  _HeroCard(wide: wide),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Your creative tools',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      SizedBox(
                        width: wide ? 280 : 155,
                        child: TextField(
                          controller: _search,
                          onChanged: (value) => setState(() => _query = value),
                          decoration: const InputDecoration(
                            hintText: 'Find a tool',
                            prefixIcon: Icon(Icons.search_rounded, size: 20),
                            contentPadding: EdgeInsets.symmetric(vertical: 10),
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (tools.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('No tools match that search.'),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: tools.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 13,
                        mainAxisSpacing: 13,
                        mainAxisExtent: 116,
                      ),
                      itemBuilder: (context, index) =>
                          _ToolCard(tool: tools[index]),
                    ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Recent projects',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      TextButton(
                        onPressed: () => Get.find<AppController>().selectTab(2),
                        child: const Text('View all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Obx(() {
                    final projects = Get.find<ProjectController>().projects;
                    if (projects.isEmpty) return const _EmptyRecent();
                    return SizedBox(
                      height: 158,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: projects.length.clamp(0, 8).toInt(),
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) => SizedBox(
                          width: wide ? 190 : 162,
                          child: _RecentProjectCard(project: projects[index]),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 22),
                  _PremiumCard(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.wide});
  final bool wide;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (!wide) const BrandMark(compact: true),
      if (!wide) const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Text(
                'Hello, ${Get.find<AppController>().displayName.value}',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontSize: wide ? 27 : 22),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'What would you like to create today?',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
      if (wide)
        IconButton(
          onPressed: () => Get.bottomSheet(
            const _ActivitySheet(),
            isScrollControlled: true,
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
          ),
          tooltip: 'Recent activity',
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      GestureDetector(
        onTap: () => Get.find<AppController>().selectTab(4),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: PixoraColors.lavender,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Center(
            child: Icon(
              Icons.person_outline_rounded,
              color: PixoraColors.purple,
            ),
          ),
        ),
      ),
    ],
  );
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.wide});
  final bool wide;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(26),
    child: SizedBox(
      width: double.infinity,
      height: wide ? 310 : 290,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const NetworkPhoto(
            url: 'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?auto=format&fit=crop&w=1500&q=85',
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF211446).withValues(alpha: .88),
                  const Color(0xFF5D45DC).withValues(alpha: .62),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(wide ? 32 : 23),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .16),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'YOUR AI PHOTO STUDIO',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'Bring your next\nbig idea to life.',
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(
                              color: Colors.white,
                              fontSize: wide ? 32 : 26,
                            ),
                      ),
                      const SizedBox(height: 9),
                      const Text(
                        'Start with a photo and make something\nthat feels unmistakably yours.',
                        style: TextStyle(
                          color: Colors.white70,
                          height: 1.45,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 19),
                      FilledButton.icon(
                        onPressed: () =>
                            Get.find<ProjectController>().importImage(),
                        icon: const Icon(
                          Icons.add_photo_alternate_outlined,
                          size: 18,
                        ),
                        label: const Text('Upload a photo'),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: PixoraColors.purpleDark,
                          minimumSize: const Size(170, 45),
                        ),
                      ),
                    ],
                  ),
                ),
                if (wide) const SizedBox(width: 28),
                if (wide)
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 155,
                          height: 155,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .12),
                            borderRadius: BorderRadius.circular(42),
                          ),
                        ),
                        Transform.rotate(
                          angle: -.08,
                          child: Container(
                            width: 112,
                            height: 140,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: .12),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.photo_camera_back_outlined,
                                size: 55,
                                color: PixoraColors.purple,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 2,
                          right: 0,
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(
                              Icons.auto_awesome_rounded,
                              color: PixoraColors.purple,
                            ),
                          ),
                        ),
                      ],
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

class _ToolCard extends StatelessWidget {
  const _ToolCard({required this.tool});
  final _ToolData tool;
  @override
  Widget build(BuildContext context) => Material(
    color: PixoraColors.surface,
    borderRadius: BorderRadius.circular(19),
    child: InkWell(
      onTap: () => Get.to(() => _ToolInfoView(tool: tool)),
      borderRadius: BorderRadius.circular(19),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(19),
          border: Border.all(color: PixoraColors.border.withValues(alpha: .75)),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: tool.tint,
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: NetworkPhoto(
                  url: tool.imageUrl,
                  fallbackIcon: tool.icon,
                ),
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    tool.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: PixoraColors.ink,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    tool.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: PixoraColors.muted,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: PixoraColors.muted,
            ),
          ],
        ),
      ),
    ),
  );
}

class _ToolInfoView extends StatelessWidget {
  const _ToolInfoView({required this.tool});
  final _ToolData tool;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('PIXORA AI TOOL')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 190,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [tool.tint, Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      NetworkPhoto(url: tool.imageUrl, fallbackIcon: tool.icon),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Icon(tool.icon, size: 34, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Text(
                tool.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                tool.subtitle,
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(color: PixoraColors.muted),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7E8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFFB7791F),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        'AI service is not configured yet. Please configure the provider to use this feature. Local editing is available, and your original photo stays unchanged by this tool.',
                        style: const TextStyle(
                          color: Color(0xFF805B1E),
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              ElevatedButton.icon(
                onPressed: () {
                  Get.back();
                  Get.find<ProjectController>().importImage();
                },
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: const Text('Choose photo for local editing'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: Get.back,
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Back to studio'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _EmptyRecent extends StatelessWidget {
  const _EmptyRecent();
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: PixoraColors.border),
    ),
    child: Column(
      children: [
        Container(
          width: 49,
          height: 49,
          decoration: const BoxDecoration(
            color: PixoraColors.lavender,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.photo_library_outlined,
            color: PixoraColors.purple,
          ),
        ),
        const SizedBox(height: 11),
        const Text(
          'Your projects will live here',
          style: TextStyle(
            color: PixoraColors.ink,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Start a creation and it will be easy to find later.',
          textAlign: TextAlign.center,
          style: TextStyle(color: PixoraColors.muted, fontSize: 12),
        ),
      ],
    ),
  );
}

class _PremiumCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: const Color(0xFF211C3D),
      borderRadius: BorderRadius.circular(21),
    ),
    child: Row(
      children: [
        const Icon(
          Icons.workspace_premium_rounded,
          color: Color(0xFFFFD476),
          size: 26,
        ),
        const SizedBox(width: 13),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Make room for more',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Explore plans as your creative workflow grows.',
                style: TextStyle(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => Get.bottomSheet(
            const _PlanSheet(),
            isScrollControlled: true,
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            ),
          ),
          child: const Text(
            'Explore',
            style: TextStyle(
              color: Color(0xFFD0C5FF),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}

class _ToolData {
  const _ToolData(
    this.title,
    this.subtitle,
    this.icon,
    this.tint,
    this.imageUrl,
  );
  final String title;
  final String subtitle;
  final IconData icon;
  final Color tint;
  final String imageUrl;
}

class _RecentProjectCard extends StatelessWidget {
  const _RecentProjectCard({required this.project});
  final PixoraProject project;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(17),
    child: InkWell(
      onTap: () => Get.find<ProjectController>().open(project),
      borderRadius: BorderRadius.circular(17),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.memory(project.previewBytes, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Color(0xC9000000)],
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Positioned(
              left: 11,
              right: 2,
              bottom: 8,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      project.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.white.withValues(alpha: .9),
                    size: 18,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _PlanSheet extends StatelessWidget {
  const _PlanSheet();
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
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
          const SizedBox(height: 20),
          Text(
            'Choose your creative pace',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Basic editing is available in this build. Paid plans will appear after billing is configured.',
            style: TextStyle(color: PixoraColors.muted, height: 1.4),
          ),
          const SizedBox(height: 16),
          const _PlanRow(
            title: 'Free',
            detail: 'Local editing and standard exports',
            selected: true,
          ),
          const _PlanRow(
            title: 'Pro',
            detail: 'More AI processing and premium exports',
          ),
          const _PlanRow(
            title: 'Premium',
            detail: 'Advanced tools and batch workflows',
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: Get.back,
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    ),
  );
}

class _PlanRow extends StatelessWidget {
  const _PlanRow({
    required this.title,
    required this.detail,
    this.selected = false,
  });
  final String title;
  final String detail;
  final bool selected;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(
      selected ? Icons.check_circle_rounded : Icons.workspace_premium_outlined,
      color: selected ? PixoraColors.green : PixoraColors.purple,
    ),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
    subtitle: Text(detail),
  );
}

class _ActivitySheet extends StatelessWidget {
  const _ActivitySheet();
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
      child: Obx(() {
        final projects = Get.find<ProjectController>().projects
            .take(5)
            .toList();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent activity',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 5),
            const Text(
              'Your latest local projects appear here.',
              style: TextStyle(color: PixoraColors.muted),
            ),
            const SizedBox(height: 12),
            if (projects.isEmpty)
              const ListTile(
                leading: Icon(Icons.notifications_none_rounded),
                title: Text('No activity yet'),
                subtitle: Text('Create a project to see it here.'),
              )
            else
              ...projects.map(
                (project) => ListTile(
                  onTap: () {
                    Get.back();
                    Get.find<ProjectController>().open(project);
                  },
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Image.memory(
                      project.previewBytes,
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    project.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    'Updated ${project.updatedAt.toLocal().toString().substring(0, 16)}',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                ),
              ),
          ],
        );
      }),
    ),
  );
}
