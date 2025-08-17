<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Permission;

class PermissionSeeder extends Seeder
{
    public function run()
    {
        $permissions = [
            'slider-list',
            'slider-create',
            'slider-edit',
            'slider-delete',
            'role-list',
            'role-create',
            'role-edit',
            'role-delete',
            'assign-role-list',
            'assign-role-create',
            'assign-role-edit',
            'assign-role-delete',

            'category-list',
            'category-create',
            'category-edit',
            'category-delete',


            'brand-list',
            'brand-create',
            'brand-edit',
            'brand-delete',


            'product-list',
            'product-create',
            'product-edit',
            'product-delete',


            'shipping-list',
            'shipping-create',
            'shipping-edit',
            'shipping-delete',


            'about-list',
            'about-create',
            'about-edit',
            'about-delete',




            'blog-list',
            'blog-create',
            'blog-edit',
            'blog-delete',

            'contact-list',
            'contact-create',
            'contact-edit',
            'contact-delete',


        ];

        foreach ($permissions as $permission) {
            Permission::firstOrCreate(
                ['name' => $permission],
                ['guard_name' => 'web']
            );
        }
    }
}
