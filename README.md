# bong88 Backend Specifications Wiki 🚀

Chào mừng bạn đến với Kho lưu trữ Tài liệu Đặc tả kỹ thuật (Specification Wiki) của hệ thống **bong88 Backend**. 

Kho lưu trữ này chứa hàng nghìn tài liệu HTML, đóng vai trò là một bách khoa toàn thư wiki toàn diện, ghi lại toàn bộ lịch sử phát triển, quy tắc nghiệp vụ (business logic), thiết kế cơ sở dữ liệu và đặc tả API của các phân hệ quản trị (Agent/Operator Backend) thuộc hệ thống cá cược bong88 từ năm 2014 đến 2026.

---

## 📌 Tổng quan về Kho lưu trữ

Hệ thống được cấu trúc dưới dạng một trang Wiki tĩnh. Tệp tin [index.html](./index.html) ở thư mục gốc đóng vai trò là **Bảng điều hướng Trung tâm (Central Navigation Hub)**, liên kết trực tiếp đến tất cả các tài liệu đặc tả chi tiết nằm trong các thư mục chuyên trách.

Quy trình phát triển và nghiệp vụ của hệ thống được chia làm **6 Phân hệ chính**:

```mermaid
graph TD
    A[bong88 Backend Spec Wiki] --> B[Settlement <br> NAP - Settlement]
    A --> C[Ticket Voiding <br> Ticket Voiding System]
    A --> D[Reports & DW <br> NAP - Acc Report & NAP - DW]
    A --> E[Operation <br> Operation Working Page]
    A --> F[Risk & Control <br> NAP Risk & Control]
    
    style B fill:#f9f,stroke:#333,stroke-width:2px
    style C fill:#bbf,stroke:#333,stroke-width:2px
    style D fill:#dfd,stroke:#333,stroke-width:2px
    style E fill:#fdd,stroke:#333,stroke-width:2px
    style F fill:#fdb,stroke:#333,stroke-width:2px
```

---

## 📂 Chi tiết các Phân hệ & Tính năng (Core Modules)

### 1. Phân hệ Thanh toán & Hoàn tiền (`NAP - Settlement`)
Chịu trách nhiệm tính toán kết quả trận đấu, kết quả vé cược, thanh toán tiền thắng/thua, cập nhật số dư và xử lý hoàn tiền cho người chơi.
*   **Thanh toán Tự động (Auto Payout & Direct Payout):** Quy trình tự động tính toán và trả thưởng cho nhiều loại thể thao (Soccer, Tennis, Basketball, Cricket, Esports, Table Tennis, Baseball, v.v.).
*   **Quy trình chuẩn SOP (Standard Operating Procedure):** Bao gồm cả hai phiên bản SOP Full (đầy đủ các bước kiểm tra) và SOP Lite (rút gọn dành cho các môn thể thao phụ) phục vụ việc thanh toán/hoàn tiền.
*   **Nghiệp vụ Hoàn tiền nâng cao (Refund & Refund-SDT):** Xử lý hoàn tiền dựa trên trạng thái trận đấu (hoãn, hủy) kết hợp tính năng **Settle Determined Tickets (Refund-SDT)** (chỉ thanh toán các vé đã xác định rõ kết quả như cược Hiệp 1 khi trận đấu bị hủy ở Hiệp 2).
*   **Loại trừ Vé cược (Tickets Exclusion):** Cơ chế bỏ qua hoặc giữ lại các vé cược nghi vấn trong quá trình thanh toán hàng loạt.

