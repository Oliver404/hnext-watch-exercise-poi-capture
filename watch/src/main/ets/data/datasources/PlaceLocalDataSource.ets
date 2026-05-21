import { Place } from '../../domain/entities/Place';

export interface PlaceLocalDataSource {
  savePlaces(places: Place[]): Promise<void>;
  getAllPlaces(): Promise<Place[]>;
  markAsCaptured(id: number): Promise<void>;
}