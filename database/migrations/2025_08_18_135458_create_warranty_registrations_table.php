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
        Schema::create('warranty_registrations', function (Blueprint $table) {
            $table->id();
             $table->string('name');
            $table->string('phone');
            $table->string('email')->nullable();
            $table->string('product_name');
            $table->string('serial_number');
            $table->string('shop_name')->nullable();
            $table->string('district');
            $table->string('thana')->nullable();
            $table->string('postcode')->nullable();
            $table->string('street_address')->nullable();
            $table->string('invoice')->nullable(); // file upload
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('warranty_registrations');
    }
};
