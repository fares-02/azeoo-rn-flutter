import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import '../bloc/user_profile_bloc.dart';
import '../bloc/user_profile_event.dart';
import '../bloc/user_profile_state.dart';
import '../widgets/widgets.dart';

/// Page principale affichant le profil utilisateur
class ProfilePage extends StatelessWidget {
  final int userId;
  final UserProfileBloc bloc;

  const ProfilePage({
    super.key,
    required this.userId,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: _ProfilePageContent(userId: userId),
    );
  }
}

class _ProfilePageContent extends StatefulWidget {
  final int userId;

  const _ProfilePageContent({required this.userId});

  @override
  State<_ProfilePageContent> createState() => _ProfilePageContentState();
}

class _ProfilePageContentState extends State<_ProfilePageContent> {
  @override
  void initState() {
    super.initState();
    // Charge le profil au démarrage
    context.read<UserProfileBloc>().add(LoadUserProfile(userId: widget.userId));
  }

  @override
  void didUpdateWidget(_ProfilePageContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Recharge si l'userId change
    if (oldWidget.userId != widget.userId) {
      context.read<UserProfileBloc>().add(LoadUserProfile(userId: widget.userId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: BlocBuilder<UserProfileBloc, UserProfileState>(
        builder: (context, state) {
          if (state is UserProfileLoading) {
            return const ProfileLoadingSkeleton();
          }

          if (state is UserProfileError) {
            return ProfileErrorWidget(
              message: state.message,
              canRetry: state.canRetry,
              onRetry: () {
                context.read<UserProfileBloc>().add(
                      LoadUserProfile(userId: widget.userId),
                    );
              },
            );
          }

          if (state is UserProfileLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<UserProfileBloc>().add(
                      RefreshUserProfile(userId: widget.userId),
                    );
                // Attendre que le rafraîchissement soit terminé
                await context.read<UserProfileBloc>().stream.firstWhere(
                      (s) => s is UserProfileLoaded && !s.isRefreshing,
                    );
              },
              color: const Color(0xFFFF9500),
              child: _ProfileContent(user: state.user),
            );
          }

          // État initial
          return const Center(
            child: CircularProgressIndicator(
              color: Color(0xFFFF9500),
            ),
          );
        },
      ),
    );
  }
}

/// Contenu du profil utilisateur
class _ProfileContent extends StatelessWidget {
  final User user;

  const _ProfileContent({required this.user});

  String _formatNumber(int? number) {
    if (number == null) return '0';
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    }
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        // Header avec fond coloré
        SliverToBoxAdapter(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFF9500),
                  Color(0xFFFF7A00),
                ],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    // Avatar
                    ProfileAvatar(
                      imageUrl: user.largeAvatarUrl,
                      size: 120,
                      fallbackText: user.fullName,
                    ),
                    const SizedBox(height: 20),
                    // Nom complet
                    Text(
                      user.fullName,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (user.info != null && user.info!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        user.info!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    const SizedBox(height: 24),
                    // Statistiques
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _StatItem(
                            value: _formatNumber(user.points),
                            label: 'Points',
                          ),
                          Container(
                            width: 1,
                            height: 40,
                            color: Colors.white.withOpacity(0.3),
                          ),
                          _StatItem(
                            value: _formatNumber(user.followersCount),
                            label: 'Abonnés',
                          ),
                          Container(
                            width: 1,
                            height: 40,
                            color: Colors.white.withOpacity(0.3),
                          ),
                          _StatItem(
                            value: _formatNumber(user.workoutsCount),
                            label: 'Séances',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Informations détaillées
        SliverToBoxAdapter(
          child: Transform.translate(
            offset: const Offset(0, -20),
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF7F8FA),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informations',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (user.email != null) ...[
                    ProfileInfoCard(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: user.email!,
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (user.city != null) ...[
                    ProfileInfoCard(
                      icon: Icons.location_on_outlined,
                      label: 'Localisation',
                      value: '${user.city}${user.countryCode != null ? ', ${user.countryCode}' : ''}',
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (user.accountType != null) ...[
                    ProfileInfoCard(
                      icon: Icons.verified_outlined,
                      label: 'Type de compte',
                      value: user.accountType!.toUpperCase(),
                      iconColor: user.accountType == 'premium'
                          ? Colors.amber
                          : Colors.grey,
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (user.badgesCount != null && user.badgesCount! > 0) ...[
                    ProfileInfoCard(
                      icon: Icons.military_tech_outlined,
                      label: 'Badges',
                      value: '${user.badgesCount} badges obtenus',
                      iconColor: Colors.purple,
                    ),
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Widget pour afficher une statistique dans le header
class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}