### 2. Hệ thống Hủy vé (`Ticket Voiding System - TVS`)
Hệ thống quản lý, giám sát và thực hiện hủy các vé cược không hợp lệ do các sự cố kỹ thuật hoặc hành vi gian lận.
*   **Hủy vé theo nhóm sự cố (Issue-based Voiding):**
    *   *Wrong Odds / Wrong Score / Wrong Market:* Hủy vé khi hệ thống lên nhầm tỷ lệ cược hoặc cập nhật sai tỷ số.
    *   *Danger Accepted / Red Card:* Xử lý vé cược được chấp nhận trong khoảnh khắc nguy hiểm hoặc ngay trước khi có thẻ đỏ.
    *   *Early Kick-Off (EKO):* Hủy các vé cược được đặt sau khi trận đấu thực tế đã bắt đầu.
    *   *Technical Error (TE) & Abnormal Bet:* Tự động phát hiện và hủy hàng loạt vé cược bất thường từ robot hoặc tài khoản Class 4000.
*   **Quy trình Phê duyệt & Truyền thông:** Phê duyệt yêu cầu hủy vé từ Ops/Traders, tự động gửi thông báo qua Email (đa ngôn ngữ Trung, Anh, Việt) và tích hợp hệ thống LetsTalk Alerts để cập nhật trực tiếp trạng thái số dư thành viên bị ảnh hưởng (Negative Balance Warning).

### 3. Phân hệ Báo cáo & Kho dữ liệu (`NAP - Acc Report` & `NAP - DW`)
Hệ thống báo cáo tài chính, hiệu suất vận hành và kho dữ liệu phân tích chuyên sâu.
*   **Báo cáo Doanh thu & Lợi nhuận (Accounting Reports):**
    *   *House Net Income (HNI):* Tính toán doanh thu ròng của nhà cái sau khi trừ thuế (Greenplay), phí bản quyền nhà cung cấp thứ ba, chiết khấu và Min Fee của các Licensee.
    *   *Win Loss Summary & Daily/Monthly Reports:* Thống kê thắng thua chi tiết theo ngày, tháng, tài khoản, loại game, tiền tệ.
*   **Đo lường Hiệu suất Trader (Trader Performance):** Đánh giá hiệu suất của Odds Compilers và Traders theo tuần/tháng, phân tích độ lệch tỷ lệ cược (Juice/Leftover) và hiệu quả cân tiền.
*   **Tự động gửi báo cáo (Automail & Letstalk Integration):** Hệ thống tự động biên soạn và gửi báo cáo định kỳ qua email và chatbot Letstalk cho các cấp Super Master/Master.
*   **Data Warehouse (NAP - DW):** Quản lý cấu trúc dữ liệu lịch sử vé cược lớn, phân tích biên lợi nhuận (Distribution of Margin) và tích hợp các báo cáo từ sảnh game bên thứ ba (Allbet, Pragmatic, Spadegaming, Playtech, v.v.).

### 4. Trang vận hành của Trực ban & Giao việc (`Operation Working Page - OWP`)
Phân hệ điều phối công việc hằng ngày của bộ phận vận hành (OPS) và giao dịch viên (Traders/Live Assistants).
*   **Danh sách trận đấu trực tiếp (Live Game List - LGL & Live Game Assignment - LGA):** Hệ thống cập nhật thời gian thực các trận đấu sắp và đang diễn ra, cho phép tự động hoặc thủ công phân vai trực ban cho Trader và Trợ lý trực tiếp (LA).
*   **Thuật toán tự động phân ca (Auto Assignment):** Tự động sắp xếp ca trực tối ưu cho các ca ngày/đêm dựa trên ngôn ngữ trận đấu, nhóm giải đấu (MJ, M1, CF, Saba, v.v.) và trạng thái nghỉ phép của nhân viên.
*   **Hệ thống Ticket Sự cố (Event Ticket Center):** Kênh giao tiếp và xử lý sự cố trực tuyến tích hợp OWP Chat (dựa trên RocketChat) cho phép Traders báo cáo nhanh các sự cố trận đấu (Live Incident).
*   **Quản lý lịch làm việc (Working Shift Management):** Quản lý ca kíp, tính toán tăng ca (Overtime Report), và tự động đồng bộ hóa lịch làm việc với 5 hệ thống HRM khác nhau.

