import 'package:flutter/material.dart';
import '../constants.dart';

enum TrustBadgeType { verified, escrow, secure, authentic, trusted }

class TrustBadge extends StatelessWidget {
  const TrustBadge({
    super.key,
    required this.type,
    this.size = 24.0,
    this.showText = true,
  });

  final TrustBadgeType type;
  final double size;
  final bool showText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildBadgeIcon(),
        if (showText) ...[
          const SizedBox(width: spacingXs),
          Text(
            _getBadgeText(),
            style: TextStyle(
              color: _getBadgeColor(),
              fontSize: size * 0.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildBadgeIcon() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _getBadgeColor().withAlpha(26), // ~10% opacity
        shape: BoxShape.circle,
        border: Border.all(
          color: _getBadgeColor(),
          width: 1.5,
        ),
      ),
      child: Center(
        child: Icon(
          _getBadgeIcon(),
          color: _getBadgeColor(),
          size: size * 0.6,
        ),
      ),
    );
  }

  IconData _getBadgeIcon() {
    switch (type) {
      case TrustBadgeType.verified:
        return Icons.verified_user;
      case TrustBadgeType.escrow:
        return Icons.account_balance_wallet;
      case TrustBadgeType.secure:
        return Icons.lock;
      case TrustBadgeType.authentic:
        return Icons.check_circle;
      case TrustBadgeType.trusted:
        return Icons.shield;
    }
  }

  String _getBadgeText() {
    switch (type) {
      case TrustBadgeType.verified:
        return "Verified Seller";
      case TrustBadgeType.escrow:
        return "Escrow Protected";
      case TrustBadgeType.secure:
        return "Secure Payment";
      case TrustBadgeType.authentic:
        return "Authentic Product";
      case TrustBadgeType.trusted:
        return "Winga Trusted";
    }
  }

  Color _getBadgeColor() {
    switch (type) {
      case TrustBadgeType.verified:
        return verifiedColor; // Using Winga green
      case TrustBadgeType.escrow:
        return escrowColor; // Green
      case TrustBadgeType.secure:
        return secureColor; // Blue
      case TrustBadgeType.authentic:
        return authenticColor; // Orange
      case TrustBadgeType.trusted:
        return trustedColor; // Using Winga green
    }
  }
}

// A larger, more prominent version of the trust badge for key screens
class PromotedTrustBadge extends StatelessWidget {
  const PromotedTrustBadge({
    super.key,
    required this.type,
    this.showDescription = true,
  });

  final TrustBadgeType type;
  final bool showDescription;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: spacingMd,
        vertical: spacingSm,
      ),
      decoration: BoxDecoration(
        color: _getBadgeColor().withAlpha(26), // ~10% opacity
        borderRadius: BorderRadius.circular(defaultBorderRadious),
        border: Border.all(
          color: _getBadgeColor().withAlpha(77), // ~30% opacity
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getBadgeColor().withAlpha(51), // ~20% opacity
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                _getBadgeIcon(),
                color: _getBadgeColor(),
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: spacingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getBadgeText(),
                  style: TextStyle(
                    color: _getBadgeColor(),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (showDescription)
                  Text(
                    _getBadgeDescription(),
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyMedium!.color,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getBadgeIcon() {
    switch (type) {
      case TrustBadgeType.verified:
        return Icons.verified_user;
      case TrustBadgeType.escrow:
        return Icons.account_balance_wallet;
      case TrustBadgeType.secure:
        return Icons.lock;
      case TrustBadgeType.authentic:
        return Icons.check_circle;
      case TrustBadgeType.trusted:
        return Icons.shield;
    }
  }

  String _getBadgeText() {
    switch (type) {
      case TrustBadgeType.verified:
        return "Verified Seller";
      case TrustBadgeType.escrow:
        return "Escrow Protected";
      case TrustBadgeType.secure:
        return "Secure Payment";
      case TrustBadgeType.authentic:
        return "Authentic Product";
      case TrustBadgeType.trusted:
        return "Winga Trusted";
    }
  }

  String _getBadgeDescription() {
    switch (type) {
      case TrustBadgeType.verified:
        return "This seller has been verified by Winga";
      case TrustBadgeType.escrow:
        return "Your payment is held securely until you receive your order";
      case TrustBadgeType.secure:
        return "Your payment information is encrypted and secure";
      case TrustBadgeType.authentic:
        return "This product has been verified as authentic";
      case TrustBadgeType.trusted:
        return "This product meets Winga's quality standards";
    }
  }

  Color _getBadgeColor() {
    switch (type) {
      case TrustBadgeType.verified:
        return verifiedColor; // Using Winga green
      case TrustBadgeType.escrow:
        return escrowColor; // Green
      case TrustBadgeType.secure:
        return secureColor; // Blue
      case TrustBadgeType.authentic:
        return authenticColor; // Orange
      case TrustBadgeType.trusted:
        return trustedColor; // Using Winga green
    }
  }
}
