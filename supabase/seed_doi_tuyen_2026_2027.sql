-- Seed công khai ngân hàng bài luyện: 6 bài.
-- Không chứa test ẩn, lời giải giáo viên hay khóa bí mật.

insert into public.problems (
  id, topic_id, title, statement, input_format, output_format, constraints,
  sample_tests, time_limit_ms, memory_limit_kb, starter_code, is_published,
  source_province, source_year_label, source_exam, source_grade, source_url, algorithm_tags, difficulty
) values
  ('province-an-giang-2026-2027-den-luoi', 'basic-19', 'Đèn Lưới (An Giang 2026-2027)', 'Bảng M dòng, N cột ban đầu mọi đèn tắt. Thực hiện Q thao tác, mỗi thao tác đảo trạng thái mọi đèn trong hình chữ nhật từ ô (x,y) đến ô (u,v). Đếm số đèn bật sau Q thao tác.', 'Dòng 1 chứa M, N, Q. Q dòng tiếp theo, mỗi dòng chứa x y u v.', 'Một số nguyên là số đèn bật.', 'M*N ≤ 10^6; Q ≤ 10^6; 1 ≤ x ≤ u ≤ M; 1 ≤ y ≤ v ≤ N.', '[{"input":"2 3 2\n1 1 2 2\n1 2 2 3\n","output":"4\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'An Giang', '2026-2027', 'Chọn đội tuyển HSG quốc gia', 'THPT', 'https://oj.uniedu.vn/problem/angiang1', array['Mảng hiệu 2D', 'Tổng tiền tố', 'Chẵn lẻ']::text[], 'Dễ - Trung bình'),
  ('province-an-giang-2026-2027-sum', 'medium-11', 'SUM (An Giang 2026-2027)', 'Cho dãy A gồm N số. Có Q sự kiện: loại 1 i v gán A[i]=v; loại 2 l r k yêu cầu tính tổng_{i=l..r} tổng_{j=l..r} (A[i]+A[j])^k modulo 10^9+7.', 'Dòng 1 chứa N, Q. Dòng 2 chứa dãy A. Q dòng tiếp theo mô tả sự kiện loại 1 hoặc loại 2.', 'Với mỗi sự kiện loại 2, in kết quả modulo 10^9+7 trên một dòng.', 'N,Q ≤ 2*10^5; 0 ≤ A[i], v ≤ 10^9; 1 ≤ k ≤ 5.', '[{"input":"3 3\n1 2 3\n2 1 3 1\n1 2 0\n2 1 2 2\n","output":"36\n6\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'An Giang', '2026-2027', 'Chọn đội tuyển HSG quốc gia', 'THPT', 'https://oj.uniedu.vn/problem/sumangiang', array['Fenwick', 'Khai triển nhị thức', 'Modulo']::text[], 'Trung bình - Khó'),
  ('province-dong-thap-2026-2027-cay-khung-gcd', 'medium-17', 'Bài 1 - Cây khung GCD (Đồng Tháp 2026-2027)', 'Đồ thị đầy đủ n đỉnh, đỉnh i có giá trị a[i], cạnh (u,v) có trọng số gcd(a[u],a[v]). Tìm trọng số cây khung lớn nhất; n=1 cho kết quả 0.', 'Dòng 1 chứa n. Dòng 2 chứa n số a[1..n].', 'Một số nguyên là trọng số cây khung lớn nhất.', '1 ≤ n ≤ 10^6; 1 ≤ a[i] ≤ 10^6.', '[{"input":"7\n8 15 7 11 6 5 12\n","output":"20\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Đồng Tháp', '2026-2027', 'Chọn đội tuyển HSG quốc gia', 'THPT', 'https://oj.uniedu.vn/problem/dthap1', array['Cây khung lớn nhất', 'DSU', 'Sàng bội', 'Ước chung lớn nhất']::text[], 'Khó vừa'),
  ('province-vinh-long-2026-2027-dzero27', 'basic-12', 'DZERO27 (Vĩnh Long 2026-2027)', 'Đếm số chữ số 0 liên tiếp ở cuối N! và in kết quả modulo 10^9+7.', 'Một dòng chứa số nguyên dương N.', 'Số chữ số 0 cuối của N! modulo 10^9+7.', 'Giới hạn chấm của bản chuyển đổi: 1 ≤ N ≤ 10^18 (giới hạn lớn ghi trong mô tả đề UNIOJ; các subtask của nguồn chỉ tới 10^6, đây không khẳng định là giới hạn gốc của Sở).', '[{"input":"10\n","output":"2\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Vĩnh Long', '2026-2027', 'Chọn đội tuyển HSG quốc gia', 'THPT', 'https://oj.uniedu.vn/problem/dzero27', array['Số học', 'Công thức Legendre', 'Giai thừa']::text[], 'Dễ'),
  ('province-vinh-long-2026-2027-adigit2027', 'basic-14', 'ADIGIT2027 (Vĩnh Long 2026-2027)', 'Tìm chữ số khác 0 cuối cùng của N!.', 'Một dòng chứa số nguyên dương N.', 'Một chữ số là chữ số khác 0 cuối cùng của N!.', 'Giới hạn chấm của bản chuyển đổi: 1 ≤ N ≤ 10^9 (giới hạn lớn ghi trong mô tả đề UNIOJ; subtask của nguồn chỉ tới 10^6, đây không khẳng định là giới hạn gốc của Sở).', '[{"input":"7\n","output":"4\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Vĩnh Long', '2026-2027', 'Chọn đội tuyển HSG quốc gia', 'THPT', 'https://oj.uniedu.vn/problem/vlong1', array['Số học', 'Giai thừa', 'Chữ số cuối khác 0', 'Đệ quy']::text[], 'Trung bình'),
  ('province-vinh-long-2026-2027-bdarr27', 'medium-01', 'BDARR27 (Vĩnh Long 2026-2027)', 'Chia dãy a gồm n số thành đúng k đoạn liên tiếp không rỗng. Phần tử thuộc đoạn thứ j được nhân với j. Tìm tổng lớn nhất có thể.', 'Dòng 1 chứa n, k. Dòng 2 chứa n số a[1..n].', 'Một số nguyên là tổng lớn nhất.', '1 ≤ k ≤ n ≤ 10^5; |a[i]| ≤ 10^9. Đáp án có thể vượt 64-bit.', '[{"input":"9 3\n-6 5 -7 5 1 -3 -2 3 5\n","output":"18\n"}]'::jsonb, 2000, 262144, '#include <bits/stdc++.h>
using namespace std;
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);
    // TODO: doc du lieu tu stdin va in ket qua ra stdout
    return 0;
}
', true, 'Vĩnh Long', '2026-2027', 'Chọn đội tuyển HSG quốc gia', 'THPT', 'https://oj.uniedu.vn/problem/vlong2', array['Tham lam', 'Tổng hậu tố', 'Sắp xếp']::text[], 'Trung bình - Khó')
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
