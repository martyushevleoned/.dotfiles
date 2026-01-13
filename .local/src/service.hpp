#ifndef SERVICE_HPP
#define SERVICE_HPP

#include <cstddef>
#include <memory>
#include <stdexcept>
#include <utility>

namespace singleton
{

template <typename T, std::size_t ID = 0>
class ServiceLocator
{
    ServiceLocator() = delete;
    ~ServiceLocator() = delete;
    ServiceLocator(const ServiceLocator&) = delete;
    ServiceLocator& operator=(const ServiceLocator&) = delete;
public:
    template <typename... Args>
    static void set(Args&&... args)
    {
        instance.reset(new T(std::forward<Args>(args)...));
    }
    static T& get()
    {
        return instance ? *instance : throw std::runtime_error("service is not instanced");
    }
    static void reset()
    {
        instance.reset();
    }
private:
    static std::unique_ptr<T> instance;
};

template <typename T, std::size_t ID>
std::unique_ptr<T> ServiceLocator<T, ID>::instance{};

} // namespace singleton

#endif // SERVICE_HPP
