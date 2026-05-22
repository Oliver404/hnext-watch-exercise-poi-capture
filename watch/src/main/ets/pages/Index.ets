import { Place } from '../domain/entities/Place'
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
      if (this.viewModel.isBusy) {
        LoadingProgress()
          .width(48)
          .layoutWeight(1)
      } else {
        List({ space: 8 }) {
          ForEach(
            this.viewModel.places,
            (place: Place) => {
              ListItem() {
                PlaceItem({
                  captured: place.captured,
                  name: place.name,
                  type: place.type,
                  onCapturedChange: (isCaptured) => { this.viewModel.onPlaceCaptured(isCaptured) }
                })
              }
            }
          )
        }
        .width('100%')
        .layoutWeight(1)
      }
    }
    .height('100%')
    .width('100%')
    .padding(24)
    .backgroundColor(BODY_BACKGROUND)
  }
}

@Component
struct PlaceItem {
  @Require @Prop captured: boolean
  @Require @Prop name: string
  @Require @Prop type: string
  @Require onCapturedChange: (isCaptured: boolean) => void

  build() {
    Row({ space: 8 }) {
      SymbolGlyph($r('sys.symbol.building'))
        .fontColor([this.captured ? PLACE_CAPTURED : PLACE_NOT_CAPTURED])
        .borderWidth(1)
        .borderColor(this.captured ? PLACE_CAPTURED : PLACE_NOT_CAPTURED)
        .borderRadius('100%')
        .padding(2)
      Column() {
        Text(this.name)
          .fontWeight(FontWeight.Bold)
          .fontSize(12)
        Text(this.type)
          .fontSize(10)
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Checkbox()
        .select(this.captured)
        .margin(0)
        .onChange((isChecked: boolean) => {
          this.onCapturedChange(isChecked)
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