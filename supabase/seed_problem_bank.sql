-- Seed CÔNG KHAI 71 bài — sinh tự động từ JSON xuất của ứng dụng Muse.
-- Chỉ chứa đề, định dạng vào/ra, giới hạn, test MẪU và starter code.
-- KHÔNG chứa test ẩn, KHÔNG chứa lời giải giáo viên. Có thể commit lên GitHub.
-- Chạy SAU migration + seed.sql (70 topics). Chạy lại an toàn nhờ ON CONFLICT.

insert into public.problems
  (id, topic_id, title, statement, input_format, output_format, constraints,
   sample_tests, time_limit_ms, memory_limit_kb, starter_code, is_published)
values
  ('basic-b01-tong-hai-so', 'basic-01', 'Tổng hai số', 'Cho hai số nguyên a và b. Hãy tính tổng a + b. Đây là bài làm quen: đọc dữ liệu, tính toán và in kết quả.', 'Một dòng chứa hai số nguyên a, b.', 'In ra tổng a + b.', '-10^9 ≤ a, b ≤ 10^9. Tổng có thể vượt phạm vi int 32-bit ở biên.', '[{"input": "2 3", "output": "5"}, {"input": "-5 5", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b02-tich-lon-va-thuong-thap-phan', 'basic-02', 'Tích lớn và thương thập phân', 'Cho hai số nguyên a và b (b khác 0). Hãy in tích a*b và thương a/b. Tích có thể vượt phạm vi int 32-bit, thương phải in đúng 6 chữ số sau dấu thập phân.', 'Một dòng chứa hai số nguyên a, b.', 'Dòng đầu in a*b. Dòng thứ hai in a/b với đúng 6 chữ số thập phân.', '|a|, |b| ≤ 10^9, b ≠ 0. Tích có trị tuyệt đối tới 10^18.', '[{"input": "1000000000 3", "output": "3000000000\n333333333.333333"}, {"input": "-7 2", "output": "-14\n-3.500000"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b03-phan-loai-tam-giac', 'basic-03', 'Phân loại tam giác', 'Cho ba số nguyên dương a, b, c là độ dài ba cạnh. Hãy phân loại: không phải tam giác, tam giác đều, tam giác vuông, tam giác cân hoặc tam giác thường. Ưu tiên xét đều trước cân, vuông trước cân.', 'Một dòng chứa ba số nguyên dương a, b, c.', 'In một trong các chuỗi: Khong phai tam giac / Tam giac deu / Tam giac vuong / Tam giac can / Tam giac thuong.', '1 ≤ a, b, c ≤ 10^9. Chú ý a + b và a*a có thể vượt int.', '[{"input": "3 4 5", "output": "Tam giac vuong"}, {"input": "5 5 5", "output": "Tam giac deu"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b02-dem-so-chan', 'basic-04', 'Đếm số chẵn', 'Cho dãy gồm n số nguyên. Hãy đếm số lượng số chẵn trong dãy.', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.', 'In ra số lượng số chẵn.', '1 ≤ n ≤ 10^5; các số nguyên có trị tuyệt đối ≤ 10^9, có thể âm.', '[{"input": "5\n1 2 3 4 6", "output": "3"}, {"input": "1\n7", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b05-dem-cap-nghich-the-vong-lap-long', 'basic-05', 'Đếm cặp nghịch thế (vòng lặp lồng)', 'Cho dãy n số nguyên. Một cặp chỉ số (i, j) với i < j được gọi là cặp nghịch thế nếu a[i] > a[j]. Hãy đếm số cặp nghịch thế bằng tư duy hai vòng lặp lồng nhau.', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.', 'In ra số cặp nghịch thế.', '1 ≤ n ≤ 2000; |a[i]| ≤ 10^9. Số cặp tối đa khoảng 2·10^6, vừa long long.', '[{"input": "5\n2 3 8 6 1", "output": "5"}, {"input": "4\n1 2 3 4", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b06-gia-tri-lon-nhat-nho-nhat-cua-mang', 'basic-06', 'Giá trị lớn nhất, nhỏ nhất của mảng', 'Cho mảng n số nguyên. Hãy tìm giá trị lớn nhất, giá trị nhỏ nhất và số lần giá trị lớn nhất xuất hiện trong mảng.', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.', 'In ra ba số trên một dòng: max, min và số lần xuất hiện của max.', '1 ≤ n ≤ 10^5; |a[i]| ≤ 10^9, mảng có thể toàn số âm.', '[{"input": "6\n3 7 2 7 7 1", "output": "7 1 3"}, {"input": "1\n-5", "output": "-5 -5 1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b03-dem-so-lan-xuat-hien', 'basic-07', 'Đếm số lần xuất hiện', 'Cho dãy n số nguyên và một giá trị x. Hãy đếm số lần x xuất hiện trong dãy. Đây là dạng cơ bản nhất của tư duy mảng đếm/tần suất.', 'Dòng đầu chứa n và x. Dòng thứ hai chứa n số nguyên.', 'In ra số lần xuất hiện của x.', '1 ≤ n ≤ 10^5; các số nguyên có trị tuyệt đối ≤ 10^9.', '[{"input": "7 3\n1 3 3 2 3 4 3", "output": "4"}, {"input": "5 9\n1 2 3 4 5", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b08-o-lon-nhat-trong-ma-tran', 'basic-08', 'Ô lớn nhất trong ma trận', 'Cho ma trận n hàng, m cột gồm các số nguyên. Hãy tìm ô có giá trị lớn nhất; nếu nhiều ô cùng đạt giá trị lớn nhất, chọn ô xuất hiện đầu tiên theo thứ tự duyệt hàng từ trên xuống, trong hàng từ trái sang phải.', 'Dòng đầu chứa n, m. n dòng tiếp theo, mỗi dòng chứa m số nguyên.', 'In ra ba số: giá trị lớn nhất, chỉ số hàng và chỉ số cột của ô đó (đánh số từ 1).', '1 ≤ n, m ≤ 1000; các phần tử có trị tuyệt đối ≤ 10^9.', '[{"input": "3 3\n1 2 3\n4 9 6\n7 8 5", "output": "9 2 2"}, {"input": "2 4\n5 5 5 5\n5 5 5 9", "output": "9 2 4"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b09-chuan-hoa-ho-ten', 'basic-09', 'Chuẩn hóa họ tên', 'Cho một dòng họ tên có thể chứa khoảng trắng thừa ở đầu, cuối và giữa các từ, chữ hoa/thường lẫn lộn. Hãy chuẩn hóa: mỗi từ viết hoa chữ cái đầu, các chữ còn lại viết thường, các từ cách nhau đúng một khoảng trắng.', 'Một dòng chứa họ tên (chỉ gồm chữ cái tiếng Anh không dấu và khoảng trắng).', 'In ra họ tên đã chuẩn hóa.', 'Độ dài dòng ≤ 1000 ký tự, có ít nhất một từ.', '[{"input": "  nGUYEN   van   aN ", "output": "Nguyen Van An"}, {"input": "tran thi BICH", "output": "Tran Thi Bich"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b10-sap-xep-giam-dan-va-phan-tu-thu-k', 'basic-10', 'Sắp xếp giảm dần và phần tử thứ k', 'Cho mảng n số nguyên và số k. Hãy sắp xếp mảng theo thứ tự giảm dần rồi cho biết phần tử lớn thứ k (k đánh số từ 1, phần tử trùng nhau tính riêng từng vị trí).', 'Dòng đầu chứa n, k. Dòng thứ hai chứa n số nguyên.', 'Dòng đầu in mảng đã sắp xếp giảm dần. Dòng thứ hai in phần tử lớn thứ k.', '1 ≤ k ≤ n ≤ 10^5; |a[i]| ≤ 10^9.', '[{"input": "6 3\n5 2 9 2 7 1", "output": "9 7 5 2 2 1\n5"}, {"input": "1 1\n42", "output": "42\n42"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b11-doc-du-lieu-nhieu-dong-mo-phong-file', 'basic-11', 'Đọc dữ liệu nhiều dòng (mô phỏng file)', 'Bài luyện lõi nhập xuất file: dữ liệu vào gồm các số nguyên nằm rải rác trên nhiều dòng, có thể có dòng trống và khoảng trắng thừa, không cho biết trước số lượng — giống khi đọc file .INP tới hết file. Hãy đếm số lượng số, tính tổng và tìm số lớn nhất. Chương trình đọc từ stdin và in ra stdout.', 'Toàn bộ dữ liệu vào: các số nguyên cách nhau bởi khoảng trắng/xuống dòng bất kỳ, ít nhất một số.', 'In ba dòng: số lượng số, tổng của chúng, số lớn nhất.', 'Tối đa 10^5 số, mỗi số có trị tuyệt đối ≤ 10^9; tổng vừa long long.', '[{"input": "1 2 3\n4 5", "output": "5\n15\n5"}, {"input": "  10\n\n  -3   7 \n\n", "output": "3\n14\n10"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b12-ucln-va-bcnn', 'basic-12', 'ƯCLN và BCNN', 'Cho hai số nguyên không âm a, b (không đồng thời bằng 0). Hãy tính ước chung lớn nhất và bội chung nhỏ nhất của chúng.', 'Một dòng chứa hai số nguyên a, b.', 'In ra ƯCLN và BCNN trên một dòng. Quy ước BCNN với số 0 bằng 0.', '0 ≤ a, b ≤ 10^9. BCNN có thể tới 10^18 nên cần long long.', '[{"input": "48 36", "output": "12 144"}, {"input": "7 5", "output": "1 35"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b06-dem-so-nguyen-to-sang', 'basic-13', 'Đếm số nguyên tố (Sàng)', 'Cho số nguyên n. Hãy đếm số lượng số nguyên tố không vượt quá n.', 'Một dòng chứa số nguyên n.', 'In ra số lượng số nguyên tố ≤ n.', '0 ≤ n ≤ 10^6.', '[{"input": "10", "output": "4"}, {"input": "1", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b14-luy-thua-modulo-so-lon', 'basic-14', 'Lũy thừa modulo số lớn', 'Tính a^b mod m với a, b, m rất lớn. Đây là bài lõi số lớn/đồng dư: không thể tính a^b trực tiếp rồi mới lấy dư.', 'Một dòng chứa ba số nguyên a, b, m.', 'In ra giá trị a^b mod m (kết quả trong [0, m-1], bằng 0 nếu m = 1).', '0 ≤ a, b ≤ 10^18; 1 ≤ m ≤ 10^18.', '[{"input": "2 10 1000", "output": "24"}, {"input": "5 0 7", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b15-thap-ha-noi-de-quy', 'basic-15', 'Tháp Hà Nội (đệ quy)', 'Tháp Hà Nội có n đĩa xếp trên cọc 1, cần chuyển toàn bộ sang cọc 3 dùng cọc 2 làm trung gian, mỗi lần chuyển một đĩa và không đặt đĩa lớn lên đĩa nhỏ. Hãy in số nước đi tối thiểu và dãy nước đi theo chiến lược đệ quy chuẩn.', 'Một dòng chứa số nguyên n.', 'Dòng đầu in số nước đi. Mỗi dòng tiếp theo in một nước đi dạng: cọc nguồn cọc đích.', '1 ≤ n ≤ 10. Số nước đi là 2^n - 1.', '[{"input": "1", "output": "1\n1 3"}, {"input": "2", "output": "3\n1 2\n1 3\n2 3"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b16-xau-nhi-phan-khong-co-hai-so-1-ke-nhau-quay-lui', 'basic-16', 'Xâu nhị phân không có hai số 1 kề nhau (quay lui)', 'Hãy liệt kê mọi xâu nhị phân độ dài n không chứa hai ký tự ''1'' kề nhau, theo thứ tự từ điển tăng dần (ký tự ''0'' trước ''1'').', 'Một dòng chứa số nguyên n.', 'In mỗi xâu trên một dòng theo thứ tự từ điển.', '1 ≤ n ≤ 12.', '[{"input": "1", "output": "0\n1"}, {"input": "2", "output": "00\n01\n10"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b17-ba-lo-nhanh-can', 'basic-17', 'Ba lô nhánh cận', 'Có n đồ vật, vật i có khối lượng w[i] và giá trị v[i]. Ba lô chứa tối đa W khối lượng, mỗi vật lấy tối đa một lần. Hãy tìm tổng giá trị lớn nhất có thể mang theo, dùng tư duy nhánh cận: sắp xếp theo mật độ giá trị, ước lượng cận trên phân số để cắt nhánh không thể vượt kỷ lục.', 'Dòng đầu chứa n, W. n dòng tiếp theo, mỗi dòng chứa w[i], v[i].', 'In ra tổng giá trị lớn nhất.', '1 ≤ n ≤ 30; 1 ≤ w[i], v[i] ≤ 10^6; W ≤ 10^9 (không dùng được DP theo sức chứa).', '[{"input": "4 10\n2 3\n3 4\n4 5\n5 8", "output": "15"}, {"input": "1 5\n6 100", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b18-noi-day-chi-phi-nho-nhat-greedy', 'basic-18', 'Nối dây chi phí nhỏ nhất (Greedy)', 'Có n đoạn dây với độ dài cho trước. Mỗi lần nối hai đoạn dây thành một đoạn có độ dài bằng tổng, chi phí nối bằng độ dài đoạn mới. Hãy tìm tổng chi phí nhỏ nhất để nối thành một đoạn duy nhất.', 'Dòng đầu chứa n. Dòng thứ hai chứa n độ dài.', 'In ra tổng chi phí nhỏ nhất (bằng 0 nếu chỉ có một đoạn).', '1 ≤ n ≤ 10^5; độ dài ≤ 10^9, tổng chi phí có thể tới khoảng 10^14.', '[{"input": "4\n4 3 2 6", "output": "29"}, {"input": "1\n10", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b04-truy-van-tong-doan-prefix-sum', 'basic-19', 'Truy vấn tổng đoạn (Prefix Sum)', 'Cho mảng a gồm n số nguyên và q truy vấn. Mỗi truy vấn cho l, r (đánh số từ 1), hãy tính tổng a[l] + ... + a[r].', 'Dòng đầu chứa n, q. Dòng thứ hai chứa n số của mảng. q dòng tiếp theo, mỗi dòng chứa l, r.', 'In ra q dòng, mỗi dòng là tổng đoạn của một truy vấn.', '1 ≤ n, q ≤ 10^5; |a[i]| ≤ 10^9; 1 ≤ l ≤ r ≤ n.', '[{"input": "5 3\n1 2 3 4 5\n1 5\n2 4\n3 3", "output": "15\n9\n3"}, {"input": "1 1\n10\n1 1", "output": "10"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('basic-b05-dem-cap-tong-k-two-pointers', 'basic-20', 'Đếm cặp tổng K (Two Pointers)', 'Cho mảng a đã sắp xếp tăng dần gồm n số nguyên và số K. Hãy đếm số cặp chỉ số (i, j) với i < j sao cho a[i] + a[j] = K. Mảng có thể chứa phần tử trùng nhau.', 'Dòng đầu chứa n, K. Dòng thứ hai chứa n số đã sắp xếp tăng dần.', 'In ra số cặp thỏa mãn.', '1 ≤ n ≤ 10^5; |a[i]|, |K| ≤ 10^9.', '[{"input": "6 10\n1 3 4 6 7 9", "output": "3"}, {"input": "4 4\n2 2 2 2", "output": "6"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m01-chon-toi-da-hoat-dong-greedy', 'medium-01', 'Chọn tối đa hoạt động (Greedy)', 'Có n hoạt động, hoạt động i diễn ra trong khoảng [s, e). Hai hoạt động chạm nhau tại một điểm (e của hoạt động này bằng s của hoạt động kia) được coi là không chồng nhau. Hãy chọn số hoạt động tối đa không chồng nhau.', 'Dòng đầu chứa n. n dòng tiếp theo, mỗi dòng chứa s, e của một hoạt động.', 'In ra số hoạt động tối đa chọn được.', '1 ≤ n ≤ 10^5; 0 ≤ s ≤ e ≤ 10^9.', '[{"input": "6\n1 3\n2 4\n3 5\n0 6\n5 7\n8 9", "output": "4"}, {"input": "1\n5 5", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m02-phan-tu-lon-hon-tiep-theo-monotonic-stack', 'medium-02', 'Phần tử lớn hơn tiếp theo (Monotonic Stack)', 'Cho mảng n số nguyên. Với mỗi vị trí i, hãy tìm phần tử đầu tiên ở phía bên phải lớn hơn hẳn a[i]; nếu không tồn tại, in -1.', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.', 'In ra n số trên một dòng: đáp án cho từng vị trí.', '1 ≤ n ≤ 10^5; |a[i]| ≤ 10^9.', '[{"input": "6\n2 1 2 4 3 1", "output": "4 2 4 -1 -1 -1"}, {"input": "5\n5 4 3 2 1", "output": "-1 -1 -1 -1 -1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m03-chia-mang-thanh-k-doan-binary-search-on-answer', 'medium-03', 'Chia mảng thành k đoạn (Binary Search on Answer)', 'Cho mảng n số nguyên không âm và số k. Hãy chia mảng thành đúng k đoạn liên tiếp không rỗng sao cho tổng của đoạn lớn nhất là nhỏ nhất có thể. In ra giá trị tối ưu đó.', 'Dòng đầu chứa n, k. Dòng thứ hai chứa n số nguyên không âm.', 'In ra tổng đoạn lớn nhất nhỏ nhất có thể.', '1 ≤ k ≤ n ≤ 10^5; 0 ≤ a[i] ≤ 10^9.', '[{"input": "5 2\n7 2 5 10 8", "output": "18"}, {"input": "4 4\n1 2 3 4", "output": "4"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m04-so-doan-chong-nhau-toi-da-sweep-line', 'medium-04', 'Số đoạn chồng nhau tối đa (Sweep Line)', 'Cho n đoạn thẳng trên trục số, đoạn i phủ mọi điểm nguyên từ l[i] đến r[i] (gồm cả hai đầu). Hãy tìm số đoạn cùng phủ một điểm nguyên nhiều nhất.', 'Dòng đầu chứa n. n dòng tiếp theo, mỗi dòng chứa l, r với l ≤ r.', 'In ra số đoạn phủ tối đa tại một điểm.', '1 ≤ n ≤ 10^5; |l|, |r| ≤ 10^9.', '[{"input": "3\n1 5\n2 3\n4 6", "output": "2"}, {"input": "2\n1 2\n3 4", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m05-tong-tap-con-gan-s-nhat-meet-in-the-middle', 'medium-05', 'Tổng tập con gần S nhất (Meet in the Middle)', 'Cho n số nguyên dương và giới hạn S. Hãy chọn một tập con (có thể rỗng) sao cho tổng không vượt quá S và lớn nhất có thể. n đủ lớn để 2^n quá chậm nhưng chia đôi thì khả thi.', 'Dòng đầu chứa n, S. Dòng thứ hai chứa n số nguyên dương.', 'In ra tổng tập con lớn nhất không vượt quá S.', '1 ≤ n ≤ 34; 1 ≤ a[i] ≤ 10^9; 0 ≤ S ≤ 10^14.', '[{"input": "5 10\n3 4 5 6 7", "output": "10"}, {"input": "4 100\n10 20 30 40", "output": "100"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m06-duong-di-chi-phi-nho-nhat-tren-luoi-dp', 'medium-06', 'Đường đi chi phí nhỏ nhất trên lưới (DP)', 'Cho lưới n hàng, m cột, mỗi ô có chi phí không âm. Xuất phát từ ô (1,1), mỗi bước chỉ đi sang phải hoặc xuống dưới, hãy tìm tổng chi phí nhỏ nhất để tới ô (n,m), tính cả chi phí ô đầu và ô cuối.', 'Dòng đầu chứa n, m. n dòng tiếp theo, mỗi dòng chứa m số nguyên không âm.', 'In ra tổng chi phí nhỏ nhất.', '1 ≤ n, m ≤ 1000; chi phí mỗi ô ≤ 10^6.', '[{"input": "3 3\n1 3 1\n1 5 1\n4 2 1", "output": "7"}, {"input": "1 1\n7", "output": "7"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m02-ba-lo-0-1-knapsack', 'medium-07', 'Ba lô 0/1 (Knapsack)', 'Có n vật, vật i có trọng lượng w[i] và giá trị v[i]. Ba lô chứa tối đa W. Mỗi vật chọn tối đa một lần. Hãy tìm tổng giá trị lớn nhất có thể mang theo.', 'Dòng đầu chứa n, W. n dòng tiếp theo, mỗi dòng chứa w, v của một vật.', 'In ra tổng giá trị lớn nhất.', '1 ≤ n ≤ 100; 0 ≤ W ≤ 10^4; 1 ≤ w[i] ≤ 10^4; 0 ≤ v[i] ≤ 10^9.', '[{"input": "4 7\n1 1\n3 4\n4 5\n5 7", "output": "9"}, {"input": "3 5\n2 3\n3 4\n4 5", "output": "7"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m03-day-con-tang-dai-nhat-lis', 'medium-08', 'Dãy con tăng dài nhất (LIS)', 'Cho dãy n số nguyên. Hãy tìm độ dài của dãy con tăng nghiêm ngặt dài nhất (không cần liên tục, giữ nguyên thứ tự).', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.', 'In ra độ dài LIS.', '1 ≤ n ≤ 10^5; |a[i]| ≤ 10^9.', '[{"input": "8\n10 9 2 5 3 7 101 18", "output": "4"}, {"input": "1\n5", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m09-gop-dong-da-toi-uu-interval-dp', 'medium-09', 'Gộp đống đá tối ưu (Interval DP)', 'Có n đống đá xếp thành hàng, đống i có a[i] viên. Mỗi lần gộp hai đống kề nhau thành một đống, chi phí bằng tổng số viên của đống mới. Hãy tìm tổng chi phí nhỏ nhất để gộp thành một đống.', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên dương.', 'In ra tổng chi phí nhỏ nhất.', '1 ≤ n ≤ 100; 1 ≤ a[i] ≤ 10^6.', '[{"input": "4\n4 1 1 4", "output": "18"}, {"input": "1\n10", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m10-dem-so-co-tong-chu-so-s-dp-digit', 'medium-10', 'Đếm số có tổng chữ số S (DP Digit)', 'Cho số nguyên N rất lớn và số S. Hãy đếm các số nguyên x thỏa 0 ≤ x ≤ N mà tổng các chữ số thập phân của x bằng đúng S. Số 0 có tổng chữ số bằng 0.', 'Một dòng chứa N và S.', 'In ra số lượng số thỏa mãn.', '0 ≤ N ≤ 10^18; 0 ≤ S ≤ 162. Đáp án có thể vượt 2^53 nên JavaScript cần BigInt.', '[{"input": "100 1", "output": "3"}, {"input": "99 18", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m06-cap-nhat-diem-tong-doan-fenwick', 'medium-11', 'Cập nhật điểm, tổng đoạn (Fenwick)', 'Cho mảng a gồm n số nguyên và q thao tác. Thao tác loại 1 i v: cộng v vào a[i]. Thao tác loại 2 l r: in ra tổng a[l] + ... + a[r] (đánh số từ 1).', 'Dòng đầu chứa n, q. Dòng thứ hai chứa n số của mảng. q dòng tiếp theo là các thao tác như mô tả.', 'Với mỗi thao tác loại 2, in tổng đoạn trên một dòng.', '1 ≤ n, q ≤ 10^5; |a[i]|, |v| ≤ 10^9.', '[{"input": "5 3\n1 2 3 4 5\n2 1 5\n1 3 10\n2 2 4", "output": "15\n19"}, {"input": "1 2\n7\n1 1 3\n2 1 1", "output": "10"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m12-truy-van-min-doan-cap-nhat-diem-segment-tree', 'medium-12', 'Truy vấn min đoạn, cập nhật điểm (Segment Tree)', 'Cho mảng n số nguyên và q thao tác. Thao tác loại 1 đặt a[pos] = val. Thao tác loại 2 hỏi giá trị nhỏ nhất trên đoạn [l, r]. Hãy trả lời mọi truy vấn loại 2.', 'Dòng đầu chứa n, q. Dòng thứ hai chứa n số của mảng. q dòng tiếp theo: 1 pos val hoặc 2 l r (chỉ số từ 1).', 'In đáp án mỗi truy vấn loại 2 trên một dòng.', '1 ≤ n, q ≤ 10^5; |a[i]|, |val| ≤ 10^9.', '[{"input": "5 4\n3 1 4 1 5\n2 1 5\n1 2 10\n2 1 3\n2 4 5", "output": "1\n3\n1"}, {"input": "1 2\n-7\n2 1 1\n1 1 8", "output": "-7"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m13-cong-doan-hoi-tong-doan-lazy-propagation', 'medium-13', 'Cộng đoạn, hỏi tổng đoạn (Lazy Propagation)', 'Cho mảng n số nguyên và q thao tác. Thao tác loại 1 cộng x vào mọi phần tử trên đoạn [l, r]. Thao tác loại 2 hỏi tổng các phần tử trên đoạn [l, r].', 'Dòng đầu chứa n, q. Dòng thứ hai chứa n số của mảng. q dòng tiếp theo: 1 l r x hoặc 2 l r (chỉ số từ 1).', 'In đáp án mỗi truy vấn loại 2 trên một dòng.', '1 ≤ n, q ≤ 10^5; các giá trị và x có trị tuyệt đối ≤ 10^6, tổng vừa long long.', '[{"input": "5 4\n1 2 3 4 5\n2 1 5\n1 2 4 10\n2 1 5\n2 3 3", "output": "15\n45\n13"}, {"input": "1 3\n5\n1 1 1 -5\n2 1 1\n1 1 1 100", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m04-duong-di-ngan-nhat-tren-luoi-bfs', 'medium-14', 'Đường đi ngắn nhất trên lưới (BFS)', 'Cho lưới n hàng, m cột gồm các ô ''.'' (đi được), ''#'' (tường), đúng một ô ''S'' (xuất phát) và một ô ''T'' (đích). Mỗi bước di chuyển sang ô kề theo 4 hướng. Hãy tìm số bước ít nhất từ S tới T, hoặc -1 nếu không tới được.', 'Dòng đầu chứa n, m. n dòng tiếp theo, mỗi dòng là một xâu độ dài m.', 'In ra số bước ít nhất, hoặc -1.', '1 ≤ n, m ≤ 500.', '[{"input": "5 5\nS....\n.###.\n.....\n.###.\n....T", "output": "8"}, {"input": "1 2\nST", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m15-hop-nhat-va-kiem-tra-lien-thong-dsu', 'medium-15', 'Hợp nhất và kiểm tra liên thông (DSU)', 'Có n phần tử ban đầu rời nhau và q thao tác. Thao tác loại 1 hợp nhất hai tập chứa u và v. Thao tác loại 2 hỏi u và v đã cùng một tập hay chưa.', 'Dòng đầu chứa n, q. q dòng tiếp theo: 1 u v hoặc 2 u v (1 ≤ u, v ≤ n).', 'Với mỗi thao tác loại 2, in YES nếu cùng tập, NO nếu khác tập.', '1 ≤ n, q ≤ 10^5.', '[{"input": "5 6\n2 1 2\n1 1 2\n2 1 2\n1 2 3\n2 1 3\n2 1 4", "output": "NO\nYES\nYES\nNO"}, {"input": "1 1\n2 1 1", "output": "YES"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m05-duong-di-ngan-nhat-dijkstra', 'medium-16', 'Đường đi ngắn nhất (Dijkstra)', 'Cho đồ thị vô hướng n đỉnh, m cạnh, cạnh i nối u, v với trọng số w không âm. Hãy tìm khoảng cách ngắn nhất từ đỉnh 1 tới đỉnh n, hoặc -1 nếu không có đường đi.', 'Dòng đầu chứa n, m. m dòng tiếp theo, mỗi dòng chứa u, v, w.', 'In ra khoảng cách ngắn nhất, hoặc -1.', '2 ≤ n ≤ 10^5; 0 ≤ m ≤ 2·10^5; 0 ≤ w ≤ 10^9.', '[{"input": "5 6\n1 2 2\n1 3 5\n2 3 1\n2 4 4\n3 4 1\n4 5 3", "output": "7"}, {"input": "2 0", "output": "-1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m17-cay-khung-nho-nhat-kruskal', 'medium-17', 'Cây khung nhỏ nhất (Kruskal)', 'Cho đồ thị vô hướng n đỉnh, m cạnh có trọng số. Hãy tìm tổng trọng số của cây khung nhỏ nhất; nếu đồ thị không liên thông, in -1.', 'Dòng đầu chứa n, m. m dòng tiếp theo, mỗi dòng chứa u, v, w.', 'In ra tổng trọng số cây khung nhỏ nhất hoặc -1.', '1 ≤ n ≤ 10^5; 0 ≤ m ≤ 2·10^5; |w| ≤ 10^9.', '[{"input": "4 5\n1 2 1\n2 3 2\n3 4 3\n1 4 10\n1 3 4", "output": "6"}, {"input": "3 1\n1 2 5", "output": "-1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m18-to-tien-chung-gan-nhat-euler-tour-lca', 'medium-18', 'Tổ tiên chung gần nhất (Euler Tour, LCA)', 'Cho cây n đỉnh gốc tại 1 và q truy vấn, mỗi truy vấn cho hai đỉnh u, v. Hãy tìm tổ tiên chung gần nhất (LCA) của u và v.', 'Dòng đầu chứa n, q. n-1 dòng tiếp theo chứa các cạnh của cây. q dòng tiếp theo chứa u, v.', 'In LCA của mỗi truy vấn trên một dòng.', '1 ≤ n, q ≤ 10^5.', '[{"input": "7 3\n1 2\n1 3\n2 4\n2 5\n3 6\n3 7\n4 5\n4 6\n6 7", "output": "2\n1\n3"}, {"input": "1 1\n1 1", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m19-tong-khoang-cach-toi-moi-dinh-dp-tren-cay-rerooting', 'medium-19', 'Tổng khoảng cách tới mọi đỉnh (DP trên cây, Rerooting)', 'Cho cây n đỉnh với cạnh không trọng số. Với mỗi đỉnh u, hãy tính tổng khoảng cách (số cạnh) từ u tới mọi đỉnh khác. In kết quả cho các đỉnh 1..n.', 'Dòng đầu chứa n. n-1 dòng tiếp theo chứa các cạnh của cây.', 'In ra n số trên một dòng: tổng khoảng cách của từng đỉnh.', '1 ≤ n ≤ 10^5. Tổng khoảng cách có thể tới khoảng 10^10.', '[{"input": "4\n1 2\n2 3\n3 4", "output": "6 4 4 6"}, {"input": "1", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m20-dem-so-chia-het-cho-it-nhat-mot-so-bao-ham-loai-tru', 'medium-20', 'Đếm số chia hết cho ít nhất một số (Bao hàm–loại trừ)', 'Cho N và k số nguyên dương d[1..k]. Hãy đếm các số nguyên x thỏa 1 ≤ x ≤ N và x chia hết cho ít nhất một trong các số d[i].', 'Dòng đầu chứa N, k. Dòng thứ hai chứa k số d[i].', 'In ra số lượng số thỏa mãn.', '1 ≤ N ≤ 10^18; 1 ≤ k ≤ 15; 1 ≤ d[i] ≤ 10^18.', '[{"input": "10 2\n2 3", "output": "7"}, {"input": "100 3\n2 3 5", "output": "74"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m21-ham-euler-phi-so-hoc', 'medium-21', 'Hàm Euler phi (Số học)', 'Cho số nguyên dương n. Hãy tính φ(n): số lượng số nguyên x thỏa 1 ≤ x ≤ n và gcd(x, n) = 1.', 'Một dòng chứa số nguyên n.', 'In ra φ(n).', '1 ≤ n ≤ 10^12.', '[{"input": "9", "output": "6"}, {"input": "1", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m22-dem-lan-xuat-hien-cua-mau-hashing', 'medium-22', 'Đếm lần xuất hiện của mẫu (Hashing)', 'Cho văn bản T và mẫu P gồm chữ cái thường. Hãy đếm số lần P xuất hiện trong T, tính cả các lần xuất hiện chồng lấp nhau, dùng tư duy rolling hash để so sánh xâu con trong O(1).', 'Dòng đầu chứa T. Dòng thứ hai chứa P.', 'In ra số lần xuất hiện của P trong T.', '1 ≤ |P| ≤ |T| ≤ 10^5, chỉ gồm chữ cái thường a-z.', '[{"input": "aaaa\naa", "output": "3"}, {"input": "abcabcabc\nabc", "output": "3"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m23-tim-moi-vi-tri-cua-mau-kmp-z-function', 'medium-23', 'Tìm mọi vị trí của mẫu (KMP, Z-function)', 'Cho văn bản T và mẫu P gồm chữ cái thường. Hãy tìm mọi vị trí bắt đầu (đánh số từ 1) mà P xuất hiện trong T, kể cả chồng lấp, bằng thuật toán KMP.', 'Dòng đầu chứa T. Dòng thứ hai chứa P.', 'Dòng đầu in số lần xuất hiện. Nếu có ít nhất một lần, dòng thứ hai in các vị trí bắt đầu tăng dần.', '1 ≤ |P| ≤ |T| ≤ 10^5, chỉ gồm chữ cái thường a-z.', '[{"input": "aaaa\naa", "output": "3\n1 2 3"}, {"input": "abcabcabc\nabc", "output": "3\n1 4 7"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m24-dem-tu-theo-tien-to-trie', 'medium-24', 'Đếm từ theo tiền tố (Trie)', 'Có q thao tác trên một tập từ ban đầu rỗng. Thao tác loại 1 chèn một từ vào tập (từ trùng vẫn tính riêng từng lần chèn). Thao tác loại 2 cho một tiền tố, hỏi có bao nhiêu từ đã chèn bắt đầu bằng tiền tố đó.', 'Dòng đầu chứa q. q dòng tiếp theo: 1 word hoặc 2 prefix (chữ cái thường).', 'In đáp án mỗi thao tác loại 2 trên một dòng.', '1 ≤ q ≤ 10^5; tổng độ dài các từ/tiền tố ≤ 10^6.', '[{"input": "6\n1 apple\n1 app\n1 application\n2 app\n2 appl\n2 ban", "output": "3\n2\n0"}, {"input": "3\n2 a\n1 a\n2 a", "output": "0\n1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('medium-m25-xau-con-khong-ky-tu-lap-dai-nhat-luyen-de-tong-hop', 'medium-25', 'Xâu con không ký tự lặp dài nhất (luyện đề tổng hợp)', 'Bài tổng hợp kiểu luyện đề: cho xâu S gồm chữ cái thường, hãy tìm độ dài xâu con liên tục dài nhất không chứa ký tự nào lặp lại. Kết hợp cửa sổ trượt (two pointers) với bảng vị trí xuất hiện gần nhất (hashing/mảng đếm).', 'Một dòng chứa xâu S.', 'In ra độ dài xâu con không lặp dài nhất.', '1 ≤ |S| ≤ 10^5, chỉ gồm chữ cái thường a-z.', '[{"input": "abcabcbb", "output": "3"}, {"input": "bbbbb", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a01-max-doan-kem-cap-nhat-segment-tree', 'advanced-01', 'Max đoạn kèm cập nhật (Segment Tree)', 'Cho mảng a gồm n số nguyên và q thao tác. Thao tác loại 1 i v: gán a[i] = v. Thao tác loại 2 l r: in ra giá trị lớn nhất trong đoạn a[l..r] (đánh số từ 1).', 'Dòng đầu chứa n, q. Dòng thứ hai chứa n số của mảng. q dòng tiếp theo là các thao tác như mô tả.', 'Với mỗi thao tác loại 2, in giá trị lớn nhất trên một dòng.', '1 ≤ n, q ≤ 10^5; |a[i]|, |v| ≤ 10^9.', '[{"input": "6 4\n1 3 2 5 4 6\n2 1 6\n1 6 0\n2 1 6\n2 2 3", "output": "6\n5\n3"}, {"input": "1 2\n9\n1 1 -5\n2 1 1", "output": "-5"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a02-cap-nhat-tren-mien-toa-do-khong-lo-dynamic-segment-tree', 'advanced-02', 'Cập nhật trên miền tọa độ khổng lồ (Dynamic Segment Tree)', 'Bài lõi segment tree động: mảng có vị trí từ 1 đến 10^9, ban đầu mọi phần tử bằng 0, chỉ một số ít vị trí được chạm tới. Thao tác loại 1 đặt a[pos] = val. Thao tác loại 2 hỏi tổng trên đoạn [l, r]. Không thể cấp phát mảng 10^9 phần tử — hãy tạo nút segment tree theo nhu cầu.', 'Dòng đầu chứa q. q dòng tiếp theo: 1 pos val hoặc 2 l r.', 'In đáp án mỗi truy vấn loại 2 trên một dòng.', '1 ≤ q ≤ 10^5; 1 ≤ pos, l, r ≤ 10^9; |val| ≤ 10^9.', '[{"input": "5\n1 1000000000 7\n1 1 3\n2 1 1000000000\n2 2 999999999\n1 1 -2", "output": "10\n0"}, {"input": "3\n2 1 10\n1 5 5\n2 5 5", "output": "0\n5"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a03-phan-tu-nho-thu-k-trong-doan-persistent-segment-tree', 'advanced-03', 'Phần tử nhỏ thứ k trong đoạn (Persistent Segment Tree)', 'Bài lõi persistent segment tree: cho mảng n số và q truy vấn, mỗi truy vấn hỏi phần tử nhỏ thứ k trong đoạn con a[l..r] (k đánh số từ 1, phần tử trùng tính riêng). Mỗi tiền tố của mảng có một phiên bản segment tree tần suất riêng, dùng chung nút với phiên bản trước.', 'Dòng đầu chứa n, q. Dòng thứ hai chứa n số của mảng. q dòng tiếp theo chứa l, r, k.', 'In đáp án mỗi truy vấn trên một dòng.', '1 ≤ n, q ≤ 10^5; |a[i]| ≤ 10^9; 1 ≤ k ≤ r-l+1.', '[{"input": "7 3\n5 2 8 2 9 1 7\n1 7 4\n2 5 2\n6 7 1", "output": "5\n2\n1"}, {"input": "1 1\n42\n1 1 1", "output": "42"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a04-thoi-diem-dat-nguong-som-nhat-parallel-binary-search', 'advanced-04', 'Thời điểm đạt ngưỡng sớm nhất (Parallel Binary Search)', 'Bài lõi parallel binary search, giới hạn nhỏ: có n vị trí ban đầu bằng 0 và m thao tác cộng: thao tác t cộng x vào mọi vị trí trong đoạn [l, r]. Có q truy vấn, mỗi truy vấn cho vị trí p và ngưỡng need > 0, hỏi thao tác sớm nhất mà sau khi thực hiện, giá trị tại p đạt ít nhất need; in -1 nếu không bao giờ đạt. Các truy vấn được tìm kiếm nhị phân song song trên trục thời gian.', 'Dòng đầu chứa n, m, q. m dòng tiếp theo chứa l, r, x của từng thao tác theo thứ tự thời gian. q dòng tiếp theo chứa p, need.', 'In đáp án mỗi truy vấn trên một dòng.', '1 ≤ n, m, q ≤ 2000 trong bài lõi này; 1 ≤ x ≤ 10^6; need ≥ 1.', '[{"input": "5 3 3\n1 3 2\n2 5 3\n1 5 4\n2 5\n4 8\n1 100", "output": "2\n-1\n-1"}, {"input": "3 2 2\n1 3 5\n1 3 5\n2 10\n2 11", "output": "2\n-1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a05-dem-diem-bi-troi-ba-chieu-cdq', 'advanced-05', 'Đếm điểm bị trội ba chiều (CDQ)', 'Bài lõi CDQ chia để trị: cho n điểm trong không gian, mọi tọa độ x phân biệt nhau, tương tự y và z cũng phân biệt. Với mỗi điểm, đếm số điểm khác có cả ba tọa độ đều nhỏ hơn hẳn tọa độ của nó.', 'Dòng đầu chứa n. n dòng tiếp theo chứa x, y, z của từng điểm theo thứ tự gốc.', 'In ra n số trên một dòng: đáp án cho từng điểm theo thứ tự gốc.', '1 ≤ n ≤ 2000 trong bài lõi này; các tọa độ trong mỗi chiều đôi một khác nhau, trị tuyệt đối ≤ 10^9.', '[{"input": "4\n1 1 1\n2 2 2\n3 3 3\n4 4 4", "output": "0 1 2 3"}, {"input": "4\n4 1 4\n3 2 3\n2 3 2\n1 4 1", "output": "0 0 0 0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a06-tong-tren-duong-di-cay-hld', 'advanced-06', 'Tổng trên đường đi cây (HLD)', 'Bài lõi Heavy-Light Decomposition: cho cây n đỉnh, mỗi đỉnh có giá trị. Thao tác loại 1 đặt giá trị của một đỉnh. Thao tác loại 2 hỏi tổng giá trị các đỉnh trên đường đi giữa u và v (gồm cả hai đầu).', 'Dòng đầu chứa n, q. Dòng thứ hai chứa giá trị n đỉnh. n-1 dòng tiếp theo chứa các cạnh. q dòng tiếp theo: 1 pos val hoặc 2 u v.', 'In đáp án mỗi truy vấn loại 2 trên một dòng.', '1 ≤ n, q ≤ 10^5; |giá trị| ≤ 10^9.', '[{"input": "7 4\n1 2 3 4 5 6 7\n1 2\n1 3\n2 4\n2 5\n3 6\n3 7\n2 4 5\n2 4 6\n1 1 10\n2 4 6", "output": "11\n16\n25"}, {"input": "1 2\n5\n2 1 1\n1 1 -3", "output": "5"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a07-dem-mau-trong-cay-con-dsu-on-tree', 'advanced-07', 'Đếm màu trong cây con (DSU on Tree)', 'Bài lõi DSU on tree / small-to-large: cho cây n đỉnh gốc 1, mỗi đỉnh có một màu. Có q truy vấn, mỗi truy vấn cho đỉnh u và màu c, hỏi trong cây con của u có bao nhiêu đỉnh mang màu c.', 'Dòng đầu chứa n, q. Dòng thứ hai chứa màu của n đỉnh. n-1 dòng tiếp theo chứa các cạnh. q dòng tiếp theo chứa u, c.', 'In đáp án mỗi truy vấn trên một dòng.', '1 ≤ n, q ≤ 10^5; màu là số nguyên có trị tuyệt đối ≤ 10^9.', '[{"input": "7 4\n1 2 1 2 1 2 1\n1 2\n1 3\n2 4\n2 5\n3 6\n3 7\n1 1\n2 1\n3 2\n4 2", "output": "4\n1\n1\n1"}, {"input": "1 2\n5\n1 5\n1 6", "output": "1\n0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a08-dem-cap-dinh-khoang-cach-k-centroid-decomposition', 'advanced-08', 'Đếm cặp đỉnh khoảng cách ≤ K (Centroid Decomposition)', 'Bài lõi centroid decomposition, giới hạn nhỏ: cho cây n đỉnh cạnh không trọng số và số K. Hãy đếm số cặp đỉnh không thứ tự (u, v), u khác v, có khoảng cách (số cạnh) không vượt quá K.', 'Dòng đầu chứa n, K. n-1 dòng tiếp theo chứa các cạnh của cây.', 'In ra số cặp thỏa mãn.', '1 ≤ n ≤ 2000 trong bài lõi này; 0 ≤ K ≤ n.', '[{"input": "4 2\n1 2\n2 3\n3 4", "output": "5"}, {"input": "5 1\n1 2\n1 3\n1 4\n1 5", "output": "4"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a09-cay-steiner-tren-cay-virtual-tree', 'advanced-09', 'Cây Steiner trên cây (Virtual Tree)', 'Bài lõi virtual tree: cho cây n đỉnh cạnh không trọng số và q truy vấn. Mỗi truy vấn cho k đỉnh quan trọng; hãy tính tổng số cạnh của cây con nhỏ nhất chứa mọi đỉnh quan trọng đó (cây Steiner trên cây).', 'Dòng đầu chứa n, q. n-1 dòng tiếp theo chứa các cạnh. Mỗi truy vấn gồm một dòng: k tiếp theo là k đỉnh quan trọng.', 'In đáp án mỗi truy vấn trên một dòng.', '1 ≤ n, q ≤ 10^5; tổng k qua mọi truy vấn ≤ 10^5; các đỉnh quan trọng trong một truy vấn phân biệt.', '[{"input": "7 3\n1 2\n1 3\n2 4\n2 5\n3 6\n3 7\n2 4 5\n3 4 5 6\n1 4", "output": "2\n5\n0"}, {"input": "1 1\n1 1", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a10-to-hop-modulo-nguyen-to-nho-lucas', 'advanced-10', 'Tổ hợp modulo nguyên tố nhỏ (Lucas)', 'Cho q truy vấn, mỗi truy vấn yêu cầu C(n, k) mod 1000003, trong đó 1000003 là số nguyên tố và n, k có thể rất lớn so với modulo. Hãy dùng định lý Lucas.', 'Dòng đầu chứa q. q dòng tiếp theo chứa n, k.', 'In đáp án mỗi truy vấn trên một dòng.', '1 ≤ q ≤ 10^4; 0 ≤ k, n ≤ 10^18. Nếu k > n đáp án bằng 0.', '[{"input": "4\n5 2\n1000003 1\n1000004 1\n10 0", "output": "10\n0\n1\n1"}, {"input": "3\n0 0\n7 3\n7 8", "output": "1\n35\n0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a05-nguoi-du-lich-dp-bitmask', 'medium-10', 'Người du lịch (DP Bitmask)', 'Có n thành phố đánh số 0..n-1 và ma trận khoảng cách dist[i][j]. Xuất phát từ thành phố 0, hãy thăm mọi thành phố đúng một lần rồi quay về 0 với tổng quãng đường nhỏ nhất.', 'Dòng đầu chứa n. n dòng tiếp theo, mỗi dòng chứa n số dist[i][j].', 'In ra tổng quãng đường nhỏ nhất.', '1 ≤ n ≤ 12; 0 ≤ dist[i][j] ≤ 10^6; dist[i][i] = 0.', '[{"input": "4\n0 10 15 20\n10 0 35 25\n15 35 0 30\n20 25 30 0", "output": "80"}, {"input": "2\n0 5\n5 0", "output": "10"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a02-dem-cach-doi-tien-counting-dp', 'advanced-11', 'Đếm cách đổi tiền (Counting DP)', 'Có n mệnh giá xu, mỗi mệnh giá dùng không giới hạn lần. Hãy đếm số cách chọn xu để tổng đúng S, hai cách chỉ khác thứ tự xu được coi là một. In kết quả modulo 1.000.000.007.', 'Dòng đầu chứa n, S. Dòng thứ hai chứa n mệnh giá xu.', 'In ra số cách modulo 1.000.000.007.', '1 ≤ n ≤ 100; 0 ≤ S ≤ 5000; mệnh giá nguyên dương ≤ 5000.', '[{"input": "3 5\n1 2 5", "output": "4"}, {"input": "2 3\n2 3", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a03-dem-cap-nguyen-to-cung-nhau-mobius', 'advanced-12', 'Đếm cặp nguyên tố cùng nhau (Möbius)', 'Cho n và m. Hãy đếm số cặp (i, j) với 1 ≤ i ≤ n, 1 ≤ j ≤ m sao cho gcd(i, j) = 1.', 'Một dòng chứa n, m.', 'In ra số cặp nguyên tố cùng nhau.', '1 ≤ n, m ≤ 10^5.', '[{"input": "3 3", "output": "7"}, {"input": "1 1", "output": "1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a13-ky-vong-thu-thap-du-bo-xac-suat-ky-vong', 'advanced-13', 'Kỳ vọng thu thập đủ bộ (Xác suất, kỳ vọng)', 'Một bộ sưu tập có n loại thẻ phân biệt. Mỗi lần mua, bạn nhận một thẻ thuộc một loại ngẫu nhiên đều trong n loại, độc lập với các lần trước. Hãy tính kỳ vọng số lần mua để có đủ cả n loại, in dưới dạng phân số tối giản p/q.', 'Một dòng chứa số nguyên n.', 'In ra phân số tối giản p/q (luôn in cả mẫu số, kể cả khi q = 1).', '1 ≤ n ≤ 15.', '[{"input": "1", "output": "1/1"}, {"input": "2", "output": "3/1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a04-xor-lon-nhat-cua-tap-con-xor-basis', 'advanced-14', 'XOR lớn nhất của tập con (XOR Basis)', 'Cho dãy n số nguyên không âm. Hãy tìm giá trị XOR lớn nhất có thể tạo thành từ một tập con bất kỳ (có thể rỗng, XOR bằng 0).', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.', 'In ra XOR lớn nhất.', '1 ≤ n ≤ 10^5; 0 ≤ a[i] < 2^30.', '[{"input": "4\n3 10 5 25", "output": "31"}, {"input": "1\n0", "output": "0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a15-gia-tri-lon-nhat-cua-cac-duong-thang-cht-li-chao', 'advanced-15', 'Giá trị lớn nhất của các đường thẳng (CHT, Li Chao)', 'Bài lõi Li Chao tree: cho n đường thẳng y = m·x + b và q truy vấn, mỗi truy vấn cho x, hỏi giá trị lớn nhất của các đường thẳng tại x đó.', 'Dòng đầu chứa n, q. n dòng tiếp theo chứa m, b. q dòng tiếp theo chứa x.', 'In đáp án mỗi truy vấn trên một dòng.', '1 ≤ n, q ≤ 10^5; |m|, |b| ≤ 10^9; |x| ≤ 10^6 trong bài lõi này.', '[{"input": "3 4\n1 0\n-1 10\n0 3\n0\n5\n10\n-5", "output": "10\n5\n10\n15"}, {"input": "1 3\n2 3\n0\n1\n-1", "output": "3\n5\n1"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a16-cay-tim-kiem-toi-uu-knuth-optimization', 'advanced-16', 'Cây tìm kiếm tối ưu (Knuth Optimization)', 'Bài lõi tối ưu Knuth: cho n khóa có tần suất truy cập f[1..n]. Dựng cây tìm kiếm nhị phân chứa các khóa theo thứ tự; chi phí của một khóa bằng tần suất nhân độ sâu của nó (gốc sâu 1). Hãy tìm tổng chi phí nhỏ nhất.', 'Dòng đầu chứa n. Dòng thứ hai chứa n tần suất nguyên dương.', 'In ra tổng chi phí nhỏ nhất.', '1 ≤ n ≤ 500; 1 ≤ f[i] ≤ 10^6.', '[{"input": "4\n10 20 30 40", "output": "180"}, {"input": "1\n7", "output": "7"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a17-chon-dung-k-phan-tu-khong-ke-nhau-aliens-trick', 'advanced-17', 'Chọn đúng k phần tử không kề nhau (Aliens Trick)', 'Bài lõi Aliens trick (WQS binary search): cho mảng n số không âm và số k, hãy chọn đúng k phần tử sao cho không có hai phần tử nào kề nhau và tổng là lớn nhất. Dữ liệu bảo đảm chọn được k phần tử như vậy.', 'Dòng đầu chứa n, k. Dòng thứ hai chứa n số nguyên không âm.', 'In ra tổng lớn nhất.', '1 ≤ n ≤ 10^5; 1 ≤ k ≤ (n+1)/2; 0 ≤ a[i] ≤ 10^9.', '[{"input": "6 3\n5 1 5 1 5 1", "output": "15"}, {"input": "5 2\n10 1 10 1 10", "output": "20"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a18-tong-tren-moi-tap-con-sos-dp', 'advanced-18', 'Tổng trên mọi tập con (SOS DP)', 'Bài lõi SOS DP: cho mảng f kích thước 2^m và q truy vấn x, mỗi truy vấn hỏi tổng f[s] trên mọi s là tập con của x (s & ~x == 0).', 'Dòng đầu chứa m, q. Dòng thứ hai chứa 2^m số của f theo thứ tự chỉ số 0..2^m-1. q dòng tiếp theo chứa x.', 'In đáp án mỗi truy vấn trên một dòng.', '1 ≤ m ≤ 16; 1 ≤ q ≤ 10^5; |f[s]| ≤ 10^9; 0 ≤ x < 2^m.', '[{"input": "2 3\n1 2 3 4\n3\n1\n0", "output": "10\n3\n1"}, {"input": "1 2\n5 7\n1\n0", "output": "12\n5"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a19-xay-xau-khong-ke-nhau-giong-nhau-greedy-constructive', 'advanced-19', 'Xây xâu không kề nhau giống nhau (Greedy Constructive)', 'Cho số lượng ký tự A và B. Hãy xây xâu nhỏ nhất theo thứ tự từ điển gồm đúng từng ấy ký tự A, B sao cho không có hai ký tự kề nhau giống nhau. Nếu không thể, in -1.', 'Một dòng chứa hai số nguyên a, b: số lượng ký tự A và B.', 'In ra xâu nhỏ nhất theo thứ tự từ điển, hoặc -1 nếu không tồn tại.', '0 ≤ a, b ≤ 10^5, a + b ≥ 1.', '[{"input": "3 2", "output": "ABABA"}, {"input": "2 2", "output": "ABAB"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a06-luong-cuc-dai-dinic', 'advanced-20', 'Luồng cực đại (Dinic)', 'Cho mạng luồng có hướng n đỉnh, m cạnh, cạnh i đi từ u tới v với sức chứa c. Nguồn là đỉnh 1, đích là đỉnh n. Hãy tính giá trị luồng cực đại từ nguồn tới đích.', 'Dòng đầu chứa n, m. m dòng tiếp theo, mỗi dòng chứa u, v, c.', 'In ra giá trị luồng cực đại.', '2 ≤ n ≤ 200; 0 ≤ m ≤ 5000; 0 ≤ c ≤ 10^9.', '[{"input": "4 5\n1 2 10\n1 3 10\n2 4 4\n3 4 10\n2 3 2", "output": "14"}, {"input": "2 1\n1 2 7", "output": "7"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a21-dien-tich-va-diem-bien-cua-da-giac-hinh-hoc', 'advanced-21', 'Diện tích và điểm biên của đa giác (Hình học)', 'Cho đa giác đơn n đỉnh theo thứ tự (thuận hoặc ngược chiều kim đồng hồ), tọa độ nguyên. Hãy tính hai lần diện tích của đa giác và số điểm nguyên nằm trên biên của nó.', 'Dòng đầu chứa n. n dòng tiếp theo chứa x, y của từng đỉnh theo thứ tự.', 'In ra hai số: hai lần diện tích (không âm) và số điểm nguyên trên biên.', '3 ≤ n ≤ 10^5; |x|, |y| ≤ 10^9. Hai lần diện tích có thể tới khoảng 10^23 nên cần __int128 khi tính và in.', '[{"input": "4\n0 0\n2 0\n2 2\n0 2", "output": "8 8"}, {"input": "3\n0 0\n4 0\n0 3", "output": "12 8"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a22-tro-choi-boc-soi-nhieu-dong-game-theory-grundy', 'advanced-22', 'Trò chơi bốc sỏi nhiều đống (Game Theory, Grundy)', 'Có n đống sỏi. Mỗi nước đi, người chơi chọn một đống và bốc từ 1 đến K viên khỏi đống đó. Người bốc được viên cuối cùng thắng. Hai người chơi tối ưu. Hãy xác định người đi trước thắng hay thua, đồng thời in giá trị Grundy xor của toàn bộ vị thế.', 'Dòng đầu chứa n, K. Dòng thứ hai chứa số viên của n đống.', 'In ra First nếu người đi trước thắng, Second nếu thua, kèm giá trị xor Grundy trên cùng một dòng.', '1 ≤ n ≤ 10^5; 1 ≤ K ≤ 10^9; số viên mỗi đống ≤ 10^18.', '[{"input": "3 2\n1 2 3", "output": "First 3"}, {"input": "2 3\n4 4", "output": "Second 0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a23-mang-hau-to-suffix-array', 'advanced-23', 'Mảng hậu tố (Suffix Array)', 'Bài lõi suffix array, giới hạn nhỏ: cho xâu S gồm chữ cái thường. Hãy in mảng hậu tố của S: các vị trí bắt đầu (đánh số từ 0) của mọi hậu tố, sắp xếp theo thứ tự từ điển của hậu tố tương ứng.', 'Một dòng chứa xâu S.', 'In ra các vị trí bắt đầu trên một dòng theo thứ tự hậu tố tăng dần.', '1 ≤ |S| ≤ 2000 trong bài lõi này, chỉ gồm chữ cái thường a-z.', '[{"input": "banana", "output": "5 3 1 0 4 2"}, {"input": "aaaa", "output": "3 2 1 0"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a24-tim-nhieu-mau-cung-luc-aho-corasick', 'advanced-24', 'Tìm nhiều mẫu cùng lúc (Aho–Corasick)', 'Bài lõi Aho–Corasick: cho k mẫu và một văn bản T, tất cả gồm chữ cái thường. Hãy đếm tổng số lần xuất hiện của mọi mẫu trong T, tính cả chồng lấp và mẫu này là hậu tố của mẫu khác.', 'Dòng đầu chứa k. k dòng tiếp theo chứa các mẫu. Dòng cuối chứa văn bản T.', 'In ra tổng số lần xuất hiện.', '1 ≤ k ≤ 10^4; tổng độ dài các mẫu và |T| ≤ 10^5, chỉ gồm chữ cái thường a-z.', '[{"input": "3\nhe\nshe\nhis\nushers", "output": "2"}, {"input": "2\na\naa\naaa", "output": "5"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true),
  ('advanced-a25-nhan-da-thuc-modulo-fft-ntt', 'advanced-25', 'Nhân đa thức modulo (FFT / NTT)', 'Bài lõi FFT/NTT, giới hạn nhỏ: cho hai đa thức A, B với hệ số nguyên, hãy tính tích chập của chúng modulo 998244353 (số nguyên tố phù hợp NTT). Hệ số của tích tại bậc t bằng tổng A[i]·B[t-i] lấy modulo.', 'Dòng đầu chứa n, m: số hệ số của A và B. Dòng thứ hai chứa n hệ số của A từ bậc thấp tới cao. Dòng thứ ba chứa m hệ số của B.', 'In ra n+m-1 hệ số của tích, mỗi hệ số trong [0, 998244352].', '1 ≤ n, m ≤ 4096 trong bài lõi này; 0 ≤ hệ số < 998244353.', '[{"input": "3 3\n1 2 3\n4 5 6", "output": "4 13 28 27 18"}, {"input": "1 1\n7\n8", "output": "56"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // TODO: Đọc dữ liệu từ stdin, xử lý và in kết quả ra stdout.
    return 0;
}
', true)
on conflict (id) do update set
  topic_id = excluded.topic_id,
  title = excluded.title,
  statement = excluded.statement,
  input_format = excluded.input_format,
  output_format = excluded.output_format,
  constraints = excluded.constraints,
  sample_tests = excluded.sample_tests,
  time_limit_ms = excluded.time_limit_ms,
  memory_limit_kb = excluded.memory_limit_kb,
  starter_code = excluded.starter_code,
  is_published = excluded.is_published,
  updated_at = now();

select count(*) as so_bai_da_nap from public.problems where is_published;
