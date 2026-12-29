// SplatAtlas：HarmonyOS 7 3DGS 端侧重建界面示例（点云数量与耗时为离线模拟数据）

interface Splat {
  x: number;
  y: number;
  size: number;
  color: string;
  alpha: number;
}

const SPLATS: Splat[] = [
  { x: 74, y: 154, size: 28, color: '#5EEAD4', alpha: 0.85 },
  { x: 92, y: 132, size: 22, color: '#2DD4BF', alpha: 0.72 },
  { x: 112, y: 116, size: 20, color: '#99F6E4', alpha: 0.9 },
  { x: 134, y: 108, size: 26, color: '#FDE68A', alpha: 0.76 },
  { x: 152, y: 122, size: 18, color: '#F6C453', alpha: 0.7 },
  { x: 168, y: 142, size: 24, color: '#FCA5A5', alpha: 0.62 },
  { x: 104, y: 164, size: 18, color: '#A7F3D0', alpha: 0.7 },
  { x: 132, y: 156, size: 30, color: '#5EEAD4', alpha: 0.34 },
  { x: 154, y: 168, size: 22, color: '#FDE68A', alpha: 0.45 },
  { x: 82, y: 182, size: 16, color: '#2DD4BF', alpha: 0.62 },
  { x: 118, y: 186, size: 20, color: '#99F6E4', alpha: 0.55 },
  { x: 146, y: 192, size: 16, color: '#F6C453', alpha: 0.5 },
  { x: 172, y: 184, size: 18, color: '#5EEAD4', alpha: 0.42 },
  { x: 64, y: 168, size: 12, color: '#A7F3D0', alpha: 0.56 },
  { x: 190, y: 156, size: 12, color: '#FCA5A5', alpha: 0.5 }
];

@Entry
@Component
struct Index {
  @State built: boolean = false;
  @State frames: number = 24;
  @State progress: number = 0;
  @State status: string = '等待触发：24 张环绕照片还没开始融合';

  private run(): void {
    this.built = true;
    this.frames = 24;
    this.progress = 100;
    this.status = '端侧重建完成：86,400 个高斯点已写入本地缓存';
  }

