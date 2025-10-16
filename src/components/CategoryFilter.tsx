interface CategoryFilterProps {
  categories: string[];
  selectedCategory: string;
  onCategoryChange: (category: string) => void;
}

export function CategoryFilter({
  categories,
  selectedCategory,
  onCategoryChange,
}: CategoryFilterProps) {
  return (
    <div className="flex flex-wrap gap-3 mb-8">
      <button
        onClick={() => onCategoryChange('all')}
        className={`px-6 py-2 rounded-full font-medium transition-all ${
          selectedCategory === 'all'
            ? 'bg-slate-900 text-white shadow-md'
            : 'bg-white text-gray-700 hover:bg-gray-100 shadow-sm'
        }`}
      >
        All Products
      </button>
      {categories.map((category) => (
        <button
          key={category}
          onClick={() => onCategoryChange(category)}
          className={`px-6 py-2 rounded-full font-medium transition-all capitalize ${
            selectedCategory === category
              ? 'bg-slate-900 text-white shadow-md'
              : 'bg-white text-gray-700 hover:bg-gray-100 shadow-sm'
          }`}
        >
          {category}
        </button>
      ))}
    </div>
  );
}
