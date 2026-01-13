#ifndef CAST_HPP
#define CAST_HPP

#include <type_traits>

namespace cast
{

template <typename T, typename F>
T universal_cast(const F& from)
{
    static_assert(std::is_constructible<T, const F&>::value, "No conversion available");
    return T(from);
}

} // namespace cast

#endif // CAST_HPP
