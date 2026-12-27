import { SPOTS, Spot, TripItem } from '../model/TravelData';
import { KEY_FAVORITES, KEY_TRIP, clearFavorites, getTripCityCount } from '../model/TravelStore';
import { SpotGridCard } from './SpotCard';

@Component
export struct ProfileView {
  @StorageLink(KEY_FAVORITES) favorites: number[] = [];
  @StorageLink(KEY_TRIP) tripItems: TripItem[] = [];

  private get favoriteSpots(): Spot[] {
    return SPOTS.filter((item: Spot) => this.favorites.indexOf(item.id) >= 0);
  }

  build() {
    Scroll() {
      Column({ space: 16 }) {
        Text('我的')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.text_primary'))
          .width('100%')
          .padding({ left: 16, right: 16, top: 12 })

        Row({ space: 14 }) {
          Column() {
            Text('途')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)
          }
          .width(64)
          .height(64)
          .borderRadius(32)
          .backgroundColor($r('app.color.primary'))
          .justifyContent(FlexAlign.Center)

          Column({ space: 4 }) {
            Text('旅行者')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
            Text('世界很大，慢慢去看')
              .fontSize(12)
              .fontColor($r('app.color.text_secondary'))
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
        }
        .width('100%')
        .padding(16)
        .backgroundColor($r('app.color.bg_card'))
        .borderRadius(14)
        .margin({ left: 16, right: 16 })

        Row() {
          Column({ space: 4 }) {
            Text(this.favorites.length.toString())
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
            Text('心愿收藏')
              .fontSize(11)
              .fontColor($r('app.color.text_secondary'))
          }
          .layoutWeight(1)
          Column({ space: 4 }) {
            Text(this.tripItems.length.toString())
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
            Text('行程景点')
              .fontSize(11)
              .fontColor($r('app.color.text_secondary'))
          }
          .layoutWeight(1)
          Column({ space: 4 }) {
            Text(getTripCityCount(this.tripItems).toString())
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
            Text('途经城市')
              .fontSize(11)
              .fontColor($r('app.color.text_secondary'))
          }
          .layoutWeight(1)
        }
        .width('100%')
        .padding(16)
        .backgroundColor($r('app.color.bg_card'))
        .borderRadius(14)
        .margin({ left: 16, right: 16 })

        Column({ space: 10 }) {
          Row() {
            Text('心愿收藏')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
            Blank()
            Text(this.favoriteSpots.length.toString() + ' 个')
              .fontSize(12)
              .fontColor($r('app.color.text_secondary'))
          }
          .width('100%')

          if (this.favoriteSpots.length === 0) {
            Text('还没有收藏，去发现心仪的目的地吧')
              .fontSize(12)
              .fontColor($r('app.color.text_hint'))
              .width('100%')
              .textAlign(TextAlign.Center)
              .padding({ top: 24, bottom: 24 })
              .backgroundColor($r('app.color.bg_card'))
              .borderRadius(12)
          } else {
            Grid() {
              ForEach(this.favoriteSpots, (item: Spot) => {
                GridItem() {
                  SpotGridCard({ spot: item })
                }
              }, (item: Spot) => 'fav_' + item.id.toString())
            }
            .columnsTemplate('1fr 1fr')
            .columnsGap(10)
            .rowsGap(10)
            .width('100%')
          }
        }
        .width('100%')
        .padding({ left: 16, right: 16 })
        .alignItems(HorizontalAlign.Start)

        Column({ space: 0 }) {
          Row() {
            Text('清空心愿收藏')
              .fontSize(14)
              .fontColor($r('app.color.text_primary'))
              .layoutWeight(1)
            Text('>')
              .fontSize(14)
              .fontColor($r('app.color.text_hint'))
          }
          .width('100%')
          .padding({ left: 16, right: 16, top: 14, bottom: 14 })
          .onClick(() => {
            this.getUIContext().showAlertDialog({
              title: '清空收藏',
              message: '确定要清空所有心愿收藏吗？',
              primaryButton: {
                value: '取消',
                action: () => {}
              },
              secondaryButton: {
                value: '确定',
                action: () => {
                  clearFavorites();
                }
              }
            });
          })

          Divider().color($r('app.color.divider'))

          Row() {
            Text('关于途见')
              .fontSize(14)
              .fontColor($r('app.color.text_primary'))
              .layoutWeight(1)
            Text('本地演示版 v1.0')
              .fontSize(11)
              .fontColor($r('app.color.text_hint'))
          }
          .width('100%')
          .padding({ left: 16, right: 16, top: 14, bottom: 14 })
        }
        .width('100%')
        .backgroundColor($r('app.color.bg_card'))
        .borderRadius(12)
        .margin({ left: 16, right: 16 })
      }
      .width('100%')
      .padding({ bottom: 20 })
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Off)
    .backgroundColor($r('app.color.bg_page'))
  }
}
