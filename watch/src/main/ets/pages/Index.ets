import PlacesVM from '../presentation/viewmodels/PlacesVM'

const BODY_BACKGROUND: string = '#0a1b2e'
const CARD_BACKGROUND: string = '#040b14'
const PLACE_NOT_CAPTURED: string = '#FFFFFF'
const PLACE_CAPTURED: string = '#6cad52'

@Entry
@Component
struct Index {
  title: string = 'Lugares de la UNAM'
  @State colorC: string = PLACE_NOT_CAPTURED
  @State viewModel: PlacesVM = new PlacesVM()

  aboutToAppear(): void {
    this.viewModel.init()
  }

  build() {
    Column({ space: 8 }) {
      Text(this.title);
      // TODO(Exercise): Explain change on isCaptured
      // Text(this.viewModel.isCaptured + '')
      if (this.viewModel.isBusy) {
        LoadingProgress()
          .width(48)
          .layoutWeight(1)
      }
      else {
        Row({ space: 8 }) {
          SymbolGlyph($r('sys.symbol.building'))
            .fontColor([this.colorC])
            .borderWidth(1)
            .borderColor(this.colorC)
            .borderRadius('100%')
            .padding(2)
          Column() {
            Text(this.viewModel.name)
              .fontWeight(FontWeight.Bold)
              .fontSize(12)
            Text(this.viewModel.campus)
              .fontSize(10)
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)

          Checkbox()
            .select(this.viewModel.isCaptured)
            .margin(0)
            .onChange((isChecked: boolean) => {
              this.onPlaceCapturedStatusChange(isChecked)
            })
        }
        .backgroundColor(CARD_BACKGROUND)
        .width('100%')
        .padding({
          left: 8,
          top: 4,
          right: 8,
          bottom: 4
        })
        .borderRadius(4)
      }
    }
    .height('100%')
    .width('100%')
    .padding(24)
    .backgroundColor(BODY_BACKGROUND)
  }

  private onPlaceCapturedStatusChange(isCaptured: boolean) {
    // TODO(Exercise): Explain change on isCaptured
    // this.viewModel.onPlaceCaptured(isCaptured)
    this.colorC = isCaptured ? PLACE_CAPTURED : PLACE_NOT_CAPTURED
  }
}