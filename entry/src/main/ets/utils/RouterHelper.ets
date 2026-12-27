import { UIContext } from '@kit.ArkUI';

export function openSpotDetail(uiContext: UIContext, spotId: number): void {
  uiContext.getRouter().pushUrl({
    url: 'pages/SpotDetail',
    params: { spotId: spotId }
  }, (err: BusinessError) => {
    if (err.code) {
      console.error(`Failed to open detail page. Code: ${err.code}, message: ${err.message}`);
    }
  });
}
