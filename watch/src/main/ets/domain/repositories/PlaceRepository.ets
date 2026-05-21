import { Place } from '../entities/Place';

export interface PlaceRepository {
  getPlaces(): Promise<Place[]>;
  capturePlace(id: number): Promise<void>;
}