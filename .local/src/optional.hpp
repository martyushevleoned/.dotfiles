#pragma once

#include <cassert>

template <typename T>
class Optional
{
public:
    Optional() : m_value(), m_has_value(false)
    {
    }
    Optional(const T& value) : m_value(value), m_has_value(true)
    {
    }
    Optional(const T& value, bool has_value) : m_value(value), m_has_value(has_value)
    {
    }
    explicit operator bool() const
    {
        return m_has_value;
    }
    const T& get() const
    {
        assert(m_has_value);
        return m_value;
    }
private:
    const T m_value;
    const bool m_has_value;
};
