<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Category;
use Illuminate\Http\Request;
use App\Models\Setting;
use Illuminate\Database\QueryException;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\File;

class CategoryController extends Controller
{
    public function __construct()
    {
        $this->middleware('permission:category-list|category-create|category-edit|category-delete')->only('index');
        $this->middleware('permission:category-create')->only(['create', 'store']);
        $this->middleware('permission:category-edit')->only(['edit', 'update']);
        $this->middleware('permission:category-delete')->only('destroy');
    }

    /**
     * Upload image to uploads/category folder
     */
    private function uploadImage($photo): string
    {
        $imageName = time() . '.' . $photo->getClientOriginalExtension();
        $photo->move(public_path('uploads/category'), $imageName);
        return $imageName;
    }

    public function index()
    {
        $categories = Category::orderBy('id', 'DESC')->paginate();
        $settings = Setting::pluck("value", "setting_name")->toArray();

        return view('admin.category.index', compact('categories', 'settings'));
    }

    public function create()
    {
        $parent_cats = Category::where('is_parent', 1)->orderBy('title', 'ASC')->get();
        $settings = Setting::pluck("value", "setting_name")->toArray();
        return view('admin.category.create', compact('settings', 'parent_cats'));
    }

    public function store(Request $request)
    {
        $request->validate([
            "title" => "required|string|max:255",
            "status" => "nullable|in:active,inactive",
            'is_parent' => 'sometimes|in:1',
            'parent_id' => 'nullable|exists:categories,id',
        ]);

        try {
            $slug = Str::slug($request->input("title"));
            $count = Category::where('slug', $slug)->count();
            if ($count > 0) {
                $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
            }

            $category = new Category();
            $category->fill([
                "title" => $request->input("title"),
                "slug" => $slug,
                "summary" => $request->input("summary"),
                "is_parent" => $request->input("is_parent"),
                "parent_id" => $request->input("parent_id"),
                "added_by" => $request->input("added_by"),
                "status" => $request->input("status", 'inactive'),
            ]);

            if ($request->hasFile('photo')) {
                $category->photo = $this->uploadImage($request->file('photo'));
            }

            $category->save();
        } catch (QueryException $exception) {
            return redirect()->back()->withInput()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('category.index')->with("success", "Category has been inserted successfully.");
    }

    public function edit(Category $category)
    {
        $parent_cats=Category::where('is_parent',1)->get();
        $settings = Setting::pluck("value", "setting_name")->toArray();
        return view("admin.category.edit", compact("category", "settings","parent_cats"));
    }

    public function update(Request $request, Category $category)
    {
        $request->validate([
            "title" => "required|string|max:255",
            "status" => "nullable|in:active,inactive",
            "is_parent" => "sometimes|in:1",
            "parent_id" => "nullable|exists:categories,id",
        ]);

        try {
            $slug = Str::slug($request->input("title"));
            $count = Category::where('slug', $slug)->where('id', '!=', $category->id)->count();
            if ($count > 0) {
                $slug .= '-' . date('ymdis') . '-' . rand(0, 999);
            }

            $parentId = $request->input('is_parent') == 1 ? null : $request->input('parent_id');

            $category->fill([
                "title" => $request->input("title"),
                "slug" => $slug,
                "summary" => $request->input("summary"),
                "is_parent" => $request->input("is_parent"),
                "parent_id" => $parentId,
                "added_by" => $request->input("added_by"),
                "status" => $request->input("status", 'inactive'),
            ]);

            if ($request->hasFile('photo')) {
                // Delete old photo
                if ($category->photo && File::exists(public_path('uploads/category/' . $category->photo))) {
                    File::delete(public_path('uploads/category/' . $category->photo));
                }
                $category->photo = $this->uploadImage($request->file('photo'));
            }

            $category->save();
        } catch (QueryException $exception) {
            return redirect()->back()->withInput()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('category.index')->with("success", "Category has been updated successfully.");
    }

    public function destroy(Category $category)
    {
        try {
            if ($category->photo && File::exists(public_path('uploads/category/' . $category->photo))) {
                File::delete(public_path('uploads/category/' . $category->photo));
            }

            $category->delete();
        } catch (QueryException $exception) {
            return redirect()->back()->with("error", "Database error: " . $exception->getMessage());
        }

        return redirect()->route('category.index')->with("success", "Category has been deleted successfully.");
    }
}
