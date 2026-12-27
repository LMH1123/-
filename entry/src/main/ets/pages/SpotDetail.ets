import { Spot, TripItem, getSpotById } from '../model/TravelData';
import {
  KEY_FAVORITES,
  KEY_TRIP,
  addToTrip,
  isFavorite,
  isInTrip,
  removeFromTrip,
  toggleFavorite
} from '../model/TravelStore';

interface DetailParams {
  spotId: number;
}

@Entry
@Component
struct SpotDetail {
  @StorageLink(KEY_FAVORITES) favorites: number[] = [];
  @StorageLink(KEY_TRIP) tripItems: TripItem[] = [];
  @State spot: Spot | undefined = undefined;

  aboutToAppear(): void {
    const params = this.getUIContext().getRouter().getParams() as DetailParams;
    const spotId: number = params === undefined ? 0 : params.spotId;
    this.spot = getSpotById(spotId);
  }

  private showToast(message: string): void {
    try {
      this.getUIContext().getPromptAction().showToast({ message: message });
    } catch (err) {
      console.error(`Failed to show toast: ${JSON.stringify(err)}`);
    }
  }

  private get favorited(): boolean {
    return this.spot !== undefined && isFavorite(this.spot.id);
  }

  private get inTrip(): boolean {
    return this.spot !== undefined && isInTrip(this.spot.id);
  }

  private onFavoriteClick(): void {
    if (this.spot === undefined) {
      return;
    }
    const added: boolean = toggleFavorite(this.spot.id);
    this.showToast(added ? '已加入心愿收藏' : '已取消收藏');
  }

  private onTripClick(): void {
    if (this.spot === undefined) {
      return;
    }
    if (isInTrip(this.spot.id)) {
      removeFromTrip(this.spot.id);
      this.showToast('已从行程移除');
    } else {
      addToTrip(this.spot.id, 1);
      this.showToast('已加入行程，可在「行程」中排期');
    }
  }