  @Builder
  Header() {
    Column({ space: 6 }) {
      Row() {
        Text('SPLAT ATLAS / 3DGS')
          .fontSize(10)
          .letterSpacing(1.5)
          .fontColor('#5EEAD4')
        Blank()
        Text('ON-DEVICE')
          .fontSize(8)
          .fontWeight(FontWeight.Bold)
          .fontColor('#042F2E')
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor('#5EEAD4')
          .borderRadius(10)
      }
      .width('100%')
      Text('把一圈照片，压成一撮高斯点')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#ECFEFF')
      Text('3DGS 端侧重建沙盘：不联网、不上传原图，在手机里把多视角画面融成可旋转的点云。')
        .fontSize(10)
        .fontColor('#8BB7B4')
        .lineHeight(16)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  Viewport() {
    Column({ space: 8 }) {
      Row() {
        Text('重建视口')
          .fontSize(11)
          .fontWeight(FontWeight.Bold)
          .fontColor('#D5F5EF')
        Blank()
        Text(this.built ? '86,400 splats' : '0 splats')
          .fontSize(9)
          .fontColor(this.built ? '#5EEAD4' : '#5F8584')
      }
      .width('100%')

      Stack({ alignContent: Alignment.Center }) {
        // 底座椭圆与轴线
        Row().width(190).height(16).borderRadius(8).backgroundColor('#123C3D').position({ x: 35, y: 194 })
        Row().width(2).height(36).backgroundColor('#1E5A5A').position({ x: 129, y: 168 })
        ForEach(SPLATS, (dot: Splat) => {
          Column()
            .width(dot.size)
            .height(dot.size * 0.72)
            .borderRadius(dot.size)
            .backgroundColor(dot.color)
            .opacity(this.built ? dot.alpha : 0.16)
            .position({ x: dot.x, y: dot.y })
        }, (dot: Splat, i: number) => i.toString())

        // 取景框四角
        Text('+')
          .fontSize(18)
          .fontColor('#2B6A68')
          .position({ x: 16, y: 12 })
        Text('+')
          .fontSize(18)
          .fontColor('#2B6A68')
          .position({ x: 238, y: 12 })
        Text('+')
          .fontSize(18)
          .fontColor('#2B6A68')
          .position({ x: 16, y: 204 })
        Text('+')
          .fontSize(18)
          .fontColor('#2B6A68')
          .position({ x: 238, y: 204 })

        Column({ space: 4 }) {
          Text(this.built ? '重建完成' : '等待采样')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor(this.built ? '#ECFEFF' : '#8BB7B4')
          Text(this.built ? 'Φ 高斯核已落位' : '点击下方按钮开始模拟')
            .fontSize(8)
            .fontColor('#77A9A7')
        }
        .padding({ left: 12, right: 12, top: 8, bottom: 8 })
        .backgroundColor('#061C1DDD')
        .borderRadius(12)
        .position({ x: 75, y: 98 })
      }
      .width(260)
      .height(240)
      .backgroundColor('#082427')
      .borderRadius(22)
      .border({ width: 1, color: '#1B4A4D' })

      Row({ space: 8 }) {
        Column({ space: 2 }) {
          Text('输入帧')
            .fontSize(8)
            .fontColor('#76A3A1')
          Text(this.frames.toString() + ' 张')
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FDE68A')
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
        .padding({ left: 10, right: 10, top: 8, bottom: 8 })
        .backgroundColor('#0D2B2E')
        .borderRadius(12)

        Column({ space: 2 }) {
          Text('高斯点数')
            .fontSize(8)
            .fontColor('#76A3A1')
          Text(this.built ? '86,400' : '待生成')
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .fontColor('#5EEAD4')
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
        .padding({ left: 10, right: 10, top: 8, bottom: 8 })
        .backgroundColor('#0D2B2E')
        .borderRadius(12)

        Column({ space: 2 }) {
          Text('端侧耗时')
            .fontSize(8)
            .fontColor('#76A3A1')
          Text(this.built ? '2.8 s' : '—')
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FCA5A5')
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
        .padding({ left: 10, right: 10, top: 8, bottom: 8 })
        .backgroundColor('#0D2B2E')
        .borderRadius(12)
      }
      .width('100%')
    }
    .width('100%')
    .padding(14)
    .backgroundColor('#0B2729')
    .borderRadius(22)
    .border({ width: 1, color: '#1B4A4D' })
  }

  @Builder
  Control() {
    Column({ space: 10 }) {
      Row({ space: 8 }) {
        Text(this.built ? '已缓存' : '本地缓存')
          .fontSize(10)
          .fontColor('#A7D8D2')
        Blank()
        Text(this.progress.toString() + '%')
          .fontSize(11)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FDE68A')
      }
      .width('100%')
      Stack({ alignContent: Alignment.Start }) {
        Row().width('100%').height(6).borderRadius(3).backgroundColor('#123C3D')
        Row().width(this.progress.toString() + '%').height(6).borderRadius(3).backgroundColor('#5EEAD4')
      }
      .width('100%')
      .height(6)

      Button(this.built ? '已完成 · 再扫一遍' : '开始重建')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor('#042F2E')
        .backgroundColor('#5EEAD4')
        .height(44)
        .width('100%')
        .borderRadius(14)
        .onClick(() => {
          this.run();
        })

      Text('示例只演示重建前后界面如何切换，真实 3DGS 端侧重建需要相机多视角采集、位姿估计、高斯优化与渲染管线，资源开销远高于此页面。')
        .fontSize(9)
        .lineHeight(14)
        .fontColor('#7CAAA7')
        .width('100%')
    }
    .width('100%')
    .padding(14)
    .backgroundColor('#0D2B2E')
    .borderRadius(18)
    .border({ width: 1, color: '#1B4A4D' })
  }

  build() {
    Scroll() {
      Column({ space: 11 }) {
        this.Header()
        this.Viewport()
        this.Control()
        Text(this.status)
          .fontSize(9)
          .fontColor('#99F6E4')
          .width('100%')
          .textAlign(TextAlign.Center)
          .padding({ left: 10, right: 10, top: 8, bottom: 8 })
          .backgroundColor('#0D2B2E')
          .borderRadius(12)
        Text('SplatAtlas · HarmonyOS 7 · API 20 · 3DGS 端侧重建模拟')
          .fontSize(8)
          .fontColor('#4F7C7A')
          .width('100%')
          .textAlign(TextAlign.Center)
          .padding({ bottom: 14 })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 48, bottom: 18 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#061C1D')
  }
}