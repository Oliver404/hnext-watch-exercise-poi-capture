import { PlaceLocalDataSourceImpl } from "../../data/datasources/PlaceLocalDataSourceImpl"
import { PlaceRemoteDataSourceImpl } from "../../data/datasources/PlaceRemoteDataSourceImpl"
import { PlaceRepositoryImpl } from "../../data/repositories/PlaceRepositoryImpl"
import { Place } from "../../domain/entities/Place"
import { CapturePlaceUseCase } from "../../domain/usecases/CapturePlaceUseCase"
import { GetPlacesUseCase } from "../../domain/usecases/GetPlacesUseCase"

@Observed
export default class PlacesVM {
  private getPlacesUseCase: GetPlacesUseCase =
    new GetPlacesUseCase(new PlaceRepositoryImpl(new PlaceRemoteDataSourceImpl(), PlaceLocalDataSourceImpl.getInstance()))
  private capturePlaceUseCase: CapturePlaceUseCase =
    new CapturePlaceUseCase(new PlaceRepositoryImpl(new PlaceRemoteDataSourceImpl(), PlaceLocalDataSourceImpl.getInstance()))
  @Track isBusy: boolean = false
  @Track places: Place[] = []

  init() {
    this.loadInfo()
  }

  async capturePlace(id: number): Promise<void> {
    await this.capturePlaceUseCase.execute(id);
    const index = this.places.findIndex(p => p.id === id);
    if (index !== -1) {
      const place = this.places[index];
      this.places[index] = {
        id: place.id,
        name: place.name,
        lat: place.lat,
        lon: place.lon,
        type: place.type,
        captured: true
      };
      const tmp = this.places
      this.places = []
      this.places = tmp;
      console.log('saved')
    }
    else {
      console.log('NOT')
    }
  }

  private async loadInfo() {
    this.isBusy = true
    this.getPlacesUseCase.execute()
      .then((places) => { this.places = places })
      .finally(() => { this.isBusy = false })
  }
}