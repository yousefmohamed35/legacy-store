// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `en`
  String get locale {
    return Intl.message(
      'en',
      name: 'locale',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get thisFieldIsRequired {
    return Intl.message(
      'This field is required',
      name: 'thisFieldIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message(
      'Search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message(
      'View all',
      name: 'viewAll',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message(
      'Categories',
      name: 'categories',
      desc: '',
      args: [],
    );
  }

  /// `Our products`
  String get ourProducts {
    return Intl.message(
      'Our products',
      name: 'ourProducts',
      desc: '',
      args: [],
    );
  }

  /// `Discover more`
  String get discoverMore {
    return Intl.message(
      'Discover more',
      name: 'discoverMore',
      desc: '',
      args: [],
    );
  }

  /// `Sub categories`
  String get subCategories {
    return Intl.message(
      'Sub categories',
      name: 'subCategories',
      desc: '',
      args: [],
    );
  }

  /// `Quantity`
  String get quantity {
    return Intl.message(
      'Quantity',
      name: 'quantity',
      desc: '',
      args: [],
    );
  }

  /// `More`
  String get more {
    return Intl.message(
      'More',
      name: 'more',
      desc: '',
      args: [],
    );
  }

  /// `Less`
  String get less {
    return Intl.message(
      'Less',
      name: 'less',
      desc: '',
      args: [],
    );
  }

  /// `Product details`
  String get productDetails {
    return Intl.message(
      'Product details',
      name: 'productDetails',
      desc: '',
      args: [],
    );
  }

  /// `Add Cart`
  String get addToCart {
    return Intl.message(
      'Add Cart',
      name: 'addToCart',
      desc: '',
      args: [],
    );
  }

  /// `Checkout`
  String get checkout {
    return Intl.message(
      'Checkout',
      name: 'checkout',
      desc: '',
      args: [],
    );
  }

  /// `Cart`
  String get cart {
    return Intl.message(
      'Cart',
      name: 'cart',
      desc: '',
      args: [],
    );
  }

  /// `Discount code`
  String get discountCode {
    return Intl.message(
      'Discount code',
      name: 'discountCode',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get apply {
    return Intl.message(
      'Apply',
      name: 'apply',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get amount {
    return Intl.message(
      'Amount',
      name: 'amount',
      desc: '',
      args: [],
    );
  }

  /// `Shipping`
  String get shipping {
    return Intl.message(
      'Shipping',
      name: 'shipping',
      desc: '',
      args: [],
    );
  }

  /// `Total amount`
  String get totalAmount {
    return Intl.message(
      'Total amount',
      name: 'totalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Discount`
  String get discount {
    return Intl.message(
      'Discount',
      name: 'discount',
      desc: '',
      args: [],
    );
  }

  /// `User information`
  String get userInfo {
    return Intl.message(
      'User information',
      name: 'userInfo',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get addressInfo {
    return Intl.message(
      'Address',
      name: 'addressInfo',
      desc: '',
      args: [],
    );
  }

  /// `Payment`
  String get paymentInfo {
    return Intl.message(
      'Payment',
      name: 'paymentInfo',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get fullName {
    return Intl.message(
      'Full name',
      name: 'fullName',
      desc: '',
      args: [],
    );
  }

  /// `Enter full name`
  String get enterFullName {
    return Intl.message(
      'Enter full name',
      name: 'enterFullName',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Enter email`
  String get enterEmail {
    return Intl.message(
      'Enter email',
      name: 'enterEmail',
      desc: '',
      args: [],
    );
  }

  /// `Phone number 1`
  String get phoneNumber1 {
    return Intl.message(
      'Phone number 1',
      name: 'phoneNumber1',
      desc: '',
      args: [],
    );
  }

  /// `Enter phone number 1`
  String get enterPhoneNumber1 {
    return Intl.message(
      'Enter phone number 1',
      name: 'enterPhoneNumber1',
      desc: '',
      args: [],
    );
  }

  /// `Phone number 2`
  String get phoneNumber2 {
    return Intl.message(
      'Phone number 2',
      name: 'phoneNumber2',
      desc: '',
      args: [],
    );
  }

  /// `Enter phone number 2`
  String get enterPhoneNumber2 {
    return Intl.message(
      'Enter phone number 2',
      name: 'enterPhoneNumber2',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message(
      'Address',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `Enter address`
  String get enterAddress {
    return Intl.message(
      'Enter address',
      name: 'enterAddress',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get city {
    return Intl.message(
      'City',
      name: 'city',
      desc: '',
      args: [],
    );
  }

  /// `Choose city`
  String get chooseCity {
    return Intl.message(
      'Choose city',
      name: 'chooseCity',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message(
      'Country',
      name: 'country',
      desc: '',
      args: [],
    );
  }

  /// `Choose country`
  String get chooseCountry {
    return Intl.message(
      'Choose country',
      name: 'chooseCountry',
      desc: '',
      args: [],
    );
  }

  /// `State`
  String get state {
    return Intl.message(
      'State',
      name: 'state',
      desc: '',
      args: [],
    );
  }

  /// `Choose  state`
  String get chooseState {
    return Intl.message(
      'Choose  state',
      name: 'chooseState',
      desc: '',
      args: [],
    );
  }

  /// `Payment method`
  String get paymentMethod {
    return Intl.message(
      'Payment method',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `The email address you have entered is invalid`
  String get emailValidation {
    return Intl.message(
      'The email address you have entered is invalid',
      name: 'emailValidation',
      desc: '',
      args: [],
    );
  }

  /// `The number you have entered is invalid`
  String get mobileNumberValidation {
    return Intl.message(
      'The number you have entered is invalid',
      name: 'mobileNumberValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please select your payment method`
  String get pleaseSelectYourPaymentMethod {
    return Intl.message(
      'Please select your payment method',
      name: 'pleaseSelectYourPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Cash`
  String get cash {
    return Intl.message(
      'Cash',
      name: 'cash',
      desc: '',
      args: [],
    );
  }

  /// `Credit card`
  String get creditCard {
    return Intl.message(
      'Credit card',
      name: 'creditCard',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `App settings`
  String get appSettings {
    return Intl.message(
      'App settings',
      name: 'appSettings',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message(
      'Language',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `Change language`
  String get changeLanguage {
    return Intl.message(
      'Change language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Ops, an error occurred`
  String get opsAnErrorOccurred {
    return Intl.message(
      'Ops, an error occurred',
      name: 'opsAnErrorOccurred',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong, please try again later`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong, please try again later',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Service unavailable, please try again later.`
  String get serviceError {
    return Intl.message(
      'Service unavailable, please try again later.',
      name: 'serviceError',
      desc: '',
      args: [],
    );
  }

  /// `You don't have the adequate permissions to view this.`
  String get forbiddenAccessError {
    return Intl.message(
      'You don\'t have the adequate permissions to view this.',
      name: 'forbiddenAccessError',
      desc: '',
      args: [],
    );
  }

  /// `This content is unavailable currently, please try again later`
  String get contentError {
    return Intl.message(
      'This content is unavailable currently, please try again later',
      name: 'contentError',
      desc: '',
      args: [],
    );
  }

  /// `Please check your internet connection`
  String get internetError {
    return Intl.message(
      'Please check your internet connection',
      name: 'internetError',
      desc: '',
      args: [],
    );
  }

  /// `Please specify all required attributes`
  String get allRequiredAttribute {
    return Intl.message(
      'Please specify all required attributes',
      name: 'allRequiredAttribute',
      desc: '',
      args: [],
    );
  }

  /// `Product added to cart successfully`
  String get productAddedToCart {
    return Intl.message(
      'Product added to cart successfully',
      name: 'productAddedToCart',
      desc: '',
      args: [],
    );
  }

  /// `Product removed from cart successfully`
  String get productRemovedFromCart {
    return Intl.message(
      'Product removed from cart successfully',
      name: 'productRemovedFromCart',
      desc: '',
      args: [],
    );
  }

  /// `Product updated in cart successfully`
  String get productUpdatedInCart {
    return Intl.message(
      'Product updated in cart successfully',
      name: 'productUpdatedInCart',
      desc: '',
      args: [],
    );
  }

  /// `Product not found in cart`
  String get productNotFoundInCart {
    return Intl.message(
      'Product not found in cart',
      name: 'productNotFoundInCart',
      desc: '',
      args: [],
    );
  }

  /// `Related products`
  String get relatedProduct {
    return Intl.message(
      'Related products',
      name: 'relatedProduct',
      desc: '',
      args: [],
    );
  }

  /// ` About the store`
  String get aboutStore {
    return Intl.message(
      ' About the store',
      name: 'aboutStore',
      desc: '',
      args: [],
    );
  }

  /// `Contact info`
  String get contactInfo {
    return Intl.message(
      'Contact info',
      name: 'contactInfo',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get phone {
    return Intl.message(
      'Phone',
      name: 'phone',
      desc: '',
      args: [],
    );
  }

  /// `Contact us`
  String get contactUs {
    return Intl.message(
      'Contact us',
      name: 'contactUs',
      desc: '',
      args: [],
    );
  }

  /// `Follow us`
  String get followUs {
    return Intl.message(
      'Follow us',
      name: 'followUs',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe now`
  String get subscripNow {
    return Intl.message(
      'Subscribe now',
      name: 'subscripNow',
      desc: '',
      args: [],
    );
  }

  /// `Message us and we will get back to you as soon as possible`
  String get messageUs {
    return Intl.message(
      'Message us and we will get back to you as soon as possible',
      name: 'messageUs',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get message {
    return Intl.message(
      'Message',
      name: 'message',
      desc: '',
      args: [],
    );
  }

  /// `Enter your message`
  String get enterYourMessage {
    return Intl.message(
      'Enter your message',
      name: 'enterYourMessage',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for contacting us! We will be in touch soon.`
  String get thankYouForContactingUs {
    return Intl.message(
      'Thank you for contacting us! We will be in touch soon.',
      name: 'thankYouForContactingUs',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get loading {
    return Intl.message(
      'Loading...',
      name: 'loading',
      desc: '',
      args: [],
    );
  }

  /// `Subscription`
  String get subscription {
    return Intl.message(
      'Subscription',
      name: 'subscription',
      desc: '',
      args: [],
    );
  }

  /// `You can subscribe to our newsletter to get the latest updates and special offers.`
  String get youCanSubscribeToOurNewsletter {
    return Intl.message(
      'You can subscribe to our newsletter to get the latest updates and special offers.',
      name: 'youCanSubscribeToOurNewsletter',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully subscribed to our newsletter`
  String get youHaveSuccessfullySubscribed {
    return Intl.message(
      'You have successfully subscribed to our newsletter',
      name: 'youHaveSuccessfullySubscribed',
      desc: '',
      args: [],
    );
  }

  /// `The discount code you entered is invalid`
  String get yourCouponCodeIsInvalid {
    return Intl.message(
      'The discount code you entered is invalid',
      name: 'yourCouponCodeIsInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The discount code has been applied successfully`
  String get yourCouponCodeAppliedSuccessfully {
    return Intl.message(
      'The discount code has been applied successfully',
      name: 'yourCouponCodeAppliedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Order`
  String get order {
    return Intl.message(
      'Order',
      name: 'order',
      desc: '',
      args: [],
    );
  }

  /// `Order number`
  String get orderNumber {
    return Intl.message(
      'Order number',
      name: 'orderNumber',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get date {
    return Intl.message(
      'Date',
      name: 'date',
      desc: '',
      args: [],
    );
  }

  /// `Customer information`
  String get customerInfo {
    return Intl.message(
      'Customer information',
      name: 'customerInfo',
      desc: '',
      args: [],
    );
  }

  /// `Order details`
  String get orderDetails {
    return Intl.message(
      'Order details',
      name: 'orderDetails',
      desc: '',
      args: [],
    );
  }

  /// `Payment details`
  String get paymentDetails {
    return Intl.message(
      'Payment details',
      name: 'paymentDetails',
      desc: '',
      args: [],
    );
  }

  /// `Payment status`
  String get paymentStatus {
    return Intl.message(
      'Payment status',
      name: 'paymentStatus',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for shopping with us!`
  String get thanksforShoppingWithus {
    return Intl.message(
      'Thank you for shopping with us!',
      name: 'thanksforShoppingWithus',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message(
      'Done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message(
      'Name',
      name: 'name',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message(
      'Price',
      name: 'price',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
