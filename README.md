# SpeedzCode

A Flutter project that uses the SpeedzCode architecture to create a fast and scalable application. It includes a simple example of how to use the architecture to create a login screen and a home screen.

## Getting Started

This project is a starting point for a Flutter application.

## Folder Structures

```
assets
│
lib
├── core
│ ├── configurations // API Configuration
│ ├── di // Dependency injection (datasource,repository,usecase,cubit )
│ ├── resource // AppAsset and AppString
│ ├── router // Navigation and route management
│ ├── theme // Styling and themes
│ ├── utils // Helper functions (formatting, validators, etc.)
│ └── values // App constants (ConstKeys, colors, SDimension , SSpacing etc.)
│
├── features // Main folder for app features
│ ├── feature1 // Each feature gets its own folder
│ │ ├── data // backend logic implementation
│ │ │ ├── model // Data models response (*Model)
│ │ │ ├── repository // repository implementation (*Rpl)
│ │ │ └── source // Data source management (*Ds , *Rds , *Lds)
│ │ ├── domain // Independent layer
│ │ │ ├── entity // data used in presentation layer (*Entity, *Param , *Arg)
│ │ │ ├── repository // abstract class (Rp)
│ │ │ └── usecase // usecase (*Uc)
│ │ └── presentation // UI and STATE
│ │   ├── cubit // module app logic
│ │   ├── pages // Screen UI (*Page with provider and *View)
│ │   └── widgets // Ui component for the module
│ └── main.dart // App entry point
│
test
```

# API implementation Guide

Coming soon

# BottomNavBar -- keep in mind

    bottomNavigationBar: Container(
          width: double.infinity,
          padding: SSpacing.bottomNavBarPadding(context),
    )

# Widget Guide

- AnyNetwork image use : ImagePreviewCard(uri:"")
- validation : SValidator
- dateTime : SDateTimeUtil
- loading : CentralLoading

# logarte
- Wrap any widget with to enable magic tap for the api response ( 10 tap that widget to see network calls and logs )

- import 'package:logarte/logarte.dart';
- import 'utils/logarte_util.dart';

- Example :
LogarteMagicalTap(
logarte: logarte,
child: Widget(),
)

# Bloc Guide

  - Avoid using BlocConsumer Widget , use MultiBlocListener instead
  - Wrap BlocBuilder to only widget that reacts to the state change instead of wrapping full widget
  - Use BlocProvider.value() in the BottomSheet of the page if need to use already provided bloc

# Go router navigation guide
    context.pushNamed(AppRoutes.moduleRoute); // without arguments
    context.pushNamed(AppRoutes.moduleRoute, arguments: PageNameArg(fromRoute: PageNameFromRoute.routeName).toMap()); // with arguments



# Arguments

    enum PageNameFromRoute { possible ,routeName }

    class PageNameArg {
    final PageNameFromRoute fromRoute;
    const PageNameArg({required this.fromRoute});

    Map<String, String> toMap() {
      return {'fromRoute': fromRoute.toString()};
    }

    factory PageNameArg.fromMap(Map<String, String> json) {
      return PageNameArg(
        fromRoute: PageNameFromRoute.values.firstWhere(
          (e) => e.toString() == (json['fromRoute']),
          orElse: () => PageNameFromRoute.routeName,
        ),
      );
    }

}

# Necessary command

- All the necessary commands are available in Makefile

# Change logo

    change logo.png from
    - assets/logo/dev
    - assets/logo/stg
    - assets/logo/prod

    and run
    - make flavor_icons
    - make flavor_splash


## Git guide:
### Commit message template :
- fix: Resolved a bug or issue.
- add: Introduced a new feature, functionality, or file.
- enhanced: Improved existing functionality.
- refactor: Restructured code for maintainability or performance (no new features).
- docs: Updated or added documentation related to code changes.
- test: Introduced new unit or integration tests.
- chore: Housekeeping tasks like dependency updates or code formatting.
- feat: Introduced an entirely new feature (often used with conventional commits).
- Revert: Undid a previous commit. wip: Marked ongoing work not ready for review.

### Git branch names

    Create branch names with this convention....
    feature/<feature_name>/<action_or_detail>
#

    Action: Use verbs like add, update, fix, refactor. (e.g., add_login_validation, update_user_profile_ui, fix_chat_notification_bug).
#

    Detail: Use descriptive nouns or phrases for specific functionalities or improvements within the feature. (e.g., login_with_google, user_profile_avatar_upload, chat_message_formatting).
#
    Examples :
    feature/login/add_email_validation
    feature/user_profile/update_ui_design
    feature/chat/fix_message_delivery_issue
    feature/onboarding/implement_social_login

