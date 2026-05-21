import { Place } from '../entities/Place';
import { PlaceRepository } from '../repositories/PlaceRepository';

export class GetPlacesUseCase {
  private repository: PlaceRepository;

  constructor(repository: PlaceRepository) {
    this.repository = repository;
  }

  async execute(): Promise<Place[]> {
    return this.repository.getPlaces();
  }
}