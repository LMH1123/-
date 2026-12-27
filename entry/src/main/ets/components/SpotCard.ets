import { SPOTS, Spot } from '../model/TravelData';
import { openSpotDetail } from '../utils/RouterHelper';

function priceText(price: number): string {
  return price === 0 ? '免费' : '¥' + price.toString();
}

@Component
export struct SpotGridCard {
  spot: Spot = SPOTS[0];

  build() {
    Column() {
      Stack({ alignContent: Alignment.TopStart }) {
        Image(this.spot.cover)
          .width('100%')
          .height(112)
          .objectFit(ImageFit.Cover)
          .borderRadius({ topLeft: 12, topRight: 12, bottomLeft: 0, bottomRight: 0 })

        Text(this.spot.category)
          .fontSize(10)
          .fontColor(Color.White)
          .backgroundColor('#CC1C2B33')
          .borderRadius({ topLeft: 12, topRight: 0, bottomLeft: 0, bottomRight: 8 })
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .margin({ left: 0, top: 0 })
      }
      .width('100%')
      .height(112)

      Column({ space: 4 }) {
        Text(this.spot.name)
          .fontSize(14)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.text_primary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width('100%')

        Text(this.spot.province + ' · ' + this.spot.city)
          .fontSize(11)
          .fontColor($r('app.color.text_secondary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width('100%')

        Row() {
          Text('评分 ' + this.spot.rating.toFixed(1))
            .fontSize(11)
            .fontColor($r('app.color.accent'))
            .fontWeight(FontWeight.Medium)
          Blank()
          Text(priceText(this.spot.price))
            .fontSize(12)
            .fontColor($r('app.color.primary'))
            .fontWeight(FontWeight.Bold)
        }
        .width('100%')
        .margin({ top: 2 })
      }
      .padding({ left: 10, right: 10, top: 8, bottom: 10 })
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .backgroundColor($r('app.color.bg_card'))
    .borderRadius(12)
    .shadow({
      radius: 8,
      color: '#0D1C2B33',
      offsetX: 0,
      offsetY: 2
    })
    .onClick(() => {
      openSpotDetail(this.getUIContext(), this.spot.id);
    })
  }
}

@Component
export struct SpotRowCard {
  spot: Spot = SPOTS[0];

  build() {
    Row({ space: 12 }) {
      Image(this.spot.cover)
        .width(104)
        .height(86)
        .borderRadius(10)
        .objectFit(ImageFit.Cover)

      Column({ space: 4 }) {
        Text(this.spot.name)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.text_primary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width('100%')

        Text(this.spot.province + ' · ' + this.spot.city + '  |  ' + this.spot.category)
          .fontSize(11)
          .fontColor($r('app.color.text_secondary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width('100%')

        Row({ space: 6 }) {
          Text('评分 ' + this.spot.rating.toFixed(1))
            .fontSize(11)
            .fontColor($r('app.color.accent'))
          Text('·')
            .fontSize(11)
            .fontColor($r('app.color.text_hint'))
          Text(this.spot.duration)
            .fontSize(11)
            .fontColor($r('app.color.text_secondary'))
        }
        .width('100%')

        Text(priceText(this.spot.price))
          .fontSize(13)
          .fontColor($r('app.color.primary'))
          .fontWeight(FontWeight.Bold)
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding(10)
    .backgroundColor($r('app.color.bg_card'))
    .borderRadius(12)
    .onClick(() => {
      openSpotDetail(this.getUIContext(), this.spot.id);
    })
  }
}
