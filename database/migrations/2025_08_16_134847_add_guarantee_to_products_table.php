<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('products', function (Blueprint $table) {
            //
            $table->string('warranty')->nullable()->after('discount');
            $table->string('qr_code')->nullable()->after('warranty');
            $table->string('warranty_type')->nullable()->after('qr_code');
            $table->string('warranty_period')->nullable()->after('warranty_type');

        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('products', function (Blueprint $table) {
            //
            $table->dropColumn(['warranty', 'qr_code', 'warranty_type', 'warranty_period']);;
        });
    }
};
