import { ExploreView } from '../components/ExploreView';
import { DestinationView } from '../components/DestinationView';
import { TripView } from '../components/TripView';
import { ProfileView } from '../components/ProfileView';

interface TabItem {
  title: string;
  iconOn: Resource;
  iconOff: Resource;
}

@Entry
@Component
struct Index {
  @State currentIndex: number = 0;
  private controller: TabsController = new TabsController();
  private tabs: TabItem[] = [
    {
      title: '探索',
      iconOn: $r('app.media.ic_explore_on'),
      iconOff: $r('app.media.ic_explore_off')
    },
    {
      title: '目的地',
      iconOn: $r('app.media.ic_destination_on'),
      iconOff: $r('app.media.ic_destination_off')
    },
    {
      title: '行程',
      iconOn: $r('app.media.ic_trip_on'),
      iconOff: $r('app.media.ic_trip_off')
    },
    {
      title: '我的',
      iconOn: $r('app.media.ic_profile_on'),
      iconOff: $r('app.media.ic_profile_off')
    }
  ];

  @Builder
  TabBar(item: TabItem, index: number) {
    Column({ space: 3 }) {
      Image(this.currentIndex === index ? item.iconOn : item.iconOff)
        .width(22)
        .height(22)
        .objectFit(ImageFit.Contain)
      Text(item.title)
        .fontSize(10)
        .fontColor(this.currentIndex === index ? $r('app.color.primary') : $r('app.color.text_hint'))
    }
    .width('100%')
    .height(56)
    .justifyContent(FlexAlign.Center)
  }

  build() {
    Tabs({ controller: this.controller, index: this.currentIndex }) {
      TabContent() {
        ExploreView()
      }.tabBar(this.TabBar(this.tabs[0], 0))

      TabContent() {
        DestinationView()
      }.tabBar(this.TabBar(this.tabs[1], 1))

      TabContent() {
        TripView()
      }.tabBar(this.TabBar(this.tabs[2], 2))

      TabContent() {
        ProfileView()
      }.tabBar(this.TabBar(this.tabs[3], 3))
    }
    .vertical(false)
    .barPosition(BarPosition.End)
    .barHeight(56)
    .scrollable(false)
    .onChange((index: number) => {
      this.currentIndex = index;
    })
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.bg_page'))
  }
}
