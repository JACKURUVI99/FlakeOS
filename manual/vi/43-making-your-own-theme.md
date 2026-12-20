# Tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/flakeos/themes`. Trái tim của nó là một tệp màu, `colors.toml`, được FlakeOS biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó áp dụng theme. Chỉ cần theme của bạn nằm trong thư mục đó, nó sẽ xuất hiện trong menu chọn theme.

Có hai cách để tạo một theme:

- **Thủ công.** Sao chép một trong các theme hiện có làm nền tảng (xem trong `/usr/share/flakeos/themes`), rồi chỉnh sửa tùy thích.
- **Bằng Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng giao diện GUI dễ chịu để thử nghiệm màu sắc và tìm hình nền. Khởi động nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### `colors.toml` áp dụng theme cho những gì

Tệp chính bạn phải chỉnh sửa là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ FlakeOS shell (thanh trên cùng, menu, thông báo, OSD và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode và Obsidian
- Các ứng dụng Qt, biểu tượng ứng dụng, phương thức nhập và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang tạo một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho tất cả các ứng dụng. (Thả một tệp rỗng có tên `light.mode` vào thư mục gốc của theme cũng có tác dụng.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động và màn hình đăng nhập vẽ logo FlakeOS bằng màu `accent` của theme trên nền `background` của nó, với trường mật khẩu bằng màu `foreground` và `red` khi nhập sai mật khẩu. Bạn không cần cung cấp thêm gì cho chúng, và `unlock.png` hoặc `preview-unlock.png` của theme không được sử dụng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên giao diện mặc định của FlakeOS bất kể theme nào.

### Áp dụng theme cho các ứng dụng FlakeOS không bao phủ

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy FlakeOS áp dụng theme cho nó bằng một template. Thả một tệp vào `~/.config/flakeos/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng với phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu làm các placeholder. Mỗi khi bạn chuyển theme, tệp sẽ được tạo lại với màu của theme đó.

Có một tệp `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép. Nó liệt kê mọi biến bạn có thể dùng, cộng với các modifier `_strip` và `_rgb` dành cho các ứng dụng muốn màu của chúng không có `#` hoặc dưới dạng RGB thập phân. Template của bạn được ưu tiên hơn template của chính FlakeOS, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp sẵn được áp dụng theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó trên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Install > Style > Theme_ trong menu FlakeOS (`Super + Space`) với URL đó.

Đặt tên repo là `flakeos-[themename]-theme`, và theme sẽ hiển thị đúng chỉ là `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có các quy tắc dành cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+` và `-`.
- Chữ hoa sẽ được chuyển thành chữ thường cho bạn.
- Bất kỳ ký tự nào khác, như dấu cách, dấu ngoặc kép hoặc ký tự không phải tiếng Anh, đều bị từ chối tại thời điểm cài đặt.

Vì vậy `flakeos-tokyo-night-theme`, `flakeos-flexoki_light-theme` và `flakeos-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang các theme bổ sung](https://flakeos.org/themes/) bằng cách gửi pull request tới [repo flakeos-site](https://github.com/omacom-io/flakeos-site).

### Theme đã cài đặt có thể chứa những gì

Cài đặt theme của người khác nên thay đổi diện mạo desktop của bạn, không bao giờ thay đổi những gì nó chạy. Vì vậy FlakeOS đối xử với hai loại theme theo cách khác nhau:

- **Theme bạn tự viết** trong `~/.config/flakeos/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và FlakeOS áp dụng tất cả.
- **Theme được cài đặt từ repo của người khác** bằng `flakeos theme install` giữ lại mọi thứ thuộc về màu sắc, và mất đi số ít tệp sẽ chạy code trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và lý do:

| File | Why it's dropped |
| --- | --- |
| Bất kỳ tệp `.lua` nào | `hyprland.lua` của một theme là Lua mà compositor của bạn chạy khi đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal chỉ định chương trình mà terminal của bạn khởi động |
| `vscode.json` | Nó chỉ định một extension VSCode để cài đặt |

Mọi thứ khác vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền và bản xem trước đều được giữ lại. Chỉ những gì bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó xoay quanh những tệp đó.

FlakeOS phân biệt hai loại này bằng việc theme có repo git riêng bên trong nó hay không, đó là thứ `flakeos theme install` để lại khi nó clone.
