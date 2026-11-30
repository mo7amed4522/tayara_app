// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_event.dart
// Architecture: Presentation Layer - Create Custom Trip Screen Controller
// Purpose: Events for the custom trip builder

part of 'bx_create_custome_trip_screen_controller_bloc.dart';

abstract class BxCreateCustomTripScreenControllerEvent extends Equatable {
  const BxCreateCustomTripScreenControllerEvent();
  @override
  List<Object?> get props => [];
}

/// Loads the custom trip template for [destinationCountryId] from the API.
class BxLoadCustomTripModel extends BxCreateCustomTripScreenControllerEvent {
  final int destinationCountryId;
  const BxLoadCustomTripModel(this.destinationCountryId);
  @override
  List<Object?> get props => [destinationCountryId];
}

class BxGoToStep extends BxCreateCustomTripScreenControllerEvent {
  final int step;
  const BxGoToStep(this.step);
  @override
  List<Object?> get props => [step];
}

// Step 1
class BxSelectCountry extends BxCreateCustomTripScreenControllerEvent {
  final int? id;
  final String country;
  const BxSelectCountry(this.id, this.country);
  @override
  List<Object?> get props => [id, country];
}

class BxSelectDestination extends BxCreateCustomTripScreenControllerEvent {
  final String destination;
  final String country;
  const BxSelectDestination(this.destination, this.country);
  @override
  List<Object?> get props => [destination, country];
}

// Step 2
class BxUpdateTravelDates extends BxCreateCustomTripScreenControllerEvent {
  final DateTime? departure;
  final DateTime? returnDate;
  const BxUpdateTravelDates({this.departure, this.returnDate});
  @override
  List<Object?> get props => [departure, returnDate];
}

class BxToggleFlexibleDates extends BxCreateCustomTripScreenControllerEvent {
  final bool isFlexible;
  const BxToggleFlexibleDates(this.isFlexible);
  @override
  List<Object?> get props => [isFlexible];
}

class BxSelectHotelCategory extends BxCreateCustomTripScreenControllerEvent {
  final String category;
  final int? level;
  const BxSelectHotelCategory(this.category, this.level);
  @override
  List<Object?> get props => [category, level];
}

class BxSelectFlightClass extends BxCreateCustomTripScreenControllerEvent {
  final String flightClass;
  final String? type;
  const BxSelectFlightClass(this.flightClass, this.type);
  @override
  List<Object?> get props => [flightClass, type];
}

// Step 3
class BxChangeActivityTab extends BxCreateCustomTripScreenControllerEvent {
  final String tab;
  const BxChangeActivityTab(this.tab);
  @override
  List<Object?> get props => [tab];
}

class BxToggleActivity extends BxCreateCustomTripScreenControllerEvent {
  final String activity;
  final int price;
  const BxToggleActivity(this.activity, this.price);
  @override
  List<Object?> get props => [activity, price];
}

class BxToggleAddOn extends BxCreateCustomTripScreenControllerEvent {
  final String addOn;
  final int price;
  const BxToggleAddOn(this.addOn, this.price);
  @override
  List<Object?> get props => [addOn, price];
}

// Step 4
class BxAddActivityToItinerary extends BxCreateCustomTripScreenControllerEvent {
  final String day;
  final String activity;
  const BxAddActivityToItinerary(this.day, this.activity);
  @override
  List<Object?> get props => [day, activity];
}

class BxRemoveActivityFromItinerary
    extends BxCreateCustomTripScreenControllerEvent {
  final String day;
  final String activity;
  const BxRemoveActivityFromItinerary(this.day, this.activity);
  @override
  List<Object?> get props => [day, activity];
}

// Step 5
class BxSubmitBookingRequest extends BxCreateCustomTripScreenControllerEvent {
  const BxSubmitBookingRequest();
}
