#ifndef FOURIER_HPP
#define FOURIER_HPP

#include <algorithm>
#include <cmath>
#include <complex>
#include <cstddef>
#include <stdexcept>
#include <vector>

namespace fourier
{

namespace detail
{

inline std::size_t nextPow2(std::size_t n)
{
    std::size_t pow2 = 1;
    while (pow2 < n)
    {
        if (pow2 > static_cast<std::size_t>(-1) / 2)
            throw std::length_error("Fourier input is too large");
        pow2 *= 2;
    }
    return pow2;
}

} // namespace detail

template <typename T>
std::vector<std::complex<T>> toComplex(const std::vector<T>& samples)
{
    std::vector<std::complex<T>> complexSamples(samples.size());
    std::transform(samples.begin(), samples.end(), complexSamples.begin(),
                   [](T sample) { return std::complex<T>(sample, 0); });
    return complexSamples;
}

template <typename T>
std::vector<T> toAmplSpectrum(const std::vector<std::complex<T>>& complexSamples)
{
    std::vector<T> samples(complexSamples.size());
    std::transform(complexSamples.begin(), complexSamples.end(), samples.begin(),
                   [](const std::complex<T>& sample) { return std::abs(sample); });
    return samples;
}

template <typename T>
std::vector<T> toPhaseSpectrum(const std::vector<std::complex<T>>& complexSamples)
{
    std::vector<T> samples(complexSamples.size());
    std::transform(complexSamples.begin(), complexSamples.end(), samples.begin(),
                   [](const std::complex<T>& sample) { return std::arg(sample); });
    return samples;
}

template <typename T>
std::vector<std::complex<T>> dft(const std::vector<std::complex<T>>& complexSamples)
{
    const std::size_t N = complexSamples.size();
    std::vector<std::complex<T>> spectrum(N);
    const T pi = std::acos(T(-1));
    for (std::size_t k = 0; k < N; ++k)
        for (std::size_t n = 0; n < N; ++n)
            spectrum[k] += complexSamples[n]
                           * std::polar(T(1), -T(2) * pi * T(k) * T(n) / T(N));
    return spectrum;
}

/* Дополняет вход нулями до степени двойки, как и исходная реализация. */
template <typename T>
std::vector<std::complex<T>> fftN2(std::vector<std::complex<T>>& complexSamples)
{
    if (complexSamples.empty())
        return {};
    const std::size_t N = detail::nextPow2(complexSamples.size());
    complexSamples.resize(N);
    if (N == 1)
        return complexSamples;

    const std::size_t M = N / 2;
    std::vector<std::complex<T>> evenComplexSamples(M);
    std::vector<std::complex<T>> oddComplexSamples(M);
    for (std::size_t k = 0; k < M; ++k)
    {
        evenComplexSamples[k] = complexSamples[2 * k];
        oddComplexSamples[k] = complexSamples[2 * k + 1];
    }
    evenComplexSamples = fftN2(evenComplexSamples);
    oddComplexSamples = fftN2(oddComplexSamples);

    std::vector<std::complex<T>> spectrum(N);
    const T pi = std::acos(T(-1));
    for (std::size_t k = 0; k < M; ++k)
    {
        const std::complex<T> odd =
            std::polar(T(1), -T(2) * pi * T(k) / T(N)) * oddComplexSamples[k];
        spectrum[k] = evenComplexSamples[k] + odd;
        spectrum[k + M] = evenComplexSamples[k] - odd;
    }
    return spectrum;
}

} // namespace fourier

#endif // FOURIER_HPP
