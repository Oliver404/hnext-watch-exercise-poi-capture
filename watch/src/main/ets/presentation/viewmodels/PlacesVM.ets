@Observed
export default class PlacesVM {
  @Track isBusy: boolean = false
  @Track name: string = ''
  @Track campus: string = ''
  @Track isCaptured: boolean = false

  init() {
    this.loadInfo()
  }

  onPlaceCaptured(isCaptured: boolean) {
    this.isCaptured = isCaptured
  }

  private async loadInfo() {
    this.isBusy = true
    setTimeout(
      () => {
        this.name = 'Biblioteca Central'
        this.campus = 'Ciudad Universitaria'
        this.isCaptured = false
        this.isBusy = false
      },
      3_000
    )
  }
}