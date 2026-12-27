import { SPOTS, Spot } from '../model/TravelData';
import { SpotRowCard } from './SpotCard';

const GROUPS: string[] = ['全部', '山水秘境', '海岛度假', '古城人文', '城市漫游'];
const SORTS: string[] = ['热度', '评分', '门票'];

function matchGroup(spot: Spot, group: string): boolean {
  if (group === '全部') {
    return true;
  }
  if (group === '山水秘境') {
    return spot.category === '山水';
  }
  if (group === '海岛度假') {
    return spot.category === '海岛';
  }
  if (group === '古城人文') {
    return spot.category === '人文' || spot.category === '古镇';
  }
  return spot.category === '美食';
}

@Component
export struct DestinationView {
  @State activeGroup: string = '全部';
  @State sortBy: string = '热度';

  private get visibleSpots(): Spot[] {
    const result: Spot[] = SPOTS.filter((item: Spot) => matchGroup(item, this.activeGroup));
    if (this.sortBy === '评分') {
      result.sort((a: Spot, b: Spot) => b.rating - a.rating);
    } else if (this.sortBy === '门票') {
      result.sort((a: Spot, b: Spot) => a.price - b.price);
    } else {
      result.sort((a: Spot, b: Spot) => b.heat - a.heat);
    }
    return result;
  }

  build() {
    Column({ space: 0 }) {
      Column({ space: 12 }) {
        Text('目的地')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.text_primary'))
          .width('100%')

        Row({ space: 8 }) {
          ForEach(GROUPS, (group: string) => {
            Text(group)
              .fontSize(12)
              .fontColor(this.activeGroup === group ? Color.White : $r('app.color.text_secondary'))
              .backgroundColor(this.activeGroup === group ? $r('app.color.primary') : '#EAF0F1')
              .borderRadius(16)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .onClick(() => {
                this.activeGroup = group;
              })
          }, (group: string) => 'group_' + group)
        }
        .width('100%')
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 10 })
      .backgroundColor($r('app.color.bg_card'))

      Row() {
        Text('共 ' + this.visibleSpots.length.toString() + ' 个精选目的地')
          .fontSize(13)
          .fontColor($r('app.color.text_secondary'))
        Blank()
        ForEach(SORTS, (sort: string) => {
          Text(sort)
            .fontSize(12)
            .fontColor(this.sortBy === sort ? $r('app.color.primary') : $r('app.color.text_hint'))
            .fontWeight(this.sortBy === sort ? FontWeight.Bold : FontWeight.Normal)
            .margin({ left: 12 })
            .onClick(() => {
              this.sortBy = sort;
            })
        }, (sort: string) => 'sort_' + sort)
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 8 })

      List({ space: 10 }) {
        ForEach(this.visibleSpots, (item: Spot) => {
          ListItem() {
            SpotRowCard({ spot: item })
          }
        }, (item: Spot) => 'dest_' + item.id.toString())
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: 16, right: 16, bottom: 12 })
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.bg_page'))
  }
}
