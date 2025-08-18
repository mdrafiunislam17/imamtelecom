<?php


use App\Http\Controllers\Admin\AboutController;
use App\Http\Controllers\Admin\AchievementController;
// use App\Http\Controllers\Admin\AssignRoleController;
use App\Http\Controllers\Admin\ClientController;
use App\Http\Controllers\Admin\DesignationController;
use App\Http\Controllers\Admin\ManagementController;
use App\Http\Controllers\Admin\RoleController;
use App\Http\Controllers\Admin\ServiceController;
use App\Http\Controllers\Admin\SliderController;
use App\Http\Controllers\AssignRoleController;
use App\Http\Controllers\Admin\TeamMemberController;
use App\Http\Controllers\Admin\TourCategoriesController;
use App\Http\Controllers\Admin\ToursController;
use App\Http\Controllers\Admin\VisaCategoriesController;
use App\Http\Controllers\Admin\VisaController;
use App\Http\Controllers\Admin\StudyAbroadCategoriesController;
use App\Http\Controllers\Admin\StudyAbroadControlle;
use App\Http\Controllers\Admin\ConsultancyMedicineCategoriesController;
use App\Http\Controllers\Admin\ConsultancyMedicineController;
use App\Http\Controllers\UserDashboardController;

use App\Http\Controllers\HomeController;
use App\Http\Controllers\ProjectCategoryController;
use App\Http\Controllers\ProjectController;
use App\Http\Controllers\ProjectInfoController;

use App\Http\Controllers\WorkProcessController;
use App\Http\Controllers\Admin\BlogController as AdminBlogController;
use App\Http\Controllers\Admin\EventController as AdminEventController;
use App\Http\Controllers\Admin\CareerController;
use App\Http\Controllers\Admin\ProfileController;
use App\Http\Controllers\Admin\CareerApplicationController;
use App\Http\Controllers\Admin\SettingController;
use App\Http\Controllers\FrontendController;
use App\Http\Controllers\Admin\ContactController;
use App\Http\Controllers\Admin\BookingController;
use App\Http\Controllers\Admin\BrandController;
use App\Http\Controllers\Admin\CategoryController;
use App\Http\Controllers\Admin\OrderController;
use App\Http\Controllers\Admin\ProductController;
use App\Http\Controllers\Admin\ReportController;
use App\Http\Controllers\Admin\ShippingController;
use App\Http\Controllers\WarrantyRegistrationController;
use App\Models\Booking;
use App\Models\Tours;
use Illuminate\Support\Facades\Auth;





use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

// Route::get('/', function () {
//     return view('welcome');
// });

Route::get('/',[FrontendController::class,'index'])->name('frontend.index');
Route::get('/search',[FrontendController::class,'search'])->name('product.search');
// Product Detail
Route::get('/products/{slug}', [FrontendController::class, 'productDetail'])->name('product-detail');

// Wishlist Routes
Route::get('/wishlist', [FrontendController::class, 'wishlist'])->name('wishlist');
Route::get('/wishlist/delete/{id}', [FrontendController::class, 'wishlistDelete'])->name('wishlist-delete');

// Cart Routes
Route::get('/cart', [FrontendController::class, 'cart'])->name('cart');
Route::get('/cart/delete/{id}', [FrontendController::class, 'cartDelete'])->name('cart-delete');
Route::get('/checkout', [FrontendController::class, 'checkout'])->name('checkout');
Route::get('/categorys/{slug}', [FrontendController::class, 'categoryProducts'])->name('category.products');
Route::post('/cart/remove', [FrontendController::class, 'remove'])->name('cart.remove');


Route::post('/cart', [FrontendController::class, 'cartStore'])->name('cart.store');
Route::post('/wishlist', [FrontendController::class, 'wishlistStore'])->name('wishlist.store');


