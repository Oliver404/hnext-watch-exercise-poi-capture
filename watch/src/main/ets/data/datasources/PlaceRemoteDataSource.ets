import { Place } from '../../domain/entities/Place';

export interface PlaceRemoteDataSource {
  fetchPlaces(): Promise<Place[]>;
}