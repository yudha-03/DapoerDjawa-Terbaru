export default function HomeLoading() {
  return (
    <div className="min-h-screen pt-24 bg-gray-50 animate-shimmer flex flex-col items-center px-4 md:px-6 lg:px-8">
      <div className="w-full max-w-[1600px] aspect-[3/1] md:aspect-[10/3] lg:aspect-[7/2] bg-gray-200 rounded-2xl mb-10" />
      <div className="w-1/2 h-8 bg-gray-200 rounded" />
    </div>
  );
}
