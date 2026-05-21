import { PlaceRemoteDataSourceImpl } from "../../data/datasources/PlaceRemoteDataSourceImpl"
import { PlaceRepositoryImpl } from "../../data/repositories/PlaceRepositoryImpl"
import { Place } from "../../domain/entities/Place"
import { GetPlacesUseCase } from "../../domain/usecases/GetPlacesUseCase"

@Observed
export default class PlacesVM {
  @Track isBusy: boolean = false
  @Track name: string = ''
  @Track campus: string = ''
  @Track isCaptured: boolean = false
  private getPlacesUseCase: GetPlacesUseCase =
    new GetPlacesUseCase(new PlaceRepositoryImpl(new PlaceRemoteDataSourceImpl()))

  init() {
    this.loadInfo()
  }

  onPlaceCaptured(isCaptured: boolean) {
    this.isCaptured = isCaptured
  }

  private async loadInfo() {
    this.isBusy = true
    this.getPlacesUseCase.execute()
      .then(
        (places) => {
          this.name = places[0].nombre
          this.campus = 'Ciudad Universitaria'
        }
      )
      .finally(
        () => {
          this.isBusy = false
        }
      )
  }
}