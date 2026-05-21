import { Place } from '../../domain/entities/Place';
import { PlaceRemoteDataSource } from '../datasources/PlaceRemoteDataSource';
import { PlaceLocalDataSource } from '../datasources/PlaceLocalDataSource';
import { PlaceRepository } from '../../domain/repositories/PlaceRepository';

export class PlaceRepositoryImpl implements PlaceRepository {
  private remoteDataSource: PlaceRemoteDataSource;
  // private localDataSource: PlaceLocalDataSource;

  constructor(
    remoteDataSource: PlaceRemoteDataSource
    // localDataSource: PlaceLocalDataSource
  ) {
    this.remoteDataSource = remoteDataSource;
    // this.localDataSource = localDataSource;
  }

  async getPlaces(): Promise<Place[]> {
    const places = await this.remoteDataSource.fetchPlaces();
    // await this.localDataSource.savePlaces(places);
    return places;
  }

  async capturePlace(id: number): Promise<void> {
    // await this.localDataSource.markAsCaptured(id);
  }
}