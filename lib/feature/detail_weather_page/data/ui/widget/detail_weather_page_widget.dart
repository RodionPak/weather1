import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SearchLocationWidget extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final TextEditingController? controller;
  final String? icon;

  const SearchLocationWidget({
    super.key,
    this.onChanged,
    this.onTap,
    this.controller,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 334,
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Stack(
        children: [
          TextField(
            controller: controller,
            onChanged: onChanged,
            onTap: onTap,
            decoration: const InputDecoration(
              hintText: 'Search location...',
              hintStyle: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
          Positioned(
            right: 8,
            top: 0,
            bottom: 0,

            child: Center(child: BottomSearchIcon(icon: 'assets/vectors/Frame 8.svg')),
          ),
        ],
      ),
    );
  }
}

class BottomSearchIcon extends StatelessWidget {
  final String icon;
  final VoidCallback? onTap;

  const BottomSearchIcon({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SvgPicture.asset(icon, width: 32, height: 33),
    );
  }
}
