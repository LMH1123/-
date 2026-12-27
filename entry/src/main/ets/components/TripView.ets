import { Spot, TripItem, getSpotById } from '../model/TravelData';
import {
  KEY_TRIP,
  getTripBudget,
  getTripCityCount,
  removeFromTrip,
  setTripItems
} from '../model/TravelStore';
import { openSpotDetail } from '../utils/RouterHelper';

@Component
struct TripRowComp {
  item: TripItem = { spotId: 0, day: 1, note: '' };

  private get spot(): Spot | undefined {
    return getSpotById(this.item.spotId);
  }

  private moveDay(): void {
    const next: TripItem[] = [{
      spotId: this.item.spotId,
      day: this.item.day % 3 + 1,
      note: this.item.note
    }];
    const all: TripItem[] = [];
    const current = this.getTripAll();
    for (let i = 0; i < current.length; i++) {
      if (current[i].spotId === this.item.spotId) {
        all.push(next[0]);
      } else {
        all.push(current[i]);
      }
    }
    setTripItems(all);
  }

  private getTripAll(): TripItem[] {
    const stored: TripItem[] | undefined = AppStorage.get<TripItem[]>(KEY_TRIP);
    return stored === undefined ? [] : stored;
  }

  build() {
    if (this.spot !== undefined) {
      Row({ space: 10 }) {
        Image(this.spot.cover)
          .width(72)
          .height(62)
          .borderRadius(8)
          .objectFit(ImageFit.Cover)
          .onClick(() => {
            openSpotDetail(this.getUIContext(), this.spot!.id);
          })

        Column({ space: 3 }) {
          Text(this.spot.name)
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.text_primary'))
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .width('100%')
          Text(this.spot.city + ' · ' + this.spot.duration)
            .fontSize(11)
            .fontColor($r('app.color.text_secondary'))
          Text(this.spot.price === 0 ? '免费' : '门票 ¥' + this.spot.price.toString())
            .fontSize(11)
            .fontColor($r('app.color.primary'))
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Column({ space: 6 }) {
          Text('第 ' + this.item.day.toString() + ' 天')
            .fontSize(10)
            .fontColor($r('app.color.primary'))
            .backgroundColor($r('app.color.primary_light'))
            .borderRadius(8)
            .padding({ left: 6, right: 6, top: 3, bottom: 3 })
            .onClick(() => {
              this.moveDay();
            })
          Text('移除')
            .fontSize(10)
            .fontColor($r('app.color.text_hint'))
            .onClick(() => {
              removeFromTrip(this.item.spotId);
            })
        }
      }
      .width('100%')
      .padding(10)
      .backgroundColor($r('app.color.bg_card'))
      .borderRadius(10)
    }
  }
}

@Component
export struct TripView {
  @StorageLink(KEY_TRIP) tripItems: TripItem[] = [];

  private get dayNumbers(): number[] {
    const days: number[] = [];
    for (let i = 0; i < this.tripItems.length; i++) {
      if (days.indexOf(this.tripItems[i].day) < 0) {
        days.push(this.tripItems[i].day);
      }
    }
    return days.sort((a: number, b: number) => a - b);
  }

  private autoSchedule(): void {
    const updated: TripItem[] = [];
    for (let i = 0; i < this.tripItems.length; i++) {
      const scheduled: TripItem = {
        spotId: this.tripItems[i].spotId,
        day: (i % 3) + 1,
        note: this.tripItems[i].note
      };
      updated.push(scheduled);
    }
    setTripItems(updated);
  }

  build() {
    Column({ space: 0 }) {
      Text('我的行程')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_primary'))
        .width('100%')
        .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Column({ space: 12 }) {
        Text('下一段旅程，正在规划中')
          .fontSize(13)
          .fontColor('#D9F4EE')
        Row() {
          Column({ space: 4 }) {
            Text(this.tripItems.length.toString())
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)
            Text('目的地')
              .fontSize(11)
              .fontColor('#D9F4EE')
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Start)

          Column({ space: 4 }) {
            Text(getTripCityCount(this.tripItems).toString())
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)
            Text('经过城市')
              .fontSize(11)
              .fontColor('#D9F4EE')
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Start)

          Column({ space: 4 }) {
            Text('¥' + getTripBudget(this.tripItems).toString())
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)
            Text('门票预算')
              .fontSize(11)
              .fontColor('#D9F4EE')
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Start)
        }
        .width('100%')
      }
      .width('100%')
      .padding(16)
      .margin({ left: 16, right: 16 })
      .borderRadius(14)
      .linearGradient({
        angle: 120,
        colors: [['#009A88', 0], ['#38C2A8', 1]]
      })

      if (this.tripItems.length === 0) {
        Column({ space: 12 }) {
          Text('还没有安排行程')
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.text_primary'))
          Text('在首页或目的地页点开景点详情，点击「加入行程」即可规划路线与预算。')
            .fontSize(12)
            .fontColor($r('app.color.text_secondary'))
            .textAlign(TextAlign.Center)
            .lineHeight(20)
        }
        .width('100%')
        .padding(32)
        .margin({ top: 24, left: 16, right: 16 })
        .backgroundColor($r('app.color.bg_card'))
        .borderRadius(14)
      } else {
        Row() {
          Text('行程安排')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.text_primary'))
          Blank()
          Text('智能排期 1-3 天')
            .fontSize(12)
            .fontColor($r('app.color.primary'))
            .padding({ left: 10, right: 10, top: 5, bottom: 5 })
            .backgroundColor($r('app.color.primary_light'))
            .borderRadius(12)
            .onClick(() => {
              this.autoSchedule();
            })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 16, bottom: 10 })

        List({ space: 8 }) {
          ForEach(this.dayNumbers, (day: number) => {
            ListItem() {
              Column({ space: 8 }) {
                Row({ space: 8 }) {
                  Text('DAY ' + day.toString())
                    .fontSize(12)
                    .fontWeight(FontWeight.Bold)
                    .fontColor($r('app.color.primary'))
                  Text('点击「第 N 天」可调整日期')
                    .fontSize(10)
                    .fontColor($r('app.color.text_hint'))
                }
                .width('100%')

                ForEach(this.tripItems, (item: TripItem) => {
                  if (item.day === day) {
                    TripRowComp({ item: item })
                  }
                }, (item: TripItem) => 'trip_' + item.spotId.toString())
              }
              .alignItems(HorizontalAlign.Start)
            }
          }, (day: number) => 'day_' + day.toString())
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 16, right: 16, bottom: 12 })
        .scrollBar(BarState.Off)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.bg_page'))
  }
}
