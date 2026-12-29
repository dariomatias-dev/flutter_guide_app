import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileScreenSample(),
    ),
  );
}

const _posts = <({IconData icon, Color color})>[
  (icon: Icons.landscape, color: Color(0xFF2E7D6B)),
  (icon: Icons.local_cafe, color: Color(0xFF8D5B3E)),
  (icon: Icons.sailing, color: Color(0xFF1565A9)),
  (icon: Icons.local_florist, color: Color(0xFFC2527A)),
  (icon: Icons.nightlight, color: Color(0xFF3B3A72)),
  (icon: Icons.pedal_bike, color: Color(0xFFD08A1D)),
  (icon: Icons.forest, color: Color(0xFF3E7034)),
  (icon: Icons.ramen_dining, color: Color(0xFFB8452F)),
  (icon: Icons.piano, color: Color(0xFF44505C)),
];

/// Sample demonstrating `ProfileScreenSample`.
class ProfileScreenSample extends StatefulWidget {
  /// Creates a [ProfileScreenSample].
  const ProfileScreenSample({super.key});

  @override
  State<ProfileScreenSample> createState() => _ProfileScreenSampleState();
}

class _ProfileScreenSampleState extends State<ProfileScreenSample> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Column(
              children: <Widget>[
                const ProfileHeader(initials: 'MC'),
                const SizedBox(height: 12),
                Text('Marina Costa', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  'Photographer. Coffee first, then mountains.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    const ProfileStat(value: '128', label: 'Posts'),
                    ProfileStat(
                      value: _isFollowing ? '4,821' : '4,820',
                      label: 'Followers',
                    ),
                    const ProfileStat(value: '312', label: 'Following'),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: _isFollowing
                            ? OutlinedButton(
                                onPressed: () =>
                                    setState(() => _isFollowing = false),
                                child: const Text('Following'),
                              )
                            : FilledButton(
                                onPressed: () =>
                                    setState(() => _isFollowing = true),
                                child: const Text('Follow'),
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.tonal(
                          onPressed: () {},
                          child: const Text('Message'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 2,
              crossAxisSpacing: 2,
            ),
            itemCount: _posts.length,
            itemBuilder: (context, index) {
              final post = _posts[index];

              return ColoredBox(
                color: post.color,
                child: Icon(post.icon, size: 44, color: Colors.white70),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Cover with the avatar overlapping its lower edge.
class ProfileHeader extends StatelessWidget {
  /// Creates a [ProfileHeader].
  const ProfileHeader({required this.initials, super.key});

  /// Letters shown in the avatar.
  final String initials;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: Stack(
        children: <Widget>[
          Container(
            height: 160,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[Color(0xFFFF8A65), Color(0xFF7E57C2)],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: CircleAvatar(
              radius: 52,
              backgroundColor: Theme.of(context).colorScheme.surface,
              child: CircleAvatar(
                radius: 47,
                backgroundColor: const Color(0xFF4527A0),
                child: Text(
                  initials,
                  style: const TextStyle(fontSize: 32, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A number above what it counts.
class ProfileStat extends StatelessWidget {
  /// Creates a [ProfileStat].
  const ProfileStat({required this.value, required this.label, super.key});

  /// The number.
  final String value;

  /// What the number counts.
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(label),
      ],
    );
  }
}
