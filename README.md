# DreamLab ✨ — Học Tin học bằng trải nghiệm

**DreamLab v1.0.1 · Bản phát hành đầu tiên (Release 1)**

Trang web thực hành Tin học Tiểu học dành cho học sinh lớp 3–5: luyện chuột, luyện gõ 10 ngón, gõ tiếng Việt, quản lý tệp, an toàn Internet, soạn thảo, phím tắt, lập trình lệnh và đua tên lửa. Ứng dụng chạy hoàn toàn trong trình duyệt, không cần cơ sở dữ liệu.

## Công nghệ

- Vite + React 18 + TypeScript (kiểm tra ở strict mode)
- Tailwind CSS 3 + Nunito và font dự phòng
- React Router với cấu hình SPA rewrite cho Vercel
- SVG nội bộ; lucide-react, canvas-confetti; âm thanh tạo bằng Web Audio API
- localStorage cho tiến độ, sao, huy hiệu và hồ sơ học sinh trên máy đang dùng

## Cấu trúc repository

```text
DreamLab/
  .github/workflows/ci.yml
  public/favicon.svg
  scripts/check-source.mjs
  scripts/test-*.mjs
  src/
    main.tsx
    App.tsx
    index.css
    components/
    context/
    data/
    features/
    hooks/
    pages/
    types/
    utils/
  docs/
  package.json
  package-lock.json
  index.html
  vite.config.ts
  tsconfig.json
  tsconfig.node.json
  tailwind.config.js
  postcss.config.js
  vercel.json
  PUBLISH_DREAMLAB.ps1
```

**Cực kỳ quan trọng:** Cần xác minh trên **commit GitHub** trước khi Import Vercel. Khi đưa lên GitHub, `src`, `scripts` và `.github` phải nằm **cùng cấp với** `package.json`. Không upload file ZIP như một file duy nhất. Không đặt tất cả tệp vào một thư mục con ngoài ý muốn.

## Chạy và kiểm tra trên máy

Cài **Node.js 24.x**, npm và Git. Mở terminal tại thư mục chứa `package.json`:

```bash
node --version
npm --version
npm ci
npm run verify
npm run dev
```

Mở <http://localhost:5173>. Khi `npm run verify` thành công, TypeScript và Vite tạo bản production trong `dist`.

Các lệnh:

| Lệnh | Mục đích |
|---|---|
| `npm ci` | Cài đúng dependency trong lockfile |
| `npm run check:source` | Kiểm tra đầy đủ tệp, import và lockfile |
| `npm test` | Chạy kiểm thử tự động |
| `npm run typecheck` | Kiểm tra TypeScript của app và Vite config |
| `npm run build` | Kiểm tra TypeScript, sau đó build Vite |
| `npm run verify` | Tổng hợp check:source + test + build |
| `npm run preview` | Xem bản production tại localhost:4173 |

`npm run build` chỉ phụ thuộc vào TypeScript và Vite; các script xác thực bổ sung chạy riêng ở CI để việc build không bị phụ thuộc sai vào một file kiểm thử.

## Đưa lên GitHub và Vercel

Xem **[docs/DEPLOY_GITHUB_VERCEL.md](docs/DEPLOY_GITHUB_VERCEL.md)**. Tài liệu hướng dẫn tạo **repository GitHub mới, rỗng tên `DreamLab`**, push nguyên cây mã nguồn, kiểm tra file trong commit, chờ GitHub Actions xanh rồi import vào Vercel.

### Quy trình tối thiểu

1. `npm ci` và `npm run verify` trên Node 24, phải hoàn thành không lỗi.
2. Tạo repo **DreamLab** trên GitHub, **không chọn** thêm README, .gitignore hoặc license khi tạo.
3. **Ưu tiên Git Bundle** đã commit sẵn toàn bộ file; hoặc từ đúng thư mục gốc ZIP, `git init -b main`, `git add -A`, kiểm tra `git ls-files` và push lên repo mới.
4. Đợi GitHub Actions `DreamLab - Verify and Build` thành công.
5. Import repo DreamLab vào Vercel với **Root Directory `./`**, Node 24, Build Command `npm run build`, Output Directory `dist`.
6. Thử URL sâu như `/lop/3/chuot`, `/lop/4/tieng-viet`, `/lop/5/lap-trinh` sau khi deploy.

## Nội dung học

- **Lớp 3:** 5 kỹ năng chuột; 5 cấp luyện gõ 10 ngón với bàn phím ảo, bàn tay SVG, F/J và Shift tay đối diện.
- **Lớp 4:** luyện quy tắc Telex/VNI, quản lý thư mục mô phỏng, tình huống an toàn Internet.
- **Lớp 5:** định dạng văn bản, phím tắt, 5 mê cung lệnh, trò gõ đưa tên lửa tới đích.
- **Hệ thống chung:** Cú Mèo Bíp, sao, huy hiệu, âm thanh, xóa tiến độ/đổi học sinh trên thiết bị dùng chung.

## Bảo mật và giới hạn

- Tiến độ chỉ nằm trong localStorage **của trình duyệt hiện tại**, không đồng bộ giữa các thiết bị.
- Không thu thập hoặc gửi thông tin học sinh lên máy chủ. Nên dùng biệt danh thay vì họ tên thật.
- Trình duyệt không thể kiểm chứng ngón tay học sinh thực sự sử dụng; cần giáo viên hướng dẫn trực tiếp.
- Phần luyện Telex/VNI là bộ chuyển đổi sư phạm; với bộ gõ hệ thống, cần điều chỉnh chế độ phù hợp khi thực hành.
- Hoạt động kéo thả và phím tắt được thiết kế chủ yếu cho máy tính có chuột và bàn phím thật.
- Không có chứng nhận hay xác minh chính thức từ Bộ Giáo dục; nội dung được xây dựng tham chiếu kỹ năng Tin học cơ bản.

## Phạm vi kiểm thử bản bàn giao

Đã kiểm tra bằng các công cụ có sẵn: 71 bài kiểm thử logic, kiểm tra cấu trúc/import, rà cú pháp, kiểm tra mẫu type theo khai báo mô phỏng. **Chưa chạy được `npm ci`/`npm run build` với dependency thật trong môi trường tạo gói do registry không truy cập được.** `npm run verify` trên máy Node 24 và GitHub Actions sẽ là điều kiện xác nhận phát hành thực tế. Không coi bản ZIP là đã production-build thành công cho đến khi có log xác nhận.

Chi tiết: [docs/RELEASE_CHECKLIST.md](docs/RELEASE_CHECKLIST.md).


## Cách chống thiếu mã nguồn trong bản deploy

Tải thêm **DreamLab-GitHub-Upload-Kit.zip** có Git Bundle và công cụ upload tự kiểm tra.
Sau khi chạy thành công, nhánh `main` trên GitHub **phải chứa** `src/main.tsx`, `src/App.tsx` và toàn bộ file trong `src/`.

Không thể khắc phục lỗi thiếu thư mục trên GitHub bằng cách sửa `include` trong `tsconfig.json`, vì `tsconfig.json` hiện đã đúng. Điều kiện kiểm tra chính xác là nội dung Git **đã push lên remote**, không chỉ là cấu trúc ZIP ở máy.

Để tự kiểm tra trong bản clone của GitHub:

```bash
git ls-tree -r --name-only HEAD -- src
git cat-file -e HEAD:src/main.tsx
git cat-file -e HEAD:src/App.tsx
```

Đừng import Vercel nếu chưa có đủ file. Xem `docs/GITHUB_VERIFY.md`.