Route::get('/aboutUs', [FrontendController::class, 'aboutUs'])->name('frontendAbout');
Route::get('/blog', [FrontendController::class, 'blog'])->name('frontendBlog');
Route::get('/blog/Details/{title}', [FrontendController::class, 'blogDetails'])->name('blogDetails');
Route::get('contacts',[FrontendController::class, 'contact'])->name('frontendContact');
Route::post('contacts', [FrontendController::class, 'store'])->name('frontend.contactstore');

Route::get('/search/{name}', [FrontendController::class, 'search'])->name('tour.search');

Route::get('/warranty/register', [WarrantyRegistrationController::class, 'create'])->name('warranty.register');
Route::post('/warranty/register', [WarrantyRegistrationController::class, 'store'])->name('warranty.store');

Auth::routes();

// Route::middleware(['role:user'])->group(function () {

// });

// Protected routes (requires authentication)
Route::middleware('auth')->group(function () {

    // Home Dashboard
    Route::get('/home', [HomeController::class, 'index'])->name('home');
    Route::get('/user', [UserDashboardController::class, 'index'])->name('user');
    Route::get('/user Edit',[UserDashboardController::class,'editUser'])->name('editUser');
    Route::post('user/profile/update', [UserDashboardController::class, 'userProfileUpdate'])->name('userProfile.update');
    Route::get('user/Order/index', [UserDashboardController::class, 'userOrderIndex'])->name('user.order.index');



    Route::resource('brand',BrandController::class);

    Route::resource('category',CategoryController::class);
    Route::resource('product',ProductController::class);
    Route::post('/product/{product}/regenerate-qr', [ProductController::class, 'regenerateQr'])->name('product.regenerate.qr');

    Route::get('/warranties', [WarrantyRegistrationController::class, 'index'])
    ->name('warranty.index');

// Show a single warranty registration
Route::get('/warranties/{id}', [WarrantyRegistrationController::class, 'show'])
    ->name('warranty.show');

    Route::resource('shipping',ShippingController::class);
    Route::resource('order',OrderController::class);


    // SliderController
    Route::resource("sliders", SliderController::class);



    Route::get('/profile', [ProfileController::class, 'index'])->name('profile');
    Route::post('/profile/update', [ProfileController::class, 'profileUpdate'])->name('profile.update');


    //AboutController
    Route::resource('abouts',AboutController::class);

    //ClientController

    Route::resource('clients',ClientController::class);


    //ServiceController

    Route::resource('services', ServiceController::class);
//WorkProcessController
    Route::resource('works',WorkProcessController::class);



       // AdminBlogController
    Route::resource("blogs", AdminBlogController::class);


    // AdminEventController
    Route::resource("events", AdminEventController::class);

    Route::resource('career', CareerController::class);

    Route::resource('career-apply', CareerApplicationController::class);

    Route ::resource('contact', ContactController::class);


    // Role Route
    Route::get('/dashboard/role', [RoleController::class,'index'])->name('role.index');
    Route::get('/dashboard/role/create', [RoleController::class,'create'])->name('role.create');
    Route::post('/dashboard/role/store', [RoleController::class,'store'])->name('role.store');
    Route::get('/dashboard/role/edit/{id}', [RoleController::class,'edit'])->name('role.edit');
    Route::put('/dashboard/role/update/{id}', [RoleController::class,'update'])->name('role.update');
    // Route::get('/dashboard/role/delete/{id}', [RoleController::class,'delete'])->name('role.delete');
    Route::delete('/dashboard/role/delete/{id}', [RoleController::class,'destroy'])->name('role.delete');


    // ==============================
    // Assign Role Management Routes
    // ==============================
    Route::get('/dashboard/assign-role', [AssignRoleController::class, 'index'])->name('assignrole.index');
    Route::post('/dashboard/assign-role/store', [AssignRoleController::class, 'assignRole'])->name('assignrole.store');

    Route::get("settings", [SettingController::class, "index"])->name("setting.index");
    Route::put("settings", [SettingController::class, "update"])->name("setting.update");


    Route::get('/chatbot', function () {
    return view('chatbot');
});


});
