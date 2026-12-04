// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_bloc.dart
// Architecture: Presentation Layer - Create Custom Trip Screen Controller
// Purpose: BLoC for managing the custom trip builder state

// ignore_for_file: prefer_initializing_formals

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tayara/domain/model/request/bx_create_custom_trip_request.dart';
import 'package:tayara/domain/model/request/bx_get_custom_trip_model_request.dart';
import 'package:tayara/domain/model/response/bx_get_custom_trip_model_response.dart';
import 'package:tayara/domain/usecase/bx_create_custom_trip_usecase.dart';
import 'package:tayara/domain/usecase/bx_get_custom_trip_model_usecase.dart';

part 'bx_create_custome_trip_screen_controller_event.dart';
part 'bx_create_custome_trip_screen_controller_state.dart';

class BxCreateCustomTripScreenControllerBloc
    extends
        Bloc<
          BxCreateCustomTripScreenControllerEvent,
          BxCreateCustomTripScreenControllerState
        > {
  final BxGetCustomTripModelUsecase _getCustomTripModelUsecase;
  final BxCreateCustomTripUsecase _createCustomTripUsecase;

  BxCreateCustomTripScreenControllerBloc({
    required BxGetCustomTripModelUsecase getCustomTripModelUsecase,
    required BxCreateCustomTripUsecase createCustomTripUsecase,
  }) : _getCustomTripModelUsecase = getCustomTripModelUsecase,
       _createCustomTripUsecase = createCustomTripUsecase,
       super(const BxCreateCustomTripScreenControllerState()) {
    on<BxLoadCustomTripModel>(_onLoadCustomTripModel);
    on<BxGoToStep>(_onGoToStep);
    on<BxSelectCountry>(_onSelectCountry);
    on<BxSelectDestination>(_onSelectDestination);
    on<BxUpdateTravelDates>(_onUpdateTravelDates);
    on<BxToggleFlexibleDates>(_onToggleFlexibleDates);
    on<BxSelectHotelCategory>(_onSelectHotelCategory);
    on<BxSelectFlightClass>(_onSelectFlightClass);
    on<BxChangeActivityTab>(_onChangeActivityTab);
    on<BxToggleActivity>(_onToggleActivity);
    on<BxToggleAddOn>(_onToggleAddOn);
    on<BxAddActivityToItinerary>(_onAddActivityToItinerary);
    on<BxRemoveActivityFromItinerary>(_onRemoveActivityFromItinerary);
    on<BxSubmitBookingRequest>(_onSubmitBookingRequest);
  }

  /// Fetches the custom trip template and initialises every selection from the
  /// API response so the UI never depends on hardcoded values.
  Future<void> _onLoadCustomTripModel(
    BxLoadCustomTripModel event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) async {
    emit(
      state.copyWith(
        status: BxCreateCustomTripStatus.loading,
        destinationCountryId: event.destinationCountryId,
        clearErrorMessage: true,
      ),
    );

    final response = await _getCustomTripModelUsecase.execute(
      BxGetCustomTripModelRequest(
        destinationCountryId: event.destinationCountryId,
      ),
    );

    final data = response.data;

    if (response.code != 0 || data == null) {
      emit(
        state.copyWith(
          status: BxCreateCustomTripStatus.failure,
          errorMessage: response.msg,
        ),
      );
      return;
    }

    final countries = data.countries ?? const <BxCustomTripCountry>[];
    final hotelLevels =
        data.hotelLevels?.levels ?? const <BxCustomTripHotelLevel>[];
    final transportOptions =
        data.transportTypes?.options ?? const <BxCustomTripTransportOption>[];

    final firstCountry = countries.isNotEmpty ? countries.first : null;
    final firstHotel = hotelLevels.isNotEmpty ? hotelLevels.first : null;
    final firstTransport = transportOptions.isNotEmpty
        ? transportOptions.first
        : null;

    emit(
      state.copyWith(
        status: BxCreateCustomTripStatus.success,
        clearErrorMessage: true,
        templateData: data,
        destinationCountryId: event.destinationCountryId,
        selectedCountryId: firstCountry?.id,
        selectedCountry: firstCountry?.nameEn ?? '',
        selectedDestination: firstCountry?.nameEn ?? '',
        selectedDestinationCountry: firstCountry?.nameEn ?? '',
        selectedHotelCategory: firstHotel?.label ?? '',
        selectedHotelLevel: firstHotel?.level,
        selectedFlightClass: firstTransport?.label ?? '',
        selectedTransportType: firstTransport?.type,
        selectedActivityTab: 'All',
        selectedActivities: const [],
        selectedAddOns: const [],
        itinerary: _buildItinerary(
          start: state.departureDate,
          end: state.returnDate,
          fallbackDays: data.durationMaxDays ?? data.durationMinDays ?? 3,
          existing: const {},
        ),
      ),
    );
  }

  void _onGoToStep(
    BxGoToStep event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    if (event.step >= 1 && event.step <= 5) {
      emit(state.copyWith(currentStep: event.step));
    }
  }

  void _onSelectCountry(
    BxSelectCountry event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    emit(
      state.copyWith(
        selectedCountryId: event.id,
        selectedCountry: event.country,
        selectedDestinationCountry: event.country,
        selectedDestination: state.selectedDestination.isEmpty
            ? event.country
            : state.selectedDestination,
      ),
    );
  }

  void _onSelectDestination(
    BxSelectDestination event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    // Keep the country chip in sync when the destination belongs to another
    // country of the template.
    BxCustomTripCountry? matchingCountry;
    for (final country in state.countries) {
      if (country.nameEn == event.country) {
        matchingCountry = country;
        break;
      }
    }

    emit(
      state.copyWith(
        selectedDestination: event.destination,
        selectedDestinationCountry: event.country,
        selectedCountryId: matchingCountry?.id ?? state.selectedCountryId,
        selectedCountry: matchingCountry?.nameEn ?? event.country,
      ),
    );
  }

  void _onUpdateTravelDates(
    BxUpdateTravelDates event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    final departure = event.departure ?? state.departureDate;
    final returnDate = event.returnDate ?? state.returnDate;

    emit(
      state.copyWith(
        departureDate: departure,
        returnDate: returnDate,
        itinerary: _buildItinerary(
          start: departure,
          end: returnDate,
          fallbackDays:
              state.templateData?.durationMaxDays ??
              state.templateData?.durationMinDays ??
              3,
          existing: state.itinerary,
        ),
      ),
    );
  }

  void _onToggleFlexibleDates(
    BxToggleFlexibleDates event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    emit(state.copyWith(isFlexibleDates: event.isFlexible));
  }

  void _onSelectHotelCategory(
    BxSelectHotelCategory event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    emit(
      state.copyWith(
        selectedHotelCategory: event.category,
        selectedHotelLevel: event.level,
      ),
    );
  }

  void _onSelectFlightClass(
    BxSelectFlightClass event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    emit(
      state.copyWith(
        selectedFlightClass: event.flightClass,
        selectedTransportType: event.type,
      ),
    );
  }

  void _onChangeActivityTab(
    BxChangeActivityTab event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    emit(state.copyWith(selectedActivityTab: event.tab));
  }

  void _onToggleActivity(
    BxToggleActivity event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    final list = List<String>.from(state.selectedActivities);
    if (list.contains(event.activity)) {
      list.remove(event.activity);
    } else {
      list.add(event.activity);
    }
    emit(state.copyWith(selectedActivities: list));
  }

  void _onToggleAddOn(
    BxToggleAddOn event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    final list = List<String>.from(state.selectedAddOns);
    if (list.contains(event.addOn)) {
      list.remove(event.addOn);
    } else {
      list.add(event.addOn);
    }
    emit(state.copyWith(selectedAddOns: list));
  }

  void _onAddActivityToItinerary(
    BxAddActivityToItinerary event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    final map = Map<String, List<String>>.from(state.itinerary);
    final list = List<String>.from(map[event.day] ?? []);
    if (!list.contains(event.activity)) {
      list.add(event.activity);
      map[event.day] = list;
      emit(state.copyWith(itinerary: map));
    }
  }

  void _onRemoveActivityFromItinerary(
    BxRemoveActivityFromItinerary event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) {
    final map = Map<String, List<String>>.from(state.itinerary);
    final list = List<String>.from(map[event.day] ?? []);
    if (list.contains(event.activity)) {
      list.remove(event.activity);
      map[event.day] = list;

      // Also remove from step 3 selected activities as requested
      final selected = List<String>.from(state.selectedActivities);
      selected.remove(event.activity);

      emit(state.copyWith(itinerary: map, selectedActivities: selected));
    }
  }

  /// Submits the selected state to the create custom trip endpoint.
  Future<void> _onSubmitBookingRequest(
    BxSubmitBookingRequest event,
    Emitter<BxCreateCustomTripScreenControllerState> emit,
  ) async {
    if (state.isRequestingBooking || state.isBookingSuccess) return;

    final data = state.templateData;

    emit(
      state.copyWith(
        isRequestingBooking: true,
        isBookingSuccess: false,
        clearErrorMessage: true,
      ),
    );

    if (data == null) {
      emit(
        state.copyWith(
          isRequestingBooking: false,
          errorMessage: 'The trip template is not available. Please reload.',
        ),
      );
      return;
    }

    final days = state.tripNights > 0
        ? state.tripNights
        : (data.durationMinDays ?? 1);

    final request = BxCreateCustomTripRequest(
      name: data.name ?? 'Custom Trip',
      destinationCountryIds: [state.selectedCountryId]
          .whereType<int>()
          .toList(),
      durationMinDays: days,
      durationMaxDays: days,
      transportTypes: {
        'type': state.selectedTransportType,
        'label': state.selectedFlightClass,
        'price': state.flightPricePerPassenger,
      },
      hotelLevels: {
        'level': state.selectedHotelLevel,
        'label': state.selectedHotelCategory,
        'pricePerNight': state.hotelPricePerNight,
      },
      activities: {
        'templateId': data.id,
        'agentId': data.agentId,
        'selectedActivities': state.selectedActivities,
        'selectedAddOns': state.selectedAddOns,
        'itinerary': state.itinerary,
        'totalEstimate': state.getTotalEstimate(),
      },
      visaAddonsEnabled: data.visaAddonsEnabled ?? true,
      pricingLogicHidden: data.pricingLogicHidden ?? true,
      isActive: true,
    );

    final response = await _createCustomTripUsecase.execute(request);

    if (response.code == 0) {
      emit(
        state.copyWith(
          isRequestingBooking: false,
          isBookingSuccess: true,
          clearErrorMessage: true,
        ),
      );
    } else {
      emit(
        state.copyWith(
          isRequestingBooking: false,
          isBookingSuccess: false,
          errorMessage: response.msg,
        ),
      );
    }
  }

  /// Builds the itinerary day map for the selected travel dates, falling back
  /// to the template duration when no dates are selected. Activities already
  /// assigned to a day are preserved.
  Map<String, List<String>> _buildItinerary({
    required DateTime? start,
    required DateTime? end,
    required int fallbackDays,
    required Map<String, List<String>> existing,
  }) {
    var dayCount = fallbackDays;

    if (start != null && end != null) {
      final difference = end.difference(start).inDays + 1;
      if (difference > 0) dayCount = difference;
    }

    if (dayCount < 1) dayCount = 1;

    final map = <String, List<String>>{};
    for (var day = 1; day <= dayCount; day++) {
      final key = 'Day $day';
      map[key] = List<String>.from(existing[key] ?? []);
    }
    return map;
  }
}
