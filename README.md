# 2048 iOS Oyunu 🎮

![Swift](https://img.shields.io/badge/Swift-5.0+-FA7343?style=for-the-badge&logo=swift&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-iOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)

Klasik **2048 bulmaca oyununun**, **Swift** ve **SpriteKit** kullanılarak iOS için yerel (native) olarak geliştirilmiş, yüksek performanslı ve estetik açıdan hoş bir uygulaması. Bu proje, modern oyun geliştirme pratiklerini, temiz mimariyi ve özenle hazırlanmış karanlık temalı (dark mode) bir kullanıcı arayüzünü sergilemektedir.

## 🌟 Özellikler

*   **Klasik Oynanış**: Akıcı ızgara (grid) tabanlı hareketlere sahip otantik 2048 mekanikleri.
*   **Yüksek Performans**: 60fps animasyonlar ve düşük pil tüketimi için `SpriteKit` ile oluşturulmuştur.
*   **Modern Karanlık Arayüz**: Canlı, neon tarzı karo renklerine sahip, dikkatlice tasarlanmış bir karanlık tema (bkz. `GameConfig.swift`).
*   **Akıcı Animasyonlar**: Karo birleştirme, oluşturma ve kaydırma işlemleri için özel `SKAction` dizileri.
*   **Durum Kaydetme**: En yüksek skorlar `UserDefaults` kullanılarak otomatik olarak kaydedilir.
*   **Jest Kontrolü**: `UISwipeGestureRecognizer` ile yönetilen sezgisel kaydırma hareketleri.

## 🏗 Teknik Mimari

Proje, SpriteKit'e uyarlanmış temiz bir **MVC (Model-View-Controller)** deseni izler:

### 1. Oyun Motoru (`GameScene.swift`)
Temel mantık, oyun döngüsünü ve durumunu yöneten `GameScene` içinde bulunur.
*   **Izgara Mantığı**: Tahta durumunu haritalamak için 2 boyutlu bir `[[Tile?]]` dizisi kullanır.
*   **Hareket Algoritması**: Kaydırma yönüne göre satırları/sütunları tarayan, birleştirme kurallarını yöneten (her hamlede karo başına yalnızca bir birleştirme) ve geçişleri animasyonla gösteren sağlam bir algoritma uygular.
*   **Olay Yönetimi**: `UIKit` jestlerini `SpriteKit` düğümleriyle (nodes) köprüler.

### 2. Varlık Bileşeni (`Tile.swift`)
Her oyun karosu, kendi içinde bağımsız bir `SKShapeNode` alt sınıfıdır.
*   **Reaktif Arayüz**: `value` (değer) özelliği üzerindeki özellik gözlemcilerini (`didSet`) kullanarak rengi, metni ve yazı tipi boyutunu otomatik olarak günceller.
*   **Görseller**: Görsel varlıklarına (image assets) ihtiyaç duymadan yuvarlatılmış dikdörtgenleri ve metinleri dinamik olarak oluşturur, böylece tüm Retina ekranlarda net görseller sağlar.

### 3. Konfigürasyon Sistemi (`GameConfig.swift`)
Tasarımı mantıktan ayıran merkezi bir yapılandırma yapısı (struct).
*   **Tasarım Sistemi**: Renk paletini, yazı tiplerini ve boyutları tek bir yerde tanımlar.
*   **Karanlık Mod Paleti**:
    ```swift
    // GameConfig.swift dosyasından örnek
    static func colorForValue(_ value: Int) -> UIColor {
        switch value {
        case 2: return UIColor(hex: "#45454A") // Grafit
        case 2048: return UIColor(hex: "#5956D6") // Canlı Mor
        // ...
        }
    }
    ```

## 🚀 Temel Algoritmalar

### Hareket ve Birleştirme
Hareket mantığı, doğruluk ve animasyon akıcılığı için optimize edilmiştir.
1.  **Tarama (Traversal)**: Izgara, kaydırma yönünün tersine taranır (örneğin, Sağa kaydırma için sağdan sola tarama).
2.  **İleriye Bakma (Look-ahead)**: Her karo için algoritma, en uzak boş hücreyi veya birleşebilecek bir komşuyu bulmak için "ileriye bakar".
3.  **Durum Kilitleme**: Birleştirilen karolar, tek bir turda çift birleştirmeyi önlemek için işaretlenir (örneğin, `2-2-4` durumu `8` değil, `4-4` olur).

## 🛠 Kurulum ve Kullanım

1.  **Depoyu (Repository) Klonlayın**:
    ```bash
    git clone https://github.com/kullaniciadiniz/Game_2048.git
    ```
2.  **Xcode'da Açın**:
    `Game_2048.xcodeproj` dosyasına çift tıklayın.
3.  **Derleyin ve Çalıştırın**:
    Bir iOS Simülatörü seçin (örneğin, iPhone 15 Pro) ve çalıştırmak için `Cmd + R` tuşlarına basın.

## 📱 Gereksinimler

*   iOS 12.0+
*   Xcode 13.0+
*   Swift 5.0+

## 👨‍💻 Yazar

**Can Sagnak** tarafından geliştirilmiştir.

---
*Sevgi ve Swift ile yapılmıştır.*
