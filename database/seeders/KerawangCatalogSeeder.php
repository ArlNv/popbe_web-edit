<?php

namespace Database\Seeders;

use App\Models\KerawangProduct;
use Illuminate\Database\Seeder;

class KerawangCatalogSeeder extends Seeder
{
    public function run(): void
    {
        $products = [
            [
                'name' => 'Gelang Motif Kerawang',
                'category' => 'Aksesori',
                'description' => 'Gelang kain berhias motif Kerawang Gayo dengan sulaman warna cerah. Aksesori kecil yang membawa corak tradisi ke dalam gaya sehari-hari.',
                'image_url' => 'https://lintasgayo.co/wp-content/uploads/2015/07/galus_gelang2.jpg',
                'image_credit' => 'Lintas Gayo',
                'image_credit_url' => 'https://lintasgayo.co/2015/07/18/gelang-motif-khas-oleh-oleh-baru-dari-gayo-lues/',
            ],
            [
                'name' => 'Kain Kerawang Gayo',
                'category' => 'Kain dan busana adat',
                'description' => 'Kain berhias pola Kerawang yang dapat dikenakan sebagai bagian busana adat maupun dipakai dalam acara budaya. Detail sulaman dan perpaduan warnanya menonjolkan keterampilan pengrajin.',
                'image_url' => 'https://cdn.antaranews.com/cache/730x487/2019/03/01/Kain-Motif-Kerawang-Gayo-010319-Irp-1.jpg',
                'image_credit' => 'ANTARA Foto',
                'image_credit_url' => 'https://aceh.antaranews.com/foto/61362/kain-motif-kerawang-gayo',
            ],
            [
                'name' => 'Tas Kerawang Gayo',
                'category' => 'Tas dan suvenir',
                'description' => 'Tas dengan hiasan motif Kerawang Gayo yang memadukan fungsi sehari-hari dengan ragam hias khas Gayo. Bentuk dan warna dapat berbeda sesuai karya tiap pengrajin.',
                'image_url' => 'https://vcdn.antaranews.com/preview/2023/08/ori/MENILIK-KERAJINAN-KERAWANG-GAYO-KHAS-TANAH-RENCONG.jpg',
                'image_credit' => 'ANTARA News',
                'image_credit_url' => 'https://ramadhan.antaranews.com/video/3700698/menilik-kerajinan-kerawang-gayo-khas-tanah-rencong',
            ],
        ];

        foreach ($products as $product) {
            KerawangProduct::updateOrCreate(
                ['name' => $product['name']],
                [...$product, 'is_active' => true],
            );
        }
    }
}
