# Onboarding Feature - Architecture Documentation

## Overview
The onboarding feature is built using **Riverpod state management** with a clean architecture pattern following the **Model-View-Controller** structure.

## Architecture

```
lib/features/auth/
├── model/
│   └── onboarding_model.dart          # Data model for onboarding pages
├── state/
│   └── onboarding_state.dart          # State class for onboarding
├── repository/
│   └── onboarding_repository.dart     # Data source for onboarding pages
├── controller/
│   └── onboarding_controller.dart     # Business logic & state management
├── view/
│   └── onboarding_screen.dart         # UI screen (ConsumerWidget)
└── widget/
    ├── onboarding_page_widget.dart    # Individual page widget
    └── page_indicator_widget.dart     # Page indicator dots
```

## Components

### 1. Model (`onboarding_model.dart`)
**Purpose**: Defines the data structure for an onboarding page.

```dart
class OnboardingPageModel {
  final String title;
  final String description;
  final IconData icon;
  final Color? iconColor;
  final Color? backgroundColor;
}
```

**Features**:
- Immutable data class
- `copyWith` method for updates
- Equality operators for comparison

### 2. State (`onboarding_state.dart`)
**Purpose**: Represents the current state of the onboarding screen.

```dart
class OnboardingState {
  final int currentPage;
  final List<OnboardingPageModel> pages;
  final bool isLastPage;
  final bool isLoading;
}
```

**State Properties**:
- `currentPage`: Current page index (0-based)
- `pages`: List of all onboarding pages
- `isLastPage`: Whether user is on the last page
- `isLoading`: Loading state for navigation

### 3. Repository (`onboarding_repository.dart`)
**Purpose**: Provides onboarding data (could be from API, local storage, etc.)

**Methods**:
- `getOnboardingPages()`: Returns list of onboarding pages
- `getPageCount()`: Returns total number of pages
- `isLastPage(int)`: Checks if given page is the last one

**Current Implementation**: Static data from `AppStrings`
**Future Enhancement**: Could fetch from API or local database

### 4. Controller (`onboarding_controller.dart`)
**Purpose**: Manages business logic and state updates.

**Key Methods**:
- `initialize()`: Sets up initial state
- `onPageChanged(int)`: Updates state when page changes
- `nextPage()`: Navigates to next page
- `previousPage()`: Navigates to previous page
- `skipToEnd()`: Jumps to last page
- `completeOnboarding(BuildContext)`: Finishes onboarding flow

**Providers**:
```dart
// Main controller provider
final onboardingControllerProvider = 
    StateNotifierProvider.autoDispose<OnboardingController, OnboardingState>

// Page controller provider
final pageControllerProvider = 
    Provider.autoDispose<PageController>
```

### 5. View (`onboarding_screen.dart`)
**Purpose**: UI layer that displays the onboarding flow.

**Type**: `ConsumerWidget` (Riverpod)

**Features**:
- Watches state changes via `ref.watch()`
- Accesses controller methods via `ref.read()`
- Fully responsive design
- Handles loading states
- Auto-disposes resources

**UI Structure**:
```
Scaffold
└── SafeArea
    └── Column
        ├── PageView (Expanded)
        ├── PageIndicatorWidget
        └── Action Buttons (Padding)
            ├── Next/Get Started Button
            └── Skip Button (if not last page)
```

### 6. Widgets

#### `onboarding_page_widget.dart`
- Displays individual onboarding page
- Responsive icon and text sizing
- Centered layout with max width constraint

#### `page_indicator_widget.dart`
- Shows current page position
- Animated transitions
- Responsive sizing

## State Management Flow

```
User Action → Controller Method → State Update → UI Rebuild
```

### Example Flow: Next Button Pressed

1. User taps "Next" button
2. `controller.nextPage()` is called
3. PageController animates to next page
4. `onPageChanged()` callback fires
5. Controller updates state with new page index
6. State notifier notifies listeners
7. UI rebuilds with new state
8. Page indicator updates
9. Button text changes if last page

## Riverpod Benefits

### 1. **Automatic Disposal**
```dart
StateNotifierProvider.autoDispose // Auto-cleans up resources
```

