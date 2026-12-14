import 'package:finalproject/model/cart_item_model.dart';
import 'package:finalproject/model/feature_model.dart';
import 'package:finalproject/model/product_model.dart';
import 'package:finalproject/model/profile/user_model.dart';
import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:flutter/material.dart';

class AppVariables {
  static final TextEditingController searchController = TextEditingController();
  static String selectedCategory = AppAssets.allCategory;

  static final ValueNotifier<int> selectedNavIndex = ValueNotifier<int>(0);
  static final ValueNotifier<List<CartItemModel>> cartItems =
  ValueNotifier<List<CartItemModel>>([]);
  static final ValueNotifier<List<ProductModel>> wishlistItems =
  ValueNotifier<List<ProductModel>>([]);

  static final ValueNotifier<UserModel?> currentUser = ValueNotifier<UserModel?>(
    const UserModel(
      name: 'Yousef Elghazalawy',
      email: 'yousef@example.com',
    ),
  );

  static List<ProductModel> products = [
    ProductModel(
      name: 'Wireless Earbuds',
      supplier: 'SoundMax',
      price: 49.99,
      rating: 4.5,
      category: AppAssets.electronicsCategory,
      image: AppAssets.earbudsImage,
      description:
      'Experience crystal-clear sound with long-lasting battery. '
          'Perfect for music, calls and more.',
      features: [
        FeatureModel(icon: AppIcons.featureBattery, text: 'Up to 30h'),
        FeatureModel(icon: AppIcons.featureBluetooth, text: 'Bluetooth 5.3'),
        FeatureModel(icon: AppIcons.featureLightweight, text: 'Lightweight'),
      ],
    ),
    ProductModel(
      name: 'Smart Watch',
      supplier: 'TimeFit',
      price: 79.99,
      rating: 4.6,
      category: AppAssets.electronicsCategory,
      image: AppAssets.watchImage,
      description:
      'Track your steps, heart rate and sleep with a bright AMOLED '
          'display. Notifications from your phone and a battery that lasts '
          'up to 7 days.',
      features: [
        FeatureModel(icon: AppIcons.featureBattery, text: '7 days battery'),
        FeatureModel(icon: AppIcons.featureWater, text: 'Water resistant'),
        FeatureModel(icon: AppIcons.featureHeart, text: 'Heart rate'),
      ],
    ),
    ProductModel(
      name: 'Travel Backpack',
      supplier: 'TrailGo',
      price: 39.99,
      rating: 4.4,
      category: AppAssets.clothesCategory,
      image: AppAssets.backpackImage,
      description:
      'A lightweight backpack with a padded laptop compartment, '
          'multiple pockets and comfortable adjustable straps for daily '
          'commutes and weekend trips.',
      features: [
        FeatureModel(icon: AppIcons.featureWater, text: 'Water resistant'),
        FeatureModel(icon: AppIcons.featureLaptop, text: 'Laptop pocket'),
        FeatureModel(icon: AppIcons.featureLightweight, text: 'Lightweight'),
      ],
    ),
    ProductModel(
      name: 'Running Shoes',
      supplier: 'SprintX',
      price: 59.99,
      rating: 4.7,
      category: AppAssets.clothesCategory,
      image: AppAssets.shoesImage,
      description:
      'Breathable mesh running shoes with a cushioned sole and non-slip '
          'grip. Designed to keep your feet light and supported on every run.',
      features: [
        FeatureModel(icon: AppIcons.featureBreathable, text: 'Breathable'),
        FeatureModel(icon: AppIcons.featureCushion, text: 'Cushioned'),
        FeatureModel(icon: AppIcons.featureGrip, text: 'Non-slip'),
      ],
    ),
    ProductModel(
      name: 'Desk Lamp',
      supplier: 'BrightHome',
      price: 24.99,
      rating: 4.3,
      category: AppAssets.homeCategory,
      image: AppAssets.lampImage,
      description:
      'A modern LED desk lamp with three brightness levels and an '
          'adjustable arm. Eye-friendly light that is perfect for studying '
          'and working late.',
      features: [
        FeatureModel(icon: AppIcons.featureBrightness, text: '3 brightness levels'),
        FeatureModel(icon: AppIcons.featureArm, text: 'Adjustable arm'),
        FeatureModel(icon: AppIcons.featureEye, text: 'Eye-friendly'),
      ],
    ),
    ProductModel(
      name: 'Coffee Maker',
      supplier: 'BrewMaster',
      price: 89.99,
      rating: 4.8,
      category: AppAssets.homeCategory,
      image: AppAssets.coffeeImage,
      description:
      'Brew a fresh pot in minutes with this programmable coffee maker. '
          'Features a reusable filter, a keep-warm plate and a 1.2 liter '
          'glass carafe.',
      features: [
        FeatureModel(icon: AppIcons.featureCup, text: '1.2L carafe'),
        FeatureModel(icon: AppIcons.featureTimer, text: 'Programmable'),
        FeatureModel(icon: AppIcons.featureWarm, text: 'Keep warm'),
      ],
    ),
  ];
}
