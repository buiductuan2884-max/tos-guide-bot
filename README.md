# Guide Bot cho Tavern of Spear v0.39f

Mod nhắc việc trong game, bằng tiếng Việt: bot đứng ở góc trên bên phải và nhắc bạn trước các sự kiện, lựa chọn quan trọng. Kèm theo bản Việt hoá của game, ai cần thì cài thêm.

Miễn phí, cho bản PC Windows. **Game 18+, mod và bản dịch cũng vậy.** Gói này không kèm game, tải game từ [trang của tác giả](https://fd-caro.itch.io/tavern-of-spear).

## Cài và cập nhật

1. Lưu và tắt game.
2. Bấm Start, gõ `powershell`, Enter.
3. Dán dòng này rồi Enter:

```powershell
irm https://github.com/buiductuan2884-max/tos-guide-bot/releases/latest/download/cai.ps1 | iex
```

Lệnh tự tìm thư mục game rồi hỏi `y/n` cho Guide Bot, sau đó cho bản Việt hoá. Bạn cài một trong hai hay cả hai đều được. Phần nào đã có trong game thì nó hỏi thêm có ghi đè không. Save và các mod khác giữ nguyên.

Có bản mới thì chạy lại đúng dòng đó. Từ Guide Bot 0.4, menu chính tự báo khi Guide Bot hoặc bản Việt hoá có bản mới, bấm vào là chép sẵn lệnh. Muốn biết lệnh làm gì, đọc [cai.ps1](cai.ps1).

## Dùng Guide Bot

Vào menu > Guide Bot để bật tắt bot và chỉnh cách hiện lời nhắc. Chỉnh xong phải bấm Apply.

- Bot chỉ nhắc, không bấm thay bạn. Lời nhắc luôn là tiếng Việt, kể cả khi game để tiếng Anh.
- Gợi ý khi kẹt: sau 1 hoặc 2 ngày trong game không có gì mới, bot hỏi bạn có muốn gợi ý bước tiếp theo không.
- Mở gallery (mặc định tắt): bật lên thì cảnh chưa mở hiện tên nhân vật và bị phủ sương, bấm vào thì game hỏi lại rồi mới cho xem.
- Báo bản mới: mỗi lần mở game, bot tải một file nhỏ ghi số bản từ GitHub, không gửi thông tin của bạn. Không muốn thì tắt ở đây.

Đây là bản thử, còn thiếu:

- Lời nhắc viết cho hướng hai làng hoà thuận, chủ yếu ở phần hai làng. Bot im lặng không có nghĩa là không có gì quan trọng.
- Nút tự lưu vào trang B chưa hoạt động. Hãy tự save như bình thường.
- Gợi ý khi kẹt chỉ có cho truyện chính hai làng tới trận cuối, chưa có cho đường Selye và núi tuyết.

## Bản Việt hoá

Lần đầu cài, game tự chuyển sang tiếng Việt. Đổi ngôn ngữ ở Tùy chỉnh (Preferences) > Ngôn ngữ (Language).

## Cài tay

Tải `GuideBot.zip` hoặc `VietHoa.zip` ở mục [Releases](https://github.com/buiductuan2884-max/tos-guide-bot/releases/latest), giải nén, chép thư mục `game` đè lên thư mục `game` trong chỗ cài game.

Nếu đang có bản Việt hoá cũ, xoá ba file này trong thư mục `game` trước khi chép, không thì lần mở đầu game đứng vài phút: `zz_vietnamese.rpyc`, `tl/Vietnamese/fonts.rpyc`, `tl/Vietnamese/vietnamese_bundle.rpyc`.

## Gỡ Guide Bot

Tắt game, xoá các file tên bắt đầu bằng `zz_guide_` và `guide_` trong thư mục `game`. Save vẫn dùng được.

## Báo lỗi

Mở một Issue, kèm ảnh chụp màn hình, ngày giờ trong game và việc bạn vừa bấm. Nếu game hiện màn hình báo lỗi, gửi thêm `traceback.txt` trong thư mục cài game.

## Credit

- Bản Việt hoá: sửa lại lời thoại, lời kể và lựa chọn trên nền bản dịch 1.3 của perplexity, dùng lại phần mã tiếng Việt của bản đó. Các cảnh 18+ giữ câu của bản 1.3.
- Trò chơi, cốt truyện, nhân vật, hình ảnh và âm thanh thuộc về Caro và đội ngũ Tavern of Spear.
- Font Lora: The Lora Project Authors, giấy phép SIL Open Font License 1.1.

Phi thương mại, không mua bán. Tác giả game hoặc người dịch gốc muốn gỡ thì mở một Issue.