### 2. **Testability**
Easy to test by overriding providers:
```dart
ProviderScope(
  overrides: [
    onboardingControllerProvider.overrideWith((ref) => MockController()),
  ],
  child: OnboardingScreen(),
)
```

### 3. **Type Safety**
Compile-time safety with strongly typed providers

### 4. **Performance**
Only rebuilds widgets that watch changed state

### 5. **Separation of Concerns**
Clear separation between UI, logic, and data

## Responsive Design

All components are fully responsive:

### Breakpoints
- Mobile: < 600px
- Tablet: 600-900px
- Desktop: > 900px

### Responsive Elements
- Icon container size: 120px → 150px → 180px
- Icon size: 60px → 75px → 90px
- Page indicator: 8px → 10px → 12px
- Text sizes: Auto-scaled
- Spacing: Auto-scaled
- Max content width: Constrained on large screens

## Usage Example

### Basic Usage
```dart
// Navigate to onboarding
Navigator.pushNamed(context, '/onboarding');
```

### Accessing State in Other Widgets
```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingControllerProvider);
    
    return Text('Current page: ${state.currentPage}');
  }
}
```

### Calling Controller Methods
```dart
final controller = ref.read(onboardingControllerProvider.notifier);
controller.nextPage();
```

## Testing

### Unit Tests
```dart
test('should update current page', () {
  final controller = OnboardingController();
  controller.onPageChanged(1);
  
  expect(controller.state.currentPage, 1);
});
```

### Widget Tests
```dart
testWidgets('should show skip button on first page', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(home: OnboardingScreen()),
    ),
  );
  
  expect(find.text('Skip'), findsOneWidget);
});
```

## Future Enhancements

### 1. Persistence
Save onboarding completion status:
```dart
// In repository
Future<void> markOnboardingComplete() async {
  await SharedPreferences.getInstance()
    .then((prefs) => prefs.setBool('onboarding_complete', true));
}
```

### 2. Analytics
Track onboarding progress:
```dart
void onPageChanged(int page) {
  state = state.copyWith(currentPage: page);
  analytics.logEvent('onboarding_page_view', {'page': page});
}
```

### 3. Dynamic Content
Fetch onboarding pages from API:
```dart
Future<List<OnboardingPageModel>> fetchOnboardingPages() async {
  final response = await http.get('/api/onboarding');
  return parsePages(response.body);
}
```

### 4. Customization
Allow users to customize onboarding:
```dart
class OnboardingState {
  final OnboardingTheme theme;
  final bool showAnimations;
  // ...
}
```

## Best Practices

1. **Always use `ref.watch()` in build method** for reactive updates
2. **Use `ref.read()` for one-time actions** (button callbacks)
3. **Keep controllers focused** on business logic only
4. **Use repository pattern** for data access
5. **Make widgets stateless** when using Riverpod
6. **Use `autoDispose`** to prevent memory leaks
7. **Test controllers independently** from UI
8. **Keep state immutable** using `copyWith`

## Common Patterns

### Pattern 1: Conditional UI Based on State
```dart
if (state.isLastPage)
  Text('Get Started')
else
  Text('Next')
```

### Pattern 2: Loading States
```dart
CustomButton(
  onPressed: state.isLoading ? null : () => controller.action(),
  isLoading: state.isLoading,
)
```

### Pattern 3: Computed Properties
```dart
bool get canGoNext => !state.isLastPage && !state.isLoading;
```

## Troubleshooting

### Issue: State not updating
**Solution**: Ensure you're using `ref.watch()` not `ref.read()` in build

### Issue: Memory leaks
**Solution**: Use `autoDispose` modifier on providers

### Issue: PageController disposed error
**Solution**: Controller manages PageController lifecycle automatically

## Summary

The onboarding feature demonstrates:
- ✅ Clean architecture (Model-View-Controller)
- ✅ Riverpod state management
- ✅ Separation of concerns
- ✅ Testable code
- ✅ Responsive design
- ✅ Type safety
- ✅ Automatic resource management
- ✅ Scalable structure

This architecture can be replicated for other features in the app.
