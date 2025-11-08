import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CustomNavigationBar extends StatelessWidget {
  final StatefulNavigationShell child;
  final int? index;

  const CustomNavigationBar({
    super.key,
    required this.child,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: child),

          Container(
            color: Colors.white,
            height: 70,
            padding: EdgeInsets.symmetric(horizontal: 35),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BottomNavigationItem(
                  onTap: () {
                    child.goBranch(0);
                  },
                  isSelected: index == 0,
                  icon: 'assets/vectors/Group 1.svg',
                ),
                BottomNavigationItem(
                  onTap: () {
                    child.goBranch(1);
                  },
                  isSelected: index == 1,
                  icon: 'assets/vectors/Group 2.svg',
                ),
                BottomNavigationItem(
                  onTap: () {
                    child.goBranch(2);
                  },
                  isSelected: index == 2,
                  icon: 'assets/vectors/Group 4.svg',
                ),
                BottomNavigationItem(
                  onTap: () {
                    child.goBranch(3);
                  },
                  isSelected: index == 3,
                  icon: 'assets/vectors/Group 3.svg',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavigationItem extends StatelessWidget {
  final bool isSelected;
  final String icon;
  final VoidCallback onTap;

  const BottomNavigationItem({
    super.key,
    required this.isSelected,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SvgPicture.asset(
        color: isSelected ? Color(0xFF4B4A4B).withOpacity(0.5) : null,
        icon,
        width: 32,
        height: 33,
      ),
    );
  }
}
