-- Seed công khai ngân hàng bài luyện: 20 bài.
-- Không chứa test ẩn, lời giải giáo viên hay khóa bí mật.

insert into public.problems (
  id, topic_id, title, statement, input_format, output_format, constraints,
  sample_tests, time_limit_ms, memory_limit_kb, starter_code, is_published,
  source_province, source_year_label, source_exam, source_grade, source_url, algorithm_tags, difficulty
) values
  ('province-ca-mau-2023-2024-du-lich', 'medium-15', '[Cà Mau 2023-2024] Du lịch', 'Có N địa điểm và M con đường hai chiều đã có. Với mỗi truy vấn x, xét độc lập: cần xây thêm ít nhất bao nhiêu con đường (nối hai địa điểm bất kỳ) để tồn tại một nhóm địa điểm liên thông với nhau gồm ít nhất x địa điểm. In đáp án cho mọi truy vấn.', 'Dòng 1 chứa N, M, Q. M dòng tiếp theo, mỗi dòng chứa hai số i, j cho biết đã có đường trực tiếp giữa i và j. Dòng cuối chứa Q số x1..xQ.', 'In Q số nguyên t1..tQ cách nhau bởi dấu cách, ti là số đường cần xây thêm ít nhất cho truy vấn thứ i.', '1 ≤ N, M, Q ≤ 10^5; 1 ≤ i, j ≤ N; 1 ≤ xi ≤ N.', '[{"input":"10 6 3\n1 2\n5 4\n6 7\n10 8\n7 8\n3 4\n5 10 4\n","output":"1 3 0\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'Cà Mau', '2023-2024', 'HSG Tin học lớp 10, 11 cấp tỉnh (Bài 4 - Du lịch)', '10, 11', 'https://www.vietnamson.com/giai-de/hsg-thpt-ca-mau/hsg-thpt-ca-mau-2023-2024-bai-4-du-lich.html', array['DSU', 'Thành phần liên thông', 'Tìm kiếm nhị phân', 'Tổng tiền tố']::text[], 'Trung bình'),
  ('province-ca-mau-2023-2024-phan-thuong', 'medium-21', '[Cà Mau 2023-2024] Phần thưởng', 'Cho dãy gồm n số nguyên dương. Giá trị của một số là tổng tất cả các ước dương của nó. Hãy in ra số trong dãy có giá trị lớn nhất. Dữ liệu bảo đảm số đạt giá trị lớn nhất là duy nhất, dù có thể xuất hiện nhiều lần.', 'Dòng 1 chứa số nguyên dương n. Dòng 2 chứa n số nguyên dương a1..an.', 'In ra một số nguyên là số có tổng các ước lớn nhất.', '1 ≤ n ≤ 10^6; 1 ≤ ai ≤ 10^7.', '[{"input":"4\n2 4 10 9\n","output":"10\n"},{"input":"4\n10 11 12 13\n","output":"12\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'Cà Mau', '2023-2024', 'HSG Tin học lớp 10, 11 cấp tỉnh (Bài 1 - Phần thưởng)', '10, 11', 'https://www.vietnamson.com/giai-de/hsg-thpt-ca-mau/hsg-thpt-ca-mau-2023-2024-bai-1-phan-thuong.html', array['Số học', 'Sàng', 'Tổng ước']::text[], 'Trung bình'),
  ('province-ca-mau-2025-2026-chia-keo', 'advanced-11', '[Cà Mau 2025-2026] Chia kẹo', 'Cho n, k, M. Đếm số cách viết n thành tổng của k số nguyên dương đôi một khác nhau a1 < a2 < ... < ak sao cho ước chung lớn nhất của k số là lớn nhất có thể. Gọi số cách là C (C = 0 nếu không có cách nào), hãy in C mod M.', 'Một dòng chứa ba số nguyên dương n, k, M.', 'In ra một số nguyên là C mod M.', '1 ≤ n ≤ 10^9; 1 ≤ k ≤ 10; 1 ≤ M ≤ 10^9 + 9.', '[{"input":"20 3 100\n","output":"4\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'Cà Mau', '2025-2026', 'HSG Tin học THPT cấp tỉnh (Bài 3 - Chia kẹo)', 'THPT', 'https://www.vietnamson.com/giai-de/tong-hop-hsg-thpt-2025-2026/ca-mau-hsg-thpt-ca-mau-2025-2026-bai-3-chia-keo.html', array['Số học', 'Phân hoạch', 'Đếm tổ hợp']::text[], 'Khó'),
  ('province-can-tho-2023-2024-bai-3-bieu-thuc', 'medium-21', 'Biểu thức (Cần Thơ 2023-2024)', 'Cho dãy A gồm m số, dãy B gồm n số và số k. Biết tích các số của A chia hết cho tích các số của B. Hãy tính thương của hai tích đó modulo k.', 'Dòng 1: m n k. Dòng 2: m số của A. Dòng 3: n số của B.', 'Một số nguyên là kết quả modulo k.', '1 ≤ m, n ≤ 10^5; 1 ≤ k ≤ 10^9; các số của A và B thuộc [1, 10^5]; tích A chia hết cho tích B.', '[{"input":"5 4 7\n3 5 6 4 5\n5 4 5 3\n","output":"6\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Cần Thơ', '2023-2024', 'HSG THPT, GDTX cấp thành phố Cần Thơ 2023-2024 (15/03/2024) - Bài 3', 'THPT', 'https://www.vietnamson.com/giai-de/tong-hop-hsg-thpt-2023-2024/can-tho-hsg-thpt-can-tho-2023-2024-bai-3-bieu-thuc.html', array['Phân tích thừa số nguyên tố', 'Sàng nguyên tố', 'Lũy thừa modulo']::text[], 'Trung bình'),
  ('province-can-tho-2023-2024-bai-4-so-dep', 'medium-20', 'Số đẹp (Cần Thơ 2023-2024)', 'Cho c_i là số lần xuất hiện của chữ số i (1..9). Đếm các số dùng đúng các chữ số đó sao cho, với mỗi chữ số i có mặt, sau vị trí xuất hiện cuối cùng của i không còn chữ số nào nhỏ hơn i. In số lượng modulo 1000000007.', 'Một dòng gồm chín số nguyên c_1 c_2 ... c_9.', 'Một số nguyên là số lượng cần đếm modulo 1000000007.', '0 ≤ c_i ≤ 10^5; có ít nhất một c_i > 0.', '[{"input":"2 2 0 1 0 0 0 0 0\n","output":"3\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Cần Thơ', '2023-2024', 'HSG THPT, GDTX cấp thành phố Cần Thơ 2023-2024 (15/03/2024) - Bài 4', 'THPT', 'https://www.vietnamson.com/giai-de/hsg-thpt-can-tho/hsg-thpt-can-tho-2023-2024-bai-4-so-dep.html', array['Tổ hợp', 'Giai thừa modulo', 'Nghịch đảo modulo']::text[], 'Trung bình'),
  ('province-can-tho-2023-2024-bai-1-thanh-vien-dac-biet', 'basic-07', 'Thành viên đặc biệt (Cần Thơ 2023-2024)', 'Cho n cân nặng. Đúng một giá trị xuất hiện một lần, mọi giá trị còn lại xuất hiện ít nhất hai lần. Hãy in giá trị xuất hiện một lần đó.', 'Dòng 1: n. Dòng 2: n số nguyên a_i.', 'Một số nguyên là giá trị duy nhất xuất hiện đúng một lần.', '1 ≤ n ≤ 10^2; 1 ≤ a_i ≤ 10^3. Dữ liệu bảo đảm đúng một giá trị xuất hiện một lần.', '[{"input":"6\n60 40 40 55 60 60\n","output":"55\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Cần Thơ', '2023-2024', 'HSG THPT, GDTX cấp thành phố Cần Thơ 2023-2024 (15/03/2024) - Bài 1', 'THPT', 'https://www.vietnamson.com/giai-de/hsg-thpt-can-tho/hsg-thpt-can-tho-2023-2024-bai-1-thanh-vien-dac-biet.html', array['Mảng đếm', 'Đếm tần suất']::text[], 'Dễ'),
  ('province-can-tho-2023-2024-bai-5-van-chuyen', 'medium-01', 'Vận chuyển (Cần Thơ 2023-2024)', 'Có N gói hàng trên trục số, gói i ở tọa độ x_i và cần giao tới y_i. Xe xuất phát từ 0, sức chứa không giới hạn, phải nhận rồi giao mọi gói (thứ tự tùy ý) và kết thúc tại tọa độ L. Hãy tìm quãng đường ngắn nhất.', 'Dòng 1: N L. N dòng tiếp theo, mỗi dòng ghi x_i y_i.', 'Một số nguyên là quãng đường ngắn nhất.', '1 ≤ N ≤ 10^5; 1 ≤ L ≤ 10^9; 1 ≤ x_i, y_i ≤ L.', '[{"input":"4 10\n1 3\n6 8\n9 7\n5 2\n","output":"20\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Cần Thơ', '2023-2024', 'HSG THPT, GDTX cấp thành phố Cần Thơ 2023-2024 (15/03/2024) - Bài 5', 'THPT', 'https://tritrang.dev/problem/thpt24-ct-b5/pdf', array['Sắp xếp', 'Hợp đoạn thẳng', 'Tham lam']::text[], 'Trung bình'),
  ('province-can-tho-2023-2024-bai-2-doan-dep', 'basic-06', 'Đoạn đẹp (Cần Thơ 2023-2024)', 'Cho dãy n số nguyên dương. Một đoạn liên tiếp là đẹp nếu không có hai phần tử kề nhau cùng chẵn hoặc cùng lẻ. Hãy tìm độ dài đoạn đẹp dài nhất.', 'Dòng 1: n. Dòng 2: n số nguyên dương.', 'Một số nguyên là độ dài lớn nhất tìm được.', '1 ≤ n ≤ 10^5; mỗi số ≤ 10^9.', '[{"input":"5\n1 2 3 2 4\n","output":"4\n"},{"input":"5\n2 4 6 8 10\n","output":"1\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Cần Thơ', '2023-2024', 'HSG THPT, GDTX cấp thành phố Cần Thơ 2023-2024 (15/03/2024) - Bài 2', 'THPT', 'https://www.vietnamson.com/giai-de/hsg-thpt-can-tho/hsg-thpt-can-tho-2023-2024-bai-2-doan-dep.html', array['Mảng một chiều', 'Quét tuyến tính', 'Chẵn lẻ']::text[], 'Dễ'),
  ('province-an-giang-2022-2023-chuoi-con-khong-trung', 'basic-20', '[An Giang 2022-2023] Chuỗi con không trùng nhau dài nhất', 'Cho chuỗi S. Tìm chuỗi con liên tiếp dài nhất của S mà không có ký tự nào lặp lại. Nếu có nhiều chuỗi con cùng độ dài lớn nhất, in chuỗi con xuất hiện đầu tiên (ở vị trí trái nhất).', 'Một dòng chứa chuỗi S.', 'In chuỗi con liên tiếp không trùng ký tự dài nhất; nếu hòa, in chuỗi xuất hiện đầu tiên.', 'Độ dài của S không quá 1440 ký tự; S không chứa ký tự đặc biệt.', '[{"input":"abcbcadeF\n","output":"bcadeF\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'An Giang', '2022-2023', 'HSG Tin học THPT cấp tỉnh (Bài 2)', 'THPT', 'https://oj.uniedu.vn/problem/bai2_hsg_thpt_angiang_2023', array['Xâu ký tự', 'Hai con trỏ', 'Cửa sổ trượt']::text[], 'Dễ'),
  ('province-an-giang-2022-2023-hop-so-dong-nguyen-to', 'basic-13', '[An Giang 2022-2023] Hợp số đồng nguyên tố', 'Hai số tự nhiên được gọi là đồng nguyên tố theo nghĩa của bài nếu chúng có cùng tập hợp các ước nguyên tố. Cho M và N, xét các số trong đoạn giữa M và N, tìm mọi cặp (a, b) với a < b có cùng tập hợp ước nguyên tố. Để kết quả xác định, các cặp được in theo thứ tự tăng dần của b, nếu b bằng nhau thì theo a tăng dần.', 'Một dòng chứa hai số nguyên M, N.', 'Dòng đầu in số lượng cặp tìm được (0 nếu không có). Mỗi dòng tiếp theo in một cặp a b theo thứ tự đã nêu.', '1 < M, N < 10^6.', '[{"input":"10 20\n","output":"2\n12 18\n10 20\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'An Giang', '2022-2023', 'HSG Tin học THPT cấp tỉnh (Bài 1)', 'THPT', 'https://oj.uniedu.vn/problem/bai1_hsg_thpt_angiang_2023', array['Sàng nguyên tố', 'Phân tích thừa số', 'Nhóm theo ước nguyên tố']::text[], 'Trung bình'),
  ('province-an-giang-2025-2026-bienddoi', 'basic-10', '[An Giang 2025-2026] Biến đổi dãy số', 'Cho dãy A gồm N số nguyên dương và hai số X, Y. Cộng X vào mỗi phần tử lẻ, trừ Y khỏi mỗi phần tử chẵn. In dãy sau biến đổi, rồi in dãy đó theo thứ tự tăng dần.', 'Dòng 1 chứa N, X, Y. Dòng 2 chứa N số A1..AN.', 'Dòng 1: dãy sau biến đổi. Dòng 2: dãy sau biến đổi đã sắp xếp tăng dần. Các số cách nhau bởi dấu cách.', '1 ≤ N ≤ 10^6; 0 < X, Y < 10^3; 1 ≤ Ai ≤ 10^8.', '[{"input":"6 4 5\n8 2 5 6 3 4\n","output":"3 -3 9 1 7 -1\n-3 -1 1 3 7 9\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'An Giang', '2025-2026', 'HSG Tin học THPT cấp tỉnh (Bài 1 - BIENDOI)', 'THPT', 'https://oj.uniedu.vn/problem/bai1_hsg_thpt_an_giang_2526', array['Mảng', 'Sắp xếp']::text[], 'Dễ'),
  ('province-an-giang-2025-2026-daycon', 'medium-02', '[An Giang 2025-2026] Dãy con có độ dài giới hạn', 'Cho dãy A gồm N số nguyên và hai số U, V. Xét mọi dãy con liên tiếp có độ dài D thỏa U ≤ D ≤ V. Tìm tổng lớn nhất của một dãy con như vậy.', 'Dòng 1 chứa N, U, V. Dòng 2 chứa N số A1..AN.', 'In một số nguyên duy nhất là tổng lớn nhất tìm được.', '1 ≤ U ≤ V ≤ N ≤ 10^5; |Ai| ≤ 10^9.', '[{"input":"6 2 2\n-2 3 1 2 5 4\n","output":"9\n"},{"input":"5 2 3\n-4 3 -2 -6 5\n","output":"1\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'An Giang', '2025-2026', 'HSG Tin học THPT cấp tỉnh (Bài 3 - DAYCON)', 'THPT', 'https://oj.uniedu.vn/problem/bai3_hsg_thpt_an_giang_2526', array['Tổng tiền tố', 'Deque đơn điệu', 'Cửa sổ trượt']::text[], 'Trung bình'),
  ('province-an-giang-2025-2026-sodep', 'medium-21', '[An Giang 2025-2026] Số đẹp', 'Một số nguyên dương được gọi là số đẹp nếu nó là số nguyên tố và đọc xuôi hay ngược đều như nhau. Cho A và B, đếm số lượng số đẹp T thỏa A ≤ T ≤ B.', 'Một dòng chứa hai số nguyên A, B.', 'In một số nguyên duy nhất là số lượng số đẹp trong đoạn [A, B].', '10^2 ≤ A < B ≤ 10^9.', '[{"input":"11111 22222\n","output":"23\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.
    return 0;
}
', true, 'An Giang', '2025-2026', 'HSG Tin học THPT cấp tỉnh (Bài 2 - SODEP)', 'THPT', 'https://oj.uniedu.vn/problem/bai2_hsg_thpt_an_giang_2526', array['Số học', 'Số đối xứng', 'Kiểm tra nguyên tố']::text[], 'Trung bình'),
  ('province-kien-giang-2022-2023-tro-choi', 'basic-07', '[Kiên Giang 2022-2023] Trò chơi', 'Trong trò chơi con số may mắn, thiết bị quay số N lần và ghi lại các số nguyên dương xuất hiện. Số xuất hiện nhiều nhất được gọi là con số may mắn. Hãy xác định con số may mắn và số lần xuất hiện của nó. Bản chuyển đổi stdin/stdout bảo đảm con số may mắn là duy nhất.', 'Dòng đầu chứa số nguyên N. Dòng thứ hai chứa N số nguyên dương là các số xuất hiện trong N lần quay.', 'In trên một dòng con số may mắn và số lần xuất hiện của nó, cách nhau bởi một dấu cách.', '0 < N < 1000. Các số quay được là số nguyên dương vừa kiểu nguyên 64-bit trong bản chuyển đổi; con số may mắn được bảo đảm duy nhất.', '[{"input":"5\n4 3 4 4 15\n","output":"4 3\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // Viet loi giai cua ban tai day.
    return 0;
}
', true, 'Kiên Giang', '2022-2023', 'Kỳ thi chọn học sinh giỏi vòng tỉnh THPT môn Tin học, ngày thi 24/3/2023, Bài 1: Trò chơi', 'THPT', 'https://www.vietnamson.com/giai-de/tong-hop-hsg-thpt-2022-2023/kien-giang-hsg-thpt-kien-giang-2022-2023-bai-1-tro-choi.html', array['Mảng đếm', 'Bảng băm', 'Tần suất']::text[], 'Dễ'),
  ('province-ben-tre-2022-2023-so-sat-sau-cung-do-cao', 'basic-18', '[Bến Tre 2022-2023] Số sát sau cùng độ cao', 'Chiều dài của một số tự nhiên là số chữ số của nó, độ cao là tổng các chữ số. Cho số tự nhiên x có chiều dài n, hãy tìm số tự nhiên y nhỏ nhất sao cho y > x, y có cùng chiều dài và cùng độ cao với x. Nếu không tồn tại y, thông báo không tồn tại.', 'Dòng đầu chứa số nguyên n. Dòng thứ hai chứa n chữ số của x, cách nhau bởi dấu cách; chữ số đầu tiên khác 0.', 'Nếu không tồn tại y, in một dòng chứa 0. Nếu tồn tại, dòng đầu in 1, dòng thứ hai in các chữ số của y cách nhau bởi dấu cách.', '2 ≤ n ≤ 10^6. Mỗi chữ số thuộc [0, 9] và chữ số đầu tiên của x khác 0.', '[{"input":"5\n2 3 9 9 0\n","output":"1\n2 4 0 8 9\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // Viet loi giai cua ban tai day.
    return 0;
}
', true, 'Bến Tre', '2022-2023', 'Kỳ thi chọn học sinh giỏi THPT cấp tỉnh môn Tin học, Bài 2: Số sát sau cùng độ cao', 'THPT', 'https://www.vietnamson.com/giai-de/tong-hop-hsg-thpt-2022-2023/ben-tre-hsg-thpt-ben-tre-2022-2023-bai-2-so-sat-sau-cung-do-cao.html', array['Tham lam', 'Xử lý chữ số', 'Tổng hậu tố']::text[], 'Trung bình'),
  ('province-tien-giang-uoc-nguyen-to-2023-2024', 'basic-13', 'Ước nguyên tố (Tiền Giang 2023–2024)', 'Cho dãy n số nguyên dương. Tìm phần tử có số lượng ước nguyên tố phân biệt nhiều nhất; nếu hòa, chọn phần tử xuất hiện sớm nhất trong dãy và in giá trị của nó.', 'Dòng 1 chứa n. Dòng 2 chứa n số nguyên a1..an.', 'In một số nguyên là phần tử thỏa yêu cầu.', '2 ≤ n ≤ 10^6; 2 ≤ ai ≤ 10^6.', '[{"input":"6\n2 10 6 4 8 15\n","output":"10\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Tiền Giang', '2023-2024', 'Kỳ thi chọn học sinh giỏi cấp tỉnh THPT môn Tin học, Bài 1', 'THPT', 'https://www.vietnamson.com/giai-de/tong-hop-hsg-thpt-2023-2024/tien-giang-hsg-thpt-tien-giang-2023-2024-bai-1-uoc-nguyen-to.html', array['Sàng nguyên tố', 'Ước nguyên tố', 'Mảng']::text[], 'Dễ'),
  ('province-tra-vinh-chien-thang-2024-2025', 'basic-12', 'Chiến thắng (Trà Vinh 2024–2025)', 'Lần lượt phá các khối lập phương có cạnh 1, 2, ..., N; phá khối cạnh k tốn k^3 năng lượng. Tính tổng năng lượng, in kết quả sau khi chia lấy dư cho 10^8.', 'Một số nguyên dương N.', 'In tổng năng lượng modulo 10^8.', '0 < N ≤ 10^16.', '[{"input":"2\n","output":"9\n"},{"input":"3\n","output":"36\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Trà Vinh', '2024-2025', 'Kỳ thi chọn học sinh giỏi cấp tỉnh môn Tin học lớp 12, Câu 1 (CHIENTHANG)', '12', 'https://dethi.thichhoc.com/tin-hoc/lop-12/hsg-tra-vinh-tin-hoc-lop-12-2025', array['Công thức toán', 'Đồng dư', 'Số lớn']::text[], 'Dễ'),
  ('province-soc-trang-di-chuyen-robot-2024-2025', 'medium-14', 'Di chuyển robot (Sóc Trăng 2024–2025)', 'Kho là lưới m×n gồm ô trống ''.'', kiện hàng ''#'' và robot hình chữ nhật gồm các ô ''R''. Mỗi lệnh robot trượt theo một trong bốn hướng cho tới khi hoàn toàn ra khỏi kho hoặc bị kiện hàng chặn lại ngay trước khi va chạm. Tìm số lệnh ít nhất để robot ra khỏi kho, hoặc -1 nếu không thể.', 'Dòng 1 chứa m, n. m dòng tiếp theo, mỗi dòng n ký tự mô tả lưới; các ô R tạo thành hình chữ nhật.', 'In số lệnh ít nhất, hoặc -1.', 'm, n ≤ 1000.', '[{"input":"8 8\n########\n.RRR...#\n#RRR....\n####...#\n.......#\n.......#\n#......#\n#...#..#\n","output":"4\n"},{"input":"6 8\n........\n..#...#.\n#.RR....\n..RR...#\n..#...#.\n........\n","output":"-1\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Sóc Trăng', '2024-2025', 'Kỳ thi chọn học sinh giỏi THPT cấp tỉnh môn Tin học, Bài 3 (RMOVING)', '12', 'https://www.vietnamson.com/giai-de/tong-hop-hsg-thpt-2024-2025/soc-trang-hsg-thpt-soc-trang-2024-2025-bai-3-di-chuyen-robot.html', array['BFS', 'Lưới', 'Tổng tiền tố', 'Tìm kiếm nhị phân']::text[], 'Khó'),
  ('province-dong-thap-bo-ba-so-nguyen-2025-2026', 'medium-11', 'Bộ ba số nguyên (Đồng Tháp 2025–2026)', 'Cho dãy n số nguyên. Đếm số bộ ba chỉ số i < j < k sao cho ai < aj < ak.', 'Dòng 1 chứa n. Dòng 2 chứa n số nguyên a1..an.', 'In số bộ ba thỏa yêu cầu.', '1 ≤ n ≤ 10^5; 1 ≤ ai ≤ 10^9.', '[{"input":"6\n3 9 4 7 5 8\n","output":"7\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Đồng Tháp', '2025-2026', 'Kỳ thi chọn học sinh giỏi THPT cấp tỉnh môn Tin học, Bài 2', 'THPT', 'https://oj.uniedu.vn/problem/dongthap_hsg_p2', array['Fenwick', 'Nén tọa độ', 'Đếm bộ ba']::text[], 'Trung bình'),
  ('province-dong-thap-so-dac-biet-2025-2026', 'medium-10', 'Số đặc biệt (Đồng Tháp 2025–2026)', 'Một số nguyên dương được gọi là đặc biệt nếu tổng các chữ số của nó là số nguyên tố. Đếm các số đặc biệt trong đoạn [L, R].', 'Một dòng chứa L và R.', 'In số lượng số đặc biệt trong đoạn.', '1 ≤ L ≤ R ≤ 10^15.', '[{"input":"10 20\n","output":"5\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Đồng Tháp', '2025-2026', 'Kỳ thi chọn học sinh giỏi THPT cấp tỉnh môn Tin học, Bài 1', 'THPT', 'https://oj.uniedu.vn/problem/dongthap_hsg_p1', array['DP chữ số', 'Số nguyên tố']::text[], 'Trung bình')
on conflict (id) do update set
  topic_id=excluded.topic_id,
  title=excluded.title,
  statement=excluded.statement,
  input_format=excluded.input_format,
  output_format=excluded.output_format,
  constraints=excluded.constraints,
  sample_tests=excluded.sample_tests,
  time_limit_ms=excluded.time_limit_ms,
  memory_limit_kb=excluded.memory_limit_kb,
  starter_code=excluded.starter_code,
  is_published=excluded.is_published;
