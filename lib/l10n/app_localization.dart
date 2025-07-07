import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localization_en.dart';
import 'app_localization_ml.dart';
import 'app_localization_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ml'),
    Locale('ta')
  ];

  /// Hi, Welcome Back! 👋
  ///
  /// In en, this message translates to:
  /// **'Hi, Welcome Back! 👋'**
  String get welcome;

  /// Please Sign in to continue
  ///
  /// In en, this message translates to:
  /// **'Please Sign in to continue'**
  String get signInToContinue;

  /// E-mail
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get email;

  /// Enter your email
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// Password
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Enter your password
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// Sign In
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// Fill all the fields
  ///
  /// In en, this message translates to:
  /// **'Fill all the fields'**
  String get fillAllTheFields;

  /// No internet connection
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternetConnection;

  /// Cash In Hand
  ///
  /// In en, this message translates to:
  /// **'Cash In Hand'**
  String get cashInHand;

  /// Overall Cash-In-Hand
  ///
  /// In en, this message translates to:
  /// **'Overall Cash-In-Hand'**
  String get overallCashInHand;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// Shift
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get shift;

  /// Select Month
  ///
  /// In en, this message translates to:
  /// **'Select Month'**
  String get selectMonth;

  /// By Store
  ///
  /// In en, this message translates to:
  /// **'By Store'**
  String get byStore;

  /// something went wrong
  ///
  /// In en, this message translates to:
  /// **'something went wrong'**
  String get somethingWentWrong;

  /// Store ID
  ///
  /// In en, this message translates to:
  /// **'Store ID'**
  String get storeID;

  /// Location
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// Phone Number
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// Payment details
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get paymentDetails;

  /// Cash In Hand on
  ///
  /// In en, this message translates to:
  /// **'Cash In Hand on'**
  String get cashInHandOn;

  /// Total
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// Add Employee
  ///
  /// In en, this message translates to:
  /// **'Add Employee'**
  String get addEmployee;

  /// Please Add Employee Account
  ///
  /// In en, this message translates to:
  /// **'Please Add Employee Account'**
  String get pleaseAddEmployeeAccount;

  /// Name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Enter name
  ///
  /// In en, this message translates to:
  /// **'Enter name'**
  String get enterName;

  /// enter valid name
  ///
  /// In en, this message translates to:
  /// **'enter valid name'**
  String get enterValidName;

  /// Employee Id
  ///
  /// In en, this message translates to:
  /// **'Employee Id'**
  String get employeeId;

  /// Enter id
  ///
  /// In en, this message translates to:
  /// **'Enter id'**
  String get enterId;

  /// Upload Profile Picture
  ///
  /// In en, this message translates to:
  /// **'enter valid employee id'**
  String get enterValidEmployeeId;

  /// Enter email
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get enterEmail;

  /// enter valid email
  ///
  /// In en, this message translates to:
  /// **'enter valid email'**
  String get enterValidEmail;

  /// Enter phone number
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterPhoneNumber;

  /// Error
  ///
  /// In en, this message translates to:
  /// **'Enter valid phone number'**
  String get enterValidPhoneNumber;

  /// Profile Picture
  ///
  /// In en, this message translates to:
  /// **'Profile Picture'**
  String get profilePicture;

  /// Select Image From
  ///
  /// In en, this message translates to:
  /// **'Select Image From'**
  String get selectImageFrom;

  /// Image Selected
  ///
  /// In en, this message translates to:
  /// **'Image Selected'**
  String get imageSelected;

  /// No description provided for @uploadProfilePicture.
  ///
  /// In en, this message translates to:
  /// **'Upload Profile Picture'**
  String get uploadProfilePicture;

  /// Enter password
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get enterPassword;

  /// enter valid password
  ///
  /// In en, this message translates to:
  /// **'enter valid password'**
  String get enterValidPassword;

  /// Confirm Password
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// Enter confirm password
  ///
  /// In en, this message translates to:
  /// **'Enter confirm password'**
  String get enterConfirmPassword;

  /// Address
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// Enter address
  ///
  /// In en, this message translates to:
  /// **'Enter address'**
  String get enterAddress;

  /// enter valid address
  ///
  /// In en, this message translates to:
  /// **'enter valid address'**
  String get enterValidAddress;

  /// Line Sales
  ///
  /// In en, this message translates to:
  /// **'Line Sales'**
  String get lineSales;

  /// Counter Sales
  ///
  /// In en, this message translates to:
  /// **'Counter Sales'**
  String get counterSales;

  /// Load
  ///
  /// In en, this message translates to:
  /// **'Assign user'**
  String get assignUser;

  /// Submit
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// Passwords didn't match
  ///
  /// In en, this message translates to:
  /// **'Passwords didn\'t match'**
  String get passwordsDidNtMatch;

  /// Assign the employee
  ///
  /// In en, this message translates to:
  /// **'Assign the employee'**
  String get assignTheEmployee;

  /// Delete Employee
  ///
  /// In en, this message translates to:
  /// **'Delete Employee'**
  String get deleteEmployee;

  /// Delete
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Success
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// Employee deleted
  ///
  /// In en, this message translates to:
  /// **'Employee deleted'**
  String get employeeDeleted;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// employee not deleted
  ///
  /// In en, this message translates to:
  /// **'employee not deleted'**
  String get employeeNotDeleted;

  /// Are you sure you want to delete employee
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete employee'**
  String get areYouSureYouWantToDeleteEmployee;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Close
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Employee data modified
  ///
  /// In en, this message translates to:
  /// **'Employee data modified'**
  String get employeeDataModified;

  /// Update Employee
  ///
  /// In en, this message translates to:
  /// **'Update Employee'**
  String get updateEmployee;

  /// Update
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// Search Employees
  ///
  /// In en, this message translates to:
  /// **'Search Employees'**
  String get searchEmployees;

  /// OutStanding balance
  ///
  /// In en, this message translates to:
  /// **'OutStanding balance'**
  String get outStandingBalance;

  /// No description provided for @load.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get load;

  /// Remaining Products
  ///
  /// In en, this message translates to:
  /// **'Remaining Products'**
  String get remainingProducts;

  /// Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Recently Added Employee Account
  ///
  /// In en, this message translates to:
  /// **'Recently Added Employee Account'**
  String get recentlyAddedEmployeeAccount;

  /// Outlet Details
  ///
  /// In en, this message translates to:
  /// **'Outlet Details'**
  String get outletDetails;

  /// Product Details
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetails;

  /// Add Employees
  ///
  /// In en, this message translates to:
  /// **'Add Employees'**
  String get addEmployees;

  /// Billing
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get billing;

  /// Purchased products
  ///
  /// In en, this message translates to:
  /// **'Purchased products'**
  String get purchasedProducts;

  /// Hi
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hi;

  /// Dashboard
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// Add Outlet
  ///
  /// In en, this message translates to:
  /// **'Add Outlet'**
  String get addOutlet;

  /// Store Name
  ///
  /// In en, this message translates to:
  /// **'Store Name'**
  String get storeName;

  /// Enter Here
  ///
  /// In en, this message translates to:
  /// **'Enter Here'**
  String get enterHere;

  /// Outlet not created
  ///
  /// In en, this message translates to:
  /// **'Outlet not created'**
  String get outletNotCreated;

  /// New Outlet
  ///
  /// In en, this message translates to:
  /// **'New Outlet'**
  String get newOutlet;

  /// Added
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get added;

  /// Outlets
  ///
  /// In en, this message translates to:
  /// **'Outlets'**
  String get outlets;

  /// Search Outlet Name
  ///
  /// In en, this message translates to:
  /// **'Search Outlet Name'**
  String get searchOutletName;

  /// Outlet not deleted
  ///
  /// In en, this message translates to:
  /// **'Outlet not deleted'**
  String get outletNotDeleted;

  /// Delete Store
  ///
  /// In en, this message translates to:
  /// **'Delete Store'**
  String get deleteStore;

  /// Update Outlet
  ///
  /// In en, this message translates to:
  /// **'Update Outlet'**
  String get updateOutlet;

  /// Outlet not updated
  ///
  /// In en, this message translates to:
  /// **'Outlet not updated'**
  String get outletNotUpdated;

  /// Updated
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updated;

  /// Overall Outstanding
  ///
  /// In en, this message translates to:
  /// **'Overall Outstanding'**
  String get overallOutstanding;

  /// Outstanding Balance on
  ///
  /// In en, this message translates to:
  /// **'Outstanding Balance on'**
  String get outstandingBalanceOn;

  /// Remaining
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// Product not added
  ///
  /// In en, this message translates to:
  /// **'Product not added'**
  String get productNotAdded;

  /// Wrong Password
  ///
  /// In en, this message translates to:
  /// **'Wrong Password'**
  String get wrongPassword;

  /// Pick atleast one product
  ///
  /// In en, this message translates to:
  /// **'Pick atleast one product'**
  String get pickAtLeastOneProduct;

  /// New Product
  ///
  /// In en, this message translates to:
  /// **'New Product'**
  String get newProduct;

  /// Continue
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLang;

  /// Purchased details
  ///
  /// In en, this message translates to:
  /// **'Purchased details'**
  String get purchasedDetails;

  /// Date
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// Bill Amount
  ///
  /// In en, this message translates to:
  /// **'Bill Amount'**
  String get billAmount;

  /// Cash Received
  ///
  /// In en, this message translates to:
  /// **'Cash Received'**
  String get cashReceived;

  /// Select Store
  ///
  /// In en, this message translates to:
  /// **'Select Store'**
  String get selectStore;

  /// Bill Total
  ///
  /// In en, this message translates to:
  /// **'Bill Total'**
  String get billTotal;

  /// Outstanding
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get outstanding;

  /// TOTAL
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get tOTAL;

  /// Add Product
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// Product Name
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productName;

  /// Product Category
  ///
  /// In en, this message translates to:
  /// **'Product Category'**
  String get productCategory;

  /// Price
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// Details
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// Products
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// Update Product
  ///
  /// In en, this message translates to:
  /// **'Update Product'**
  String get updateProduct;

  /// Change
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// Successful
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get successful;

  /// Successfully Assigned Products
  ///
  /// In en, this message translates to:
  /// **'Successfully Assigned Products'**
  String get successfullyAssignedProducts;

  /// Add Products
  ///
  /// In en, this message translates to:
  /// **'Add Products'**
  String get addProducts;

  /// Today’s Total
  ///
  /// In en, this message translates to:
  /// **'Today’s Total'**
  String get todaySTotal;

  /// TOTAL BILL
  ///
  /// In en, this message translates to:
  /// **'TOTAL BILL'**
  String get tOTALBILL;

  /// Update Payment
  ///
  /// In en, this message translates to:
  /// **'Update Payment'**
  String get updatePayment;

  /// Enter cash received
  ///
  /// In en, this message translates to:
  /// **'Enter cash received'**
  String get enterCashReceived;

  /// Received cash cannot be higher than total amount
  ///
  /// In en, this message translates to:
  /// **'Received cash cannot be higher than total amount'**
  String get receivedCashCannotBeHigherThanTotalAmount;

  /// Products List
  ///
  /// In en, this message translates to:
  /// **'Products List'**
  String get productsList;

  /// Next
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Successfully Payment
  ///
  /// In en, this message translates to:
  /// **'Successfully Payment'**
  String get successfullyPayment;

  /// Change Language
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ml', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ml':
      return AppLocalizationsMl();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
