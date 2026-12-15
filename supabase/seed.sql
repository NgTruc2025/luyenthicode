-- Seed công khai cho MVP: 70 chuyên đề và 5 bài mẫu.
-- File này KHÔNG chứa test ẩn, lời giải giáo viên hay khóa bí mật.
-- Có thể chạy lại nhiều lần nhờ ON CONFLICT DO UPDATE.

insert into public.topics (id, level, position, title) values
  ('basic-01', 'basic', 1, 'Làm quen C++'),
  ('basic-02', 'basic', 2, 'Biến, kiểu dữ liệu'),
  ('basic-03', 'basic', 3, 'Rẽ nhánh'),
  ('basic-04', 'basic', 4, 'Vòng lặp'),
  ('basic-05', 'basic', 5, 'Vòng lặp lồng nhau'),
  ('basic-06', 'basic', 6, 'Mảng một chiều'),
  ('basic-07', 'basic', 7, 'Mảng đếm'),
  ('basic-08', 'basic', 8, 'Mảng hai chiều'),
  ('basic-09', 'basic', 9, 'Xâu ký tự'),
  ('basic-10', 'basic', 10, 'Hàm, vector, sort'),
  ('basic-11', 'basic', 11, 'Nhập xuất file'),
  ('basic-12', 'basic', 12, 'Số học'),
  ('basic-13', 'basic', 13, 'Sàng nguyên tố'),
  ('basic-14', 'basic', 14, 'Số lớn, đồng dư'),
  ('basic-15', 'basic', 15, 'Đệ quy'),
  ('basic-16', 'basic', 16, 'Quay lui'),
  ('basic-17', 'basic', 17, 'Nhánh cận'),
  ('basic-18', 'basic', 18, 'Greedy'),
  ('basic-19', 'basic', 19, 'Prefix Sum'),
  ('basic-20', 'basic', 20, 'Two Pointers, Binary Search'),
  ('medium-01', 'medium', 1, 'Greedy, STL'),
  ('medium-02', 'medium', 2, 'Monotonic Stack, Deque'),
  ('medium-03', 'medium', 3, 'Binary Search on Answer'),
  ('medium-04', 'medium', 4, 'Two Pointers, Sweep Line'),
  ('medium-05', 'medium', 5, 'Bitmask, Meet in the Middle'),
  ('medium-06', 'medium', 6, 'Quy hoạch động'),
  ('medium-07', 'medium', 7, 'Knapsack'),
  ('medium-08', 'medium', 8, 'LIS / LCS'),
  ('medium-09', 'medium', 9, 'Interval DP'),
  ('medium-10', 'medium', 10, 'DP Bitmask, DP Digit'),
  ('medium-11', 'medium', 11, 'Fenwick, Sparse Table'),
  ('medium-12', 'medium', 12, 'Segment Tree'),
  ('medium-13', 'medium', 13, 'Lazy Propagation'),
  ('medium-14', 'medium', 14, 'DFS / BFS'),
  ('medium-15', 'medium', 15, 'DSU'),
  ('medium-16', 'medium', 16, 'Dijkstra, Floyd'),
  ('medium-17', 'medium', 17, 'Topo Sort, Cây khung'),
  ('medium-18', 'medium', 18, 'Euler Tour, LCA'),
  ('medium-19', 'medium', 19, 'DP trên cây, Rerooting'),
  ('medium-20', 'medium', 20, 'Tổ hợp, Bao hàm–loại trừ'),
  ('medium-21', 'medium', 21, 'Số học'),
  ('medium-22', 'medium', 22, 'Hashing'),
  ('medium-23', 'medium', 23, 'KMP, Z-function'),
  ('medium-24', 'medium', 24, 'Trie'),
  ('medium-25', 'medium', 25, 'Luyện đề, thi thử'),
  ('advanced-01', 'advanced', 1, 'Segment Tree tuỳ biến'),
  ('advanced-02', 'advanced', 2, 'Dynamic Seg, Seg Merging'),
  ('advanced-03', 'advanced', 3, 'Persistent Segment Tree'),
  ('advanced-04', 'advanced', 4, 'Parallel BS, Offline'),
  ('advanced-05', 'advanced', 5, 'CDQ'),
  ('advanced-06', 'advanced', 6, 'HLD'),
  ('advanced-07', 'advanced', 7, 'DSU on Tree'),
  ('advanced-08', 'advanced', 8, 'Centroid Decomposition'),
  ('advanced-09', 'advanced', 9, 'Virtual Tree, KRT'),
  ('advanced-10', 'advanced', 10, 'Tổ hợp nâng cao'),
  ('advanced-11', 'advanced', 11, 'Counting DP'),
  ('advanced-12', 'advanced', 12, 'Số học, Möbius'),
  ('advanced-13', 'advanced', 13, 'Xác suất, kỳ vọng'),
  ('advanced-14', 'advanced', 14, 'Gauss, XOR Basis'),
  ('advanced-15', 'advanced', 15, 'CHT, Li Chao'),
  ('advanced-16', 'advanced', 16, 'D&C Opt, Knuth Opt'),
  ('advanced-17', 'advanced', 17, 'Aliens, Monotonic DP'),
  ('advanced-18', 'advanced', 18, 'SOS DP, Broken Profile'),
  ('advanced-19', 'advanced', 19, 'Greedy, Constructive'),
  ('advanced-20', 'advanced', 20, 'Network Flow'),
  ('advanced-21', 'advanced', 21, 'Hình học'),
  ('advanced-22', 'advanced', 22, 'Game Theory'),
  ('advanced-23', 'advanced', 23, 'Suffix Array'),
  ('advanced-24', 'advanced', 24, 'Aho–Corasick'),
  ('advanced-25', 'advanced', 25, 'FFT / NTT')