### 5. Phân hệ Quản trị Rủi ro & Kiểm soát (`NAP Risk & Control`)
Bộ công cụ tối mật giúp bảo vệ hệ thống trước các biến động lớn và giới hạn tổn thất tối đa.
*   **Giới hạn Thắng/Thua (Win/Loss Limit Control):** Cơ chế tự động khóa sảnh cược hoặc tài khoản khi đạt giới hạn thắng/thua tối đa trong ngày (Company Win/Loss Limit, Currency Win Limit).
*   **Giới hạn cược từng lượt (Game Round Bet Limit):** Kiểm soát hạn mức cược trên mỗi lượt quay/chia bài đối với RNG và Live Casino.
*   **Hệ thống ngắt khẩn cấp (Fail-Safe System):** Tự động vô hiệu hóa các sản phẩm game bị lỗi hệ thống hoặc bị tấn công để giảm thiểu rủi ro tài chính.

---

## 📈 Quy luật Đặt tên & Tổ chức Tài liệu

Các tệp đặc tả được đặt tên theo quy chuẩn chặt chẽ nhằm phản ánh **thời gian đưa ra yêu cầu** và **mã số nhiệm vụ** trong hệ thống quản lý dự án (Jira/Redmine):

| Định dạng Tên Tệp | Ý nghĩa | Ví dụ thực tế |
| :--- | :--- | :--- |
| `YYYYMM-_[Tên_Tính_Năng].html` | Yêu cầu cải tiến hoặc dự án mới theo Tháng/Năm | `202111-_Soccer-_New_Event_Status.html` |
| `(YYYYMM-#ID)_[Tên_Tính_Năng].html` | Quy trình payout tự động gắn kèm ID Task | `(202310-#195768)_Auto_Payout_Process_2-_Cricket.html` |
| `00-[Tên_Bộ_Môn].html` | Tài liệu đặc tả gốc/tiêu chuẩn chung | `01-_Soccer.html`, `02-_Basketball.html` |
| `Z-[Trạng_Thái].html` | Các tài liệu lưu trữ, nháp hoặc bị hủy | `Z-_Cancelled_Request.html`, `Z-_Notes.html` |

> [!NOTE]
> Tài liệu wiki trải dài từ năm **2014** đến **2026**. Sự dịch chuyển từ các tài liệu sơ khởi (2014-2015) sang các đặc tả kiến trúc phân tán đa DB (Scale Out DBTrans - 2022) và cập nhật AI/Auto Payout (2025-2026) phản ánh rõ nét sự phát triển vượt bậc về mặt công nghệ của hệ thống backend bong88.

---

## 🛠️ Hướng dẫn Sử dụng & Đọc Tài liệu

1. **Mở Bản đồ Wiki:**
   Mở trực tiếp tệp [index.html](./index.html) bằng bất kỳ trình duyệt web nào (Chrome, Edge, Firefox). Bản đồ này chứa các liên kết nhanh được sắp xếp theo cấu trúc phân thư mục rõ ràng.
2. **Tra cứu Quy trình Nghiệp vụ:**
   * Nếu cần tra cứu về nghiệp vụ tính tiền thắng thua: Truy cập thư mục [NAP - Settlement](./NAP%20-%20Settlement).
   * Nếu cần xử lý tranh chấp vé cược hoặc sự cố trận đấu: Truy cập thư mục [Ticket Voiding System](./Ticket%20Voiding%20System).
   * Nếu cần tìm hiểu về luồng đồng bộ ca trực trader: Truy cập thư mục [Operation Working Page](./Operation%20Working%20Page).
3. **Tra cứu Cấu trúc Database:**
   Tham khảo các tài liệu chuyên biệt như `Database_Structure.html` hoặc `GameRoundBetLimitControl_DBStructure.html` nằm trong các thư mục tương ứng để xem lược đồ (schema) và mô tả thực thể liên quan.

---

&copy; **Nexdev Wiki Team** - Tài liệu mật sử dụng nội bộ của Đội ngũ Phát triển Hệ thống bong88 Backend.
