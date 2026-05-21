import { PlaceRepository } from '../repositories/PlaceRepository';

export class CapturePlaceUseCase {
  private repository: PlaceRepository;

  constructor(repository: PlaceRepository) {
    this.repository = repository;
  }

  async execute(id: number): Promise<void> {
    return this.repository.capturePlace(id);
  }
}