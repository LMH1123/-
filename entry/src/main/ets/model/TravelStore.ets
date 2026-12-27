import { PersistenceV2 } from '@kit.ArkUI';
import { TripItem, getSpotById } from './TravelData';

export const KEY_FAVORITES: string = 'travel_favorites';
export const KEY_TRIP: string = 'travel_trip';

@ObservedV2
export class TravelState {
  @Trace favorites: number[] = [];
  @Trace tripItems: TripItem[] = [];
}

let travelState: TravelState | undefined = undefined;

function state(): TravelState {
  if (travelState === undefined) {
    const connected: TravelState | undefined =
      PersistenceV2.connect(TravelState, 'travel_state', () => new TravelState());
    travelState = connected === undefined ? new TravelState() : connected;
  }
  return travelState;
}

export function initTravelStore(): void {
  const current: TravelState = state();
  AppStorage.setOrCreate<number[]>(KEY_FAVORITES, current.favorites.slice());
  AppStorage.setOrCreate<TripItem[]>(KEY_TRIP, current.tripItems.slice());
}

function syncToAppStorage(): void {
  const current: TravelState = state();
  AppStorage.setOrCreate<number[]>(KEY_FAVORITES, current.favorites.slice());
  AppStorage.setOrCreate<TripItem[]>(KEY_TRIP, current.tripItems.slice());
}

export function readFavorites(): number[] {
  const stored: number[] | undefined = AppStorage.get<number[]>(KEY_FAVORITES);
  return stored === undefined ? [] : stored;
}

export function readTrip(): TripItem[] {
  const stored: TripItem[] | undefined = AppStorage.get<TripItem[]>(KEY_TRIP);
  return stored === undefined ? [] : stored;
}

export function isFavorite(id: number): boolean {
  return readFavorites().indexOf(id) >= 0;
}

export function toggleFavorite(id: number): boolean {
  const current: number[] = readFavorites();
  const exists: boolean = current.indexOf(id) >= 0;
  const next: number[] = exists
    ? current.filter((item: number) => item !== id)
    : current.concat([id]);
  state().favorites = next;
  syncToAppStorage();
  return !exists;
}

export function clearFavorites(): void {
  state().favorites = [];
  syncToAppStorage();
}

export function isInTrip(id: number): boolean {
  return readTrip().some((item: TripItem) => item.spotId === id);
}

export function addToTrip(id: number, day: number): boolean {
  if (isInTrip(id)) {
    return false;
  }
  const next: TripItem[] = readTrip().concat([{ spotId: id, day: day, note: '' }]);
  state().tripItems = next;
  syncToAppStorage();
  return true;
}

export function removeFromTrip(id: number): void {
  const next: TripItem[] = readTrip().filter((item: TripItem) => item.spotId !== id);
  state().tripItems = next;
  syncToAppStorage();
}

export function setTripItems(items: TripItem[]): void {
  state().tripItems = items;
  syncToAppStorage();
}

export function getTripBudget(items: TripItem[]): number {
  let total: number = 0;
  for (let i = 0; i < items.length; i++) {
    const spot = getSpotById(items[i].spotId);
    if (spot !== undefined) {
      total += spot.price;
    }
  }
  return total;
}

export function getTripCityCount(items: TripItem[]): number {
  const cities: string[] = [];
  for (let i = 0; i < items.length; i++) {
    const spot = getSpotById(items[i].spotId);
    if (spot !== undefined && cities.indexOf(spot.city) < 0) {
      cities.push(spot.city);
    }
  }
  return cities.length;
}