  build() {
    Stack({ alignContent: Alignment.Bottom }) {
      if (this.spot !== undefined) {
        Scroll() {
          Column({ space: 14 }) {
            Stack({ alignContent: Alignment.TopStart }) {
              Image(this.spot.cover)
                .width('100%')
                .height(280)
                .objectFit(ImageFit.Cover)

              Row() {
                Text('<')
                  .fontSize(24)
                  .fontColor(Color.White)
                  .width(38)
                  .height(38)
                  .textAlign(TextAlign.Center)
                  .backgroundColor('#66000000')
                  .borderRadius(19)
                  .onClick(() => {
                    this.getUIContext().getRouter().back();
                  })
                Blank()
                Text(this.favorited ? '已收藏' : '收藏')
                  .fontSize(12)
                  .fontColor(Color.White)
                  .backgroundColor('#66000000')
                  .borderRadius(16)
                  .padding({ left: 12, right: 12, top: 8, bottom: 8 })
                  .onClick(() => {
                    this.onFavoriteClick();
                  })
              }
              .width('100%')
              .padding({ left: 16, right: 16, top: 16 })
            }
            .width('100%')
            .height(280)

            Column({ space: 10 }) {
              Text(this.spot.name)
                .fontSize(22)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.text_primary'))
              Text(this.spot.province + ' · ' + this.spot.city + ' · ' + this.spot.category)
                .fontSize(12)
                .fontColor($r('app.color.text_secondary'))

              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(this.spot.tags, (tag: string) => {
                  Text(tag)
                    .fontSize(11)
                    .fontColor($r('app.color.primary'))
                    .backgroundColor($r('app.color.primary_light'))
                    .borderRadius(10)
                    .padding({ left: 8, right: 8, top: 4, bottom: 4 })
                    .margin({ right: 6, bottom: 6 })
                }, (tag: string) => 'tag_' + tag)
              }
              .width('100%')
            }
            .width('100%')
            .padding(16)
            .backgroundColor($r('app.color.bg_card'))
            .borderRadius(14)
            .alignItems(HorizontalAlign.Start)

            Row() {
              Column({ space: 4 }) {
                Text('评分')
                  .fontSize(11)
                  .fontColor($r('app.color.text_secondary'))
                Text(this.spot.rating.toFixed(1))
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                  .fontColor($r('app.color.accent'))
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)

              Column({ space: 4 }) {
                Text('参考门票')
                  .fontSize(11)
                  .fontColor($r('app.color.text_secondary'))
                Text(this.spot.price === 0 ? '免费' : '¥' + this.spot.price.toString())
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                  .fontColor($r('app.color.primary'))
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)

              Column({ space: 4 }) {
                Text('建议时长')
                  .fontSize(11)
                  .fontColor($r('app.color.text_secondary'))
                Text(this.spot.duration)
                  .fontSize(14)
                  .fontWeight(FontWeight.Bold)
                  .fontColor($r('app.color.text_primary'))
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)
            }
            .width('100%')
            .padding(16)
            .backgroundColor($r('app.color.bg_card'))
            .borderRadius(14)

            Column({ space: 8 }) {
              Text('景点介绍')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.text_primary'))
              Text(this.spot.summary)
                .fontSize(13)
                .fontColor($r('app.color.text_secondary'))
                .lineHeight(22)
            }
            .width('100%')
            .padding(16)
            .backgroundColor($r('app.color.bg_card'))
            .borderRadius(14)
            .alignItems(HorizontalAlign.Start)

            Column({ space: 10 }) {
              Text('实用信息')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.text_primary'))
              Row() {
                Text('开放时间')
                  .fontSize(12)
                  .fontColor($r('app.color.text_secondary'))
                  .width(72)
                Text(this.spot.openTime)
                  .fontSize(12)
                  .fontColor($r('app.color.text_primary'))
              }
              .width('100%')
              Row() {
                Text('最佳季节')
                  .fontSize(12)
                  .fontColor($r('app.color.text_secondary'))
                  .width(72)
                Text(this.spot.bestSeason)
                  .fontSize(12)
                  .fontColor($r('app.color.text_primary'))
              }
              .width('100%')
            }
            .width('100%')
            .padding(16)
            .backgroundColor($r('app.color.bg_card'))
            .borderRadius(14)
            .alignItems(HorizontalAlign.Start)

            Column({ space: 10 }) {
              Text('必玩亮点')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.text_primary'))
              ForEach(this.spot.highlights, (item: string, index: number) => {
                Row({ space: 8 }) {
                  Text((index + 1).toString())
                    .fontSize(11)
                    .fontWeight(FontWeight.Bold)
                    .fontColor(Color.White)
                    .backgroundColor($r('app.color.primary'))
                    .borderRadius(10)
                    .width(20)
                    .height(20)
                    .textAlign(TextAlign.Center)
                  Text(item)
                    .fontSize(13)
                    .fontColor($r('app.color.text_primary'))
                    .layoutWeight(1)
                }
                .width('100%')
              }, (item: string) => 'hl_' + item)
            }
            .width('100%')
            .padding(16)
            .backgroundColor($r('app.color.bg_card'))
            .borderRadius(14)
            .alignItems(HorizontalAlign.Start)
          }
          .width('100%')
          .padding({ bottom: 90 })
        }
        .width('100%')
        .height('100%')
        .scrollBar(BarState.Off)
        .backgroundColor($r('app.color.bg_page'))

        Row({ space: 12 }) {
          Button(this.favorited ? '已收藏' : '收藏')
            .fontSize(14)
            .fontColor(this.favorited ? $r('app.color.primary') : $r('app.color.text_primary'))
            .backgroundColor($r('app.color.bg_card'))
            .border({ width: 1, color: this.favorited ? $r('app.color.primary') : $r('app.color.divider') })
            .layoutWeight(1)
            .height(44)
            .onClick(() => {
              this.onFavoriteClick();
            })

          Button(this.inTrip ? '已加入行程 · 点击移除' : '加入行程')
            .fontSize(15)
            .fontColor(Color.White)
            .backgroundColor(this.inTrip ? $r('app.color.text_secondary') : $r('app.color.primary'))
            .layoutWeight(2)
            .height(44)
            .onClick(() => {
              this.onTripClick();
            })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 10, bottom: 14 })
        .backgroundColor('#FFFFFF')
        .shadow({ radius: 8, color: '#1A1C2B33', offsetX: 0, offsetY: -2 })
      }
    }
    .width('100%')
    .height('100%')
  }
}
