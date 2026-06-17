# MotorRental

Du an gom 2 phan:

- `MotorRental.Infrastructure.Presentation`: ASP.NET Core API, chay o `http://localhost:5043` khi chay chung hoac `https://localhost:7225` khi chay rieng.
- `MotorRental.UI`: Angular UI, chay o `http://localhost:4200`.

## Yeu cau

- .NET SDK 8 hoac moi hon.
- Node.js va npm.
- SQL Server LocalDB hoac SQL Server.

## Chay nhanh tren may local

### Cach de nhat

Tren Windows, chay file nay tu thu muc goc:

```text
start-web.cmd
```

Lenh nay build Angular, copy frontend vao API, roi chay chung tai:

- App: `http://localhost:5043`
- Swagger API: `http://localhost:5043/swagger`

Dung link `http://...` de tranh canh bao chung chi HTTPS local tren Chrome.

Neu muon chay rieng API va UI khi dev frontend, dung:

```text
start-all.cmd
```

Lenh nay se mo 2 cua so rieng:

- API: `https://localhost:7225/swagger`
- UI: `http://localhost:4200`

Neu port `4200` dang ban, UI se tu chay o `http://localhost:4201`.

Neu muon chay tung phan:

```text
start-api.cmd
start-ui.cmd
```

### Chay bang lenh thu cong

Tu thu muc goc du an:

```powershell
dotnet restore
dotnet build MotorRental.API.sln
dotnet test MotorRental.API.sln --no-build
```

Chay API:

```powershell
dotnet run --project MotorRental.Infrastructure.Presentation\MotorRental.Infrastructure.Presentation.csproj --launch-profile https
```

Lan chay API dau tien se tu tao database `MotorRentalDb` tren LocalDB va apply migrations neu dang chay moi truong `Development`.

Mo terminal khac de chay UI:

```powershell
cd MotorRental.UI
npm install
npm start
```

Sau do mo:

- UI: `http://localhost:4200`
- Swagger API: `https://localhost:7225/swagger`

## Tai khoan seed

Cac tai khoan mac dinh duoc tao tu migrations:

- Admin: `admin@gmail.com`
- Owner: `owner@gmail.com`
- Visitor: `visitor@gmail.com`

Mat khau chung:

```text
Cong&Vien0504
```

## Cau hinh quan trong

Cau hinh de chay local nam trong:

```text
MotorRental.Infrastructure.Presentation/appsettings.Development.json
```

Mac dinh dang dung LocalDB:

```text
Server=(localdb)\MSSQLLocalDB;Database=MotorRentalDb;Trusted_Connection=True;TrustServerCertificate=True;MultipleActiveResultSets=true
```

Neu dung SQL Server rieng, sua `ConnectionStrings:DefaultConnection`.

`SendGrid:SecretKey` va `Stripe:SecretKey` dang de trong. Cac chuc nang gui mail hoac thanh toan that se can dien key tu dich vu tuong ung.

## Lenh huu ich

Build frontend development:

```powershell
cd MotorRental.UI
npm run build:dev
```

Build frontend production:

```powershell
cd MotorRental.UI
npm run build:prod
```

Neu can dung EF CLI:

```powershell
dotnet tool restore
dotnet ef database update --project MotorRental.Infrastructure.Data --startup-project MotorRental.Infrastructure.Presentation
```
