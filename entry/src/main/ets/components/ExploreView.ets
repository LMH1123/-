import { CATEGORIES, CategoryItem, SPOTS, Spot } from '../model/TravelData';
import { KEY_FAVORITES } from '../model/TravelStore';
import { openSpotDetail } from '../utils/RouterHelper';
import { SpotGridCard, SpotRowCard } from './SpotCard';

@Component
export struct ExploreView {
  @State keyword: string = '';
  @State selectedCategory: string = '全部';
  @StorageLink(KEY_FAVORITES) favorites: number[] = [];
  private banners: Spot[] = [SPOTS[0], SPOTS[1], SPOTS[3]];

  private get filteredSpots(): Spot[] {
    const key: string = this.keyword.trim();
    return SPOTS.filter((item: Spot) => {
      const matchCategory: boolean = this.selectedCategory === '全部' ||
        item.category === this.selectedCategory;
      const matchKey: boolean = key.length === 0 ||
        item.name.indexOf(key) >= 0 ||
        item.city.indexOf(key) >= 0 ||
        item.province.indexOf(key) >= 0 ||
        item.tags.some((tag: string) => tag.indexOf(key) >= 0);
      return matchCategory && matchKey;
    });
  }

  @Builder
  BannerCard(spot: Spot) {
    Stack({ alignContent: Alignment.BottomStart }) {
      Image(spot.cover)
        .width('100%')
        .height(176)
        .objectFit(ImageFit.Cover)
        .borderRadius(14)

      Column({ space: 4 }) {
        Text(spot.province + ' · ' + spot.city)
          .fontSize(11)
          .fontColor('#E6F5F2')
        Text(spot.name)
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
        Text(spot.tags[0])
          .fontSize(11)
          .fontColor('#E0EAE8')
      }
      .alignItems(HorizontalAlign.Start)
      .padding({ left: 16, right: 16, bottom: 16 })
    }
    .width('100%')
    .height(176)
    .borderRadius(14)
    .onClick(() => {
      openSpotDetail(this.getUIContext(), spot.id);
    })
  }

  build() {
    Scroll() {
      Column({ space: 16 }) {
        // Header & search
        Column({ space: 12 }) {
          Row() {
            Column({ space: 2 }) {
              Text('途见 · 发现世界')
                .fontSize(22)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.text_primary'))
              Text('把想去的地方，变成下一程')
                .fontSize(11)
                .fontColor($r('app.color.text_secondary'))
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)
          }
          .width('100%')

          Search({ placeholder: '搜索景点、城市或标签', value: this.keyword })
            .width('100%')
            .height(40)
            .backgroundColor('#EDF2F3')
            .borderRadius(20)
            .onChange((value: string) => {
              this.keyword = value;
            })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 12 })

        if (this.keyword.trim().length > 0 || this.selectedCategory !== '全部') {
          Column({ space: 12 }) {
            Row() {
              Text('筛选结果')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.text_primary'))
              Blank()
              Text(this.filteredSpots.length.toString() + ' 个目的地')
                .fontSize(12)
                .fontColor($r('app.color.text_secondary'))
            }
            .width('100%')

            ForEach(this.filteredSpots, (item: Spot) => {
              SpotRowCard({ spot: item })
            }, (item: Spot) => 'search_' + item.id.toString())
          }
          .width('100%')
          .padding({ left: 16, right: 16 })
        } else {
          // Category shortcuts
          Column({ space: 10 }) {
            Text('想去哪一类')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
              .width('100%')

            Row() {
              ForEach(CATEGORIES, (item: CategoryItem) => {
                Column({ space: 6 }) {
                  Column() {
                    Text(item.iconText)
                      .fontSize(17)
                      .fontWeight(FontWeight.Bold)
                      .fontColor(Color.White)
                  }
                  .width(44)
                  .height(44)
                  .borderRadius(22)
                  .backgroundColor(item.color)
                  .justifyContent(FlexAlign.Center)

                  Text(item.name)
                    .fontSize(11)
                    .fontColor($r('app.color.text_secondary'))
                }
                .onClick(() => {
                  this.selectedCategory = item.name;
                })
              }, (item: CategoryItem) => 'cat_' + item.name)
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)
          }
          .width('100%')
          .padding({ left: 16, right: 16 })

          // Featured swiper
          Column({ space: 10 }) {
            Text('编辑精选')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
              .width('100%')

            Swiper() {
              ForEach(this.banners, (item: Spot) => {
                this.BannerCard(item)
              }, (item: Spot) => 'banner_' + item.id.toString())
            }
            .width('100%')
            .height(176)
            .autoPlay(true)
            .interval(4000)
            .indicator(true)
          }
          .width('100%')
          .padding({ left: 16, right: 16 })

          // Popular grid
          Column({ space: 10 }) {
            Row() {
              Text('热门目的地')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.text_primary'))
              Blank()
              Text('收藏 ' + this.favorites.length.toString())
                .fontSize(11)
                .fontColor($r('app.color.text_secondary'))
            }
            .width('100%')

            Grid() {
              ForEach(SPOTS, (item: Spot) => {
                GridItem() {
                  SpotGridCard({ spot: item })
                }
              }, (item: Spot) => 'grid_' + item.id.toString())
            }
            .columnsTemplate('1fr 1fr')
            .columnsGap(10)
            .rowsGap(10)
            .width('100%')
          }
          .width('100%')
          .padding({ left: 16, right: 16 })

          // Travel note teaser
          Column({ space: 6 }) {
            Text('出行小贴士')
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.text_primary'))
            Text('高原地区注意防晒与保暖，提前预约热门景点门票；把心仪目的地加入「行程」，即可自动汇总门票预算与途经城市。')
              .fontSize(12)
              .fontColor($r('app.color.text_secondary'))
              .lineHeight(20)
          }
          .width('100%')
          .padding(16)
          .backgroundColor($r('app.color.primary_light'))
          .borderRadius(12)
          .alignItems(HorizontalAlign.Start)
          .margin({ left: 16, right: 16 })
        }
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