on conflict (id) do update set level=excluded.level, position=excluded.position, title=excluded.title;

insert into public.problems (
  id, topic_id, title, statement, input_format, output_format, constraints,
  sample_tests, time_limit_ms, memory_limit_kb, starter_code, is_published
) values
  ('basic-sum-two', 'basic-01', 'Tổng hai số nguyên', 'Cho hai số nguyên a và b. Hãy in ra tổng a + b.', 'Một dòng chứa hai số nguyên a, b cách nhau bởi dấu cách.', 'In ra tổng a + b.', '-10^9 ≤ a, b ≤ 10^9', '[{"input":"3 5\n","output":"8\n"},{"input":"-7 2\n","output":"-5\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.

    return 0;
}
', true),
  ('basic-even-odd', 'basic-03', 'Chẵn hay lẻ', 'Cho số nguyên n. In ra EVEN nếu n là số chẵn, ngược lại in ra ODD.', 'Một dòng chứa số nguyên n.', 'In ra EVEN hoặc ODD.', '-10^18 ≤ n ≤ 10^18', '[{"input":"10\n","output":"EVEN\n"},{"input":"-3\n","output":"ODD\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.

    return 0;
}
', true),
  ('basic-sum-1-n', 'basic-04', 'Tổng từ 1 đến n', 'Cho số nguyên dương n. Hãy tính tổng 1 + 2 + ... + n.', 'Một dòng chứa số nguyên dương n.', 'In ra tổng cần tính.', '1 ≤ n ≤ 10^9', '[{"input":"5\n","output":"15\n"},{"input":"100\n","output":"5050\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.

    return 0;
}
', true),
  ('basic-max-array', 'basic-06', 'Phần tử lớn nhất', 'Cho dãy gồm n số nguyên. Hãy in ra phần tử lớn nhất trong dãy.', 'Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.', 'In ra phần tử lớn nhất.', '1 ≤ n ≤ 10^5; mỗi phần tử có giá trị tuyệt đối không quá 10^9', '[{"input":"5\n3 9 -2 9 4\n","output":"9\n"},{"input":"4\n-8 -3 -10 -1\n","output":"-1\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.

    return 0;
}
', true),
  ('basic-count-vowels', 'basic-09', 'Đếm nguyên âm', 'Cho một xâu không chứa dấu cách. Hãy đếm số ký tự là nguyên âm tiếng Anh a, e, i, o, u (không phân biệt hoa thường).', 'Một dòng chứa xâu s.', 'In ra số nguyên âm trong s.', '1 ≤ độ dài s ≤ 10^5; s chỉ gồm chữ cái tiếng Anh', '[{"input":"Education\n","output":"5\n"},{"input":"bcdfg\n","output":"0\n"}]'::jsonb, 1000, 262144, '#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.

    return 0;
}
', true)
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
