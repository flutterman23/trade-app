// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_element, unused_element_parameter

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';
import '../utils/app_theme.dart';
import '../widgets/stock_card.dart';
import '../widgets/watchlist_search_bar.dart';
import '../widgets/market_summary_header.dart';
import '../widgets/empty_search_state.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _WatchlistAppBar(),
            Expanded(
              child: BlocBuilder<WatchlistBloc, WatchlistState>(
                builder: (context, state) {
                  if (state is WatchlistLoadingState) {
                    return const _LoadingView();
                  }
                  if (state is WatchlistLoadedState) {
                    return _LoadedView(state: state);
                  }
                  if (state is WatchlistErrorState) {
                    return _ErrorView(message: state.message);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _BottomNavBar(),
    );
  }
}

class _WatchlistAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        final isEditMode =
            state is WatchlistLoadedState ? state.isEditMode : false;

        return Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              // Logo / Brand
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    '021',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '021 Trade',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ]),
              ),
              // Notification
              // _IconButton(
              //   icon: Icons.notifications_outlined,
              //   onTap: () {},
              //   badge: '3',
              // ),
              const SizedBox(width: 8),
              // Reorder & Edit toggle
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  context
                      .read<WatchlistBloc>()
                      .add(const WatchlistToggleEditModeEvent());
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: isEditMode
                        ? AppColors.primary
                        : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color:
                          isEditMode ? AppColors.primary : AppColors.cardBorder,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isEditMode
                            ? Icons.check_rounded
                            : Icons.swap_vert_rounded,
                        color: AppColors.textPrimary,
                        size: 14,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        isEditMode ? 'Done' : 'Reorder',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? badge;

  const _IconButton({
    required this.icon,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Icon(icon, color: AppColors.textSecondary, size: 18),
          ),
          if (badge != null)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: AppColors.negative,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 1.5),
                ),
                child: Center(
                  child: Text(
                    badge!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LoadedView extends StatelessWidget {
  final WatchlistLoadedState state;

  const _LoadedView({required this.state});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: WatchlistSearchBar(
            onChanged: (q) => context
                .read<WatchlistBloc>()
                .add(WatchlistSearchEvent(query: q)),
          ),
        ),

        // Market summary
        if (!state.isEditMode) const MarketSummaryHeader(),

        if (state.isEditMode)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: _ReorderHintBanner(),
          ),

        // Count row and sort/filter options
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
          child: Row(
            children: [
              Text(
                '${state.filteredStocks.length} stocks',
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              if (!state.isEditMode) _SortChip(label: 'All Stocks'),
            ],
          ),
        ),

        // List or empty state
        Expanded(
          child: state.filteredStocks.isEmpty
              ? EmptySearchState(query: state.searchQuery)
              : _StockList(state: state),
        ),
      ],
    );
  }
}

class _ReorderHintBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withOpacity(0.25)),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline_rounded,
              color: AppColors.primaryLight, size: 15),
          SizedBox(width: 8),
          Text(
            'Drag the handle to reorder stocks in your watchlist',
            style: TextStyle(
              color: AppColors.primaryLight,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _SortChip extends StatelessWidget {
  final String label;

  const _SortChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down_rounded,
              color: AppColors.textMuted, size: 14),
        ],
      ),
    );
  }
}

class _StockList extends StatelessWidget {
  final WatchlistLoadedState state;

  const _StockList({required this.state});

  @override
  Widget build(BuildContext context) {
    if (state.isEditMode) {
      return ReorderableListView.builder(
        padding: const EdgeInsets.only(bottom: 20),
        itemCount: state.filteredStocks.length,
        proxyDecorator: (child, index, animation) {
          return AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              return Material(
                elevation: 10,
                color: Colors.transparent,
                shadowColor: AppColors.primary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(14),
                child: child,
              );
            },
            child: child,
          );
        },
        onReorder: (oldIndex, newIndex) {
          HapticFeedback.mediumImpact();
          context.read<WatchlistBloc>().add(
                WatchlistReorderEvent(oldIndex: oldIndex, newIndex: newIndex),
              );
        },
        itemBuilder: (context, index) {
          final stock = state.filteredStocks[index];
          return KeyedSubtree(
            key: ValueKey(stock.id),
            child: StockCard(
              stock: stock,
              isEditMode: true,
            ),
          );
        },
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 20),
      itemCount: state.filteredStocks.length,
      itemBuilder: (context, index) {
        final stock = state.filteredStocks[index];
        return StockCard(
          key: ValueKey(stock.id),
          stock: stock,
          isEditMode: false,
          onTap: () => _showStockDetail(context, stock.symbol),
        );
      },
    );
  }

  void _showStockDetail(BuildContext context, String symbol) {
    HapticFeedback.selectionClick();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening $symbol detail...'),
        backgroundColor: AppColors.cardBackground,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.cardBorder, width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.home_outlined, label: 'Home', isActive: false),
          _NavItem(
              icon: Icons.show_chart_rounded,
              label: 'Markets',
              isActive: false),
          _NavItem(
              icon: Icons.star_rounded, label: 'Watchlist', isActive: true),
          _NavItem(
              icon: Icons.account_balance_wallet_outlined,
              label: 'Portfolio',
              isActive: false),
          _NavItem(
              icon: Icons.person_outline_rounded,
              label: 'Profile',
              isActive: false),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: isActive ? AppColors.primary : AppColors.textMuted,
          size: 22,
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.primary : AppColors.textMuted,
            fontSize: 10,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primary,
        strokeWidth: 2,
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;

  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline_rounded,
              color: AppColors.negative, size: 48),
          const SizedBox(height: 12),
          Text(message, style: const TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
