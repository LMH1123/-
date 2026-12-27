export interface Spot {
  id: number;
  name: string;
  city: string;
  province: string;
  category: string;
  cover: Resource;
  rating: number;
  price: number;
  duration: string;
  openTime: string;
  bestSeason: string;
  tags: string[];
  summary: string;
  highlights: string[];
  heat: number;
}

export interface TripItem {
  spotId: number;
  day: number;
  note: string;
}

export interface CategoryItem {
  name: string;
  iconText: string;
  color: string;
}

export const CATEGORIES: CategoryItem[] = [
  { name: '山水', iconText: '山', color: '#009A88' },
  { name: '海岛', iconText: '海', color: '#1B9DE2' },
  { name: '古镇', iconText: '镇', color: '#C98A4B' },
  { name: '人文', iconText: '文', color: '#825FC9' },
  { name: '美食', iconText: '味', color: '#F0784E' },
  { name: '全部', iconText: '览', color: '#5A93B8' }
];

export const CITY_FILTERS: string[] = ['全部', '山水秘境', '海岛度假', '古城人文', '城市漫游'];

export const SPOTS: Spot[] = [
  {
    id: 1,
    name: '桂林漓江',
    city: '桂林',
    province: '广西',
    category: '山水',
    cover: $r('app.media.cover_guilin'),
    rating: 4.9,
    price: 215,
    duration: '半天 - 1天',
    openTime: '07:40 - 18:00',
    bestSeason: '4月 - 10月',
    tags: ['山水甲天下', '竹筏漂流', '摄影胜地'],
    summary: '漓江两岸青峰林立、碧水蜿蜒，乘一叶竹筏顺流而下，如行于水墨长卷之中，是桂林山水的精华所在。',
    highlights: ['兴坪古镇二十元人民币背景地', '九马画山观景台', '阳朔西街夜游'],
    heat: 98
  },
  {
    id: 2,
    name: '三亚亚龙湾',
    city: '三亚',
    province: '海南',
    category: '海岛',
    cover: $r('app.media.cover_sanya'),
    rating: 4.8,
    price: 0,
    duration: '1天',
    openTime: '全天开放',
    bestSeason: '11月 - 次年4月',
    tags: ['椰林沙滩', '潜水胜地', '亲子友好'],
    summary: '被誉为「东方夏威夷」，洁白的沙滩绵延数公里，海水清澈分层，适合浮潜、日光浴与海滨度假。',
    highlights: ['亚龙湾热带天堂森林公园', '海底世界潜水体验', '落日沙滩漫步'],
    heat: 96
  },
  {
    id: 3,
    name: '张家界国家森林公园',
    city: '张家界',
    province: '湖南',
    category: '山水',
    cover: $r('app.media.cover_zhangjiajie'),
    rating: 4.9,
    price: 227,
    duration: '2天',
    openTime: '08:00 - 17:30',
    bestSeason: '4月 - 6月 / 9月 - 11月',
    tags: ['峰林奇观', '云海', '玻璃栈道'],
    summary: '数千座石英砂岩峰柱拔地而起，云雾缭绕时宛如悬浮仙境，也是《阿凡达》取景灵感来源。',
    highlights: ['袁家界乾坤柱', '天门山玻璃栈道', '金鞭溪徒步'],
    heat: 95
  },
  {
    id: 4,
    name: '布达拉宫',
    city: '拉萨',
    province: '西藏',
    category: '人文',
    cover: $r('app.media.cover_lhasa'),
    rating: 4.9,
    price: 200,
    duration: '半天',
    openTime: '09:00 - 16:00',
    bestSeason: '5月 - 10月',
    tags: ['世界遗产', '高原圣殿', '藏地文化'],
    summary: '依红山而建的宫堡式建筑群，红白相间的墙体在高原蓝天下格外庄严，是拉萨最耀眼的地标。',
    highlights: ['药王山观景台拍50元背景', '白宫与红宫参观', '宗角禄康公园转经'],
    heat: 94
  },
  {
    id: 5,
    name: '黄山风景区',
    city: '黄山',
    province: '安徽',
    category: '山水',
    cover: $r('app.media.cover_huangshan'),
    rating: 4.8,
    price: 190,
    duration: '2天',
    openTime: '07:00 - 17:30',
    bestSeason: '4月 - 11月',
    tags: ['云海日出', '奇松怪石', '五岳归来不看山'],
    summary: '以奇松、怪石、云海、温泉、冬雪「五绝」闻名，清晨登光明顶看云海翻涌，气象万千。',
    highlights: ['迎客松', '光明顶日出', '西海大峡谷'],
    heat: 93
  },
  {
    id: 6,
    name: '杭州西湖',
    city: '杭州',
    province: '浙江',
    category: '山水',
    cover: $r('app.media.cover_xihu'),
    rating: 4.9,
    price: 0,
    duration: '1天',
    openTime: '全天开放',
    bestSeason: '3月 - 5月 / 9月 - 11月',
    tags: ['免费开放', '湖光山色', '江南诗意'],
    summary: '一湖碧水串起苏堤春晓、断桥残雪与雷峰夕照，四季皆有不同景致，漫步湖畔便能感受江南韵味。',
    highlights: ['苏堤骑行', '断桥与白堤', '雷峰塔远眺'],
    heat: 92
  },
  {
    id: 7,
    name: '大理洱海',
    city: '大理',
    province: '云南',
    category: '山水',
    cover: $r('app.media.cover_dali'),
    rating: 4.7,
    price: 0,
    duration: '1 - 2天',
    openTime: '全天开放',
    bestSeason: '3月 - 6月 / 9月 - 11月',
    tags: ['苍山洱海', '环湖骑行', '日落'],
    summary: '背靠苍山、面朝洱海，沿生态廊道骑行，看云影掠过水面，是放慢脚步的绝佳去处。',
    highlights: ['才村码头日出', '喜洲古镇稻田', '双廊日落'],
    heat: 90
  },
  {
    id: 8,
    name: '成都宽窄巷子',
    city: '成都',
    province: '四川',
    category: '美食',
    cover: $r('app.media.cover_chengdu'),
    rating: 4.7,
    price: 0,
    duration: '半天',
    openTime: '全天开放',
    bestSeason: '全年适宜',
    tags: ['川味小吃', '茶馆', '老街巷'],
    summary: '由宽巷子、窄巷子与井巷子组成，青砖灰瓦间藏着茶馆、川菜与小吃，是体验成都慢生活的窗口。',
    highlights: ['盖碗茶与掏耳朵', '担担面与钟水饺', '夜晚灯光街区'],
    heat: 89
  },
  {
    id: 9,
    name: '西安城墙',
    city: '西安',
    province: '陕西',
    category: '人文',
    cover: $r('app.media.cover_xian'),
    rating: 4.8,
    price: 54,
    duration: '半天',
    openTime: '08:00 - 22:00',
    bestSeason: '3月 - 5月 / 9月 - 11月',
    tags: ['古城墙', '骑行环城', '夜景'],
    summary: '中国现存规模最大、保存最完整的古代城垣，登城骑行一圈约 13.7 公里，可俯瞰十三朝古都。',
    highlights: ['永宁门登城', '城墙自行车环游', '南门夜景灯光'],
    heat: 88
  },
  {
    id: 10,
    name: '丽江古城',
    city: '丽江',
    province: '云南',
    category: '古镇',
    cover: $r('app.media.cover_lijiang'),
    rating: 4.7,
    price: 0,
    duration: '1 - 2天',
    openTime: '全天开放',
    bestSeason: '3月 - 6月 / 9月 - 11月',
    tags: ['纳西风情', '雪山远景', '夜色酒吧'],
    summary: '石板路、小桥流水与木楼错落交织，抬眼便见玉龙雪山，清晨静谧、夜晚灯火温柔。',
    highlights: ['大水车与四方街', '木府参观', '狮子山看古城全景'],
    heat: 87
  },
  {
    id: 11,
    name: '苏州拙政园',
    city: '苏州',
    province: '江苏',
    category: '古镇',
    cover: $r('app.media.cover_suzhou'),
    rating: 4.8,
    price: 80,
    duration: '半天',
    openTime: '07:30 - 17:30',
    bestSeason: '3月 - 5月 / 9月 - 11月',
    tags: ['古典园林', '世界遗产', '移步换景'],
    summary: '江南古典园林的代表之作，亭台水榭、曲廊花窗层层借景，一步一景皆见造园巧思。',
    highlights: ['远香堂赏荷', '小飞虹廊桥', '与谁同坐轩'],
    heat: 86
  },
  {
    id: 12,
    name: '长白山天池',
    city: '延边',
    province: '吉林',
    category: '山水',
    cover: $r('app.media.cover_changbai'),
    rating: 4.8,
    price: 105,
    duration: '1天',
    openTime: '08:00 - 16:30',
    bestSeason: '6月 - 9月 / 12月 - 2月',
    tags: ['火山口湖', '冰雪', '温泉'],
    summary: '群峰环抱中的高山湖泊，湖水湛蓝深邃，夏季可观天池全貌，冬季则化身雪国秘境。',
    highlights: ['北景区天池主峰', '长白瀑布', '聚龙温泉群'],
    heat: 85
  }
];

export function getSpotById(id: number): Spot | undefined {
  for (let i = 0; i < SPOTS.length; i++) {
    if (SPOTS[i].id === id) {
      return SPOTS[i];
    }
  }
  return undefined;
}

export function getSpotsByCategory(category: string): Spot[] {
  if (category === '全部') {
    return SPOTS;
  }
  return SPOTS.filter((item: Spot) => item.category === category);
}
