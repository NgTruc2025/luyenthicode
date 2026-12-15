// Dữ liệu công khai của MVP: lộ trình và 5 bài mẫu.
// Tuyệt đối không đặt test ẩn, lời giải giáo viên hoặc khóa bí mật trong file này.
(function (global) {
  "use strict";

  const LEVELS = [
    {
      id: "basic",
      name: "Cơ bản",
      duration: "4 tháng",
      audience: "Người mới bắt đầu, ôn học sinh giỏi THCS",
      topics: [
        "Làm quen C++", "Biến, kiểu dữ liệu", "Rẽ nhánh", "Vòng lặp",
        "Vòng lặp lồng nhau", "Mảng một chiều", "Mảng đếm", "Mảng hai chiều",
        "Xâu ký tự", "Hàm, vector, sort", "Nhập xuất file", "Số học",
        "Sàng nguyên tố", "Số lớn, đồng dư", "Đệ quy", "Quay lui",
        "Nhánh cận", "Greedy", "Prefix Sum", "Two Pointers, Binary Search"
      ]
    },
    {
      id: "medium",
      name: "Trung bình",
      duration: "5 tháng",
      audience: "Vững thuật toán, ôn học sinh giỏi THPT",
      topics: [
        "Greedy, STL", "Monotonic Stack, Deque", "Binary Search on Answer",
        "Two Pointers, Sweep Line", "Bitmask, Meet in the Middle",
        "Quy hoạch động", "Knapsack", "LIS / LCS", "Interval DP",
        "DP Bitmask, DP Digit", "Fenwick, Sparse Table", "Segment Tree",
        "Lazy Propagation", "DFS / BFS", "DSU", "Dijkstra, Floyd",
        "Topo Sort, Cây khung", "Euler Tour, LCA", "DP trên cây, Rerooting",
        "Tổ hợp, Bao hàm–loại trừ", "Số học", "Hashing", "KMP, Z-function",
        "Trie", "Luyện đề, thi thử"
      ]
    },
    {
      id: "advanced",
      name: "Nâng cao",
      duration: "5 tháng",
      audience: "Thuật toán cao cấp, hướng tới kỳ thi chọn đội tuyển",
      topics: [
        "Segment Tree tuỳ biến", "Dynamic Seg, Seg Merging",
        "Persistent Segment Tree", "Parallel BS, Offline", "CDQ", "HLD",
        "DSU on Tree", "Centroid Decomposition", "Virtual Tree, KRT",
        "Tổ hợp nâng cao", "Counting DP", "Số học, Möbius",
        "Xác suất, kỳ vọng", "Gauss, XOR Basis", "CHT, Li Chao",
        "D&C Opt, Knuth Opt", "Aliens, Monotonic DP",
        "SOS DP, Broken Profile", "Greedy, Constructive", "Network Flow",
        "Hình học", "Game Theory", "Suffix Array", "Aho–Corasick", "FFT / NTT"
      ]
    }
  ];

  const TOPICS = LEVELS.flatMap((level) =>
    level.topics.map((title, index) => ({
      id: `${level.id}-${String(index + 1).padStart(2, "0")}`,
      level: level.id,
      levelName: level.name,
      position: index + 1,
      title
    }))
  );

  const STARTER_CODE = `#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Viết chương trình của em tại đây.

    return 0;
}
`;

  const PROBLEMS = [
    {
      id: "basic-sum-two",
      topicId: "basic-01",
      title: "Tổng hai số nguyên",
      statement: "Cho hai số nguyên a và b. Hãy in ra tổng a + b.",
      inputFormat: "Một dòng chứa hai số nguyên a, b cách nhau bởi dấu cách.",
      outputFormat: "In ra tổng a + b.",
      constraints: "-10^9 ≤ a, b ≤ 10^9",
      timeLimitMs: 1000,
      memoryLimitKb: 262144,
      sampleTests: [
        { input: "3 5\n", output: "8\n" },
        { input: "-7 2\n", output: "-5\n" }
      ],
      starterCode: STARTER_CODE
    },
    {
      id: "basic-even-odd",
      topicId: "basic-03",
      title: "Chẵn hay lẻ",
      statement: "Cho số nguyên n. In ra EVEN nếu n là số chẵn, ngược lại in ra ODD.",
      inputFormat: "Một dòng chứa số nguyên n.",
      outputFormat: "In ra EVEN hoặc ODD.",
      constraints: "-10^18 ≤ n ≤ 10^18",
      timeLimitMs: 1000,
      memoryLimitKb: 262144,
      sampleTests: [
        { input: "10\n", output: "EVEN\n" },
        { input: "-3\n", output: "ODD\n" }
      ],
      starterCode: STARTER_CODE
    },
    {
      id: "basic-sum-1-n",
      topicId: "basic-04",
      title: "Tổng từ 1 đến n",
      statement: "Cho số nguyên dương n. Hãy tính tổng 1 + 2 + ... + n.",
      inputFormat: "Một dòng chứa số nguyên dương n.",
      outputFormat: "In ra tổng cần tính.",
      constraints: "1 ≤ n ≤ 10^9",
      timeLimitMs: 1000,
      memoryLimitKb: 262144,
      sampleTests: [
        { input: "5\n", output: "15\n" },
        { input: "100\n", output: "5050\n" }
      ],
      starterCode: STARTER_CODE
    },
    {
      id: "basic-max-array",
      topicId: "basic-06",
      title: "Phần tử lớn nhất",
      statement: "Cho dãy gồm n số nguyên. Hãy in ra phần tử lớn nhất trong dãy.",
      inputFormat: "Dòng đầu chứa n. Dòng thứ hai chứa n số nguyên.",
      outputFormat: "In ra phần tử lớn nhất.",
      constraints: "1 ≤ n ≤ 10^5; mỗi phần tử có giá trị tuyệt đối không quá 10^9",
      timeLimitMs: 1000,
      memoryLimitKb: 262144,
      sampleTests: [
        { input: "5\n3 9 -2 9 4\n", output: "9\n" },
        { input: "4\n-8 -3 -10 -1\n", output: "-1\n" }
      ],
      starterCode: STARTER_CODE
    },
    {
      id: "basic-count-vowels",
      topicId: "basic-09",
      title: "Đếm nguyên âm",
      statement: "Cho một xâu không chứa dấu cách. Hãy đếm số ký tự là nguyên âm tiếng Anh a, e, i, o, u (không phân biệt hoa thường).",
      inputFormat: "Một dòng chứa xâu s.",
      outputFormat: "In ra số nguyên âm trong s.",
      constraints: "1 ≤ độ dài s ≤ 10^5; s chỉ gồm chữ cái tiếng Anh",
      timeLimitMs: 1000,
      memoryLimitKb: 262144,
      sampleTests: [
        { input: "Education\n", output: "5\n" },
        { input: "bcdfg\n", output: "0\n" }
      ],
      starterCode: STARTER_CODE
    }
  ];

  const api = { LEVELS, TOPICS, PROBLEMS, STARTER_CODE };
  global.LUYEN_THI_CP_DATA = api;
  if (typeof module !== "undefined" && module.exports) module.exports = api;
})(typeof window !== "undefined" ? window : globalThis);
