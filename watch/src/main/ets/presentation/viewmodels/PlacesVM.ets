import { PlaceRemoteDataSourceImpl } from "../../data/datasources/PlaceRemoteDataSourceImpl"
import { PlaceRepositoryImpl } from "../../data/repositories/PlaceRepositoryImpl"
import { Place } from "../../domain/entities/Place"
import { GetPlacesUseCase } from "../../domain/usecases/GetPlacesUseCase"

@Observed
export default class PlacesVM {
  private getPlacesUseCase: GetPlacesUseCase =
    new GetPlacesUseCase(new PlaceRepositoryImpl(new PlaceRemoteDataSourceImpl()))
  @Track isBusy: boolean = false
  @Track places: Place[] = []

  init() {
    this.loadInfo()
  }

  onPlaceCaptured(isCaptured: boolean) {
    // this.isCaptured = isCaptured
  }

  private async loadInfo() {
    this.isBusy = true
    this.getPlacesUseCase.execute()
      .then((places) => { this.places = places })
      .finally(() => { this.isBusy = false })
  }
}