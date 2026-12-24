#pragma once

#include <string>

enum class SweepDirectionType
{
    Down,
    Up
};

enum class SweepIntervalType
{
    Positive,
    Symmetric
};

enum class EvelopeType
{
    Rectangular,
    Gaussian
};

enum class CodeType
{
    Frank,
    P4,
    Barker
};

/*
  Pulse Waveform
*/
struct PulseWaveform
{
    double sample_rate{1e6};                 // Hz
    double pulse_repitition_interval{10e-5}; // s
    double pulse_repitition_frequency{10e3}; // Hz
    double duty_cycle{0.5};                  // N/A
    double number_of_pulses{1};              // N/A
    double pulse_width{50e-6};               // Hz
    double propagtion_speed{3e8};            // m/s
    double frequency_offset{0};              // m/s
};

struct Rectangular : public PulseWaveform
{
};

struct LFM : public PulseWaveform
{
    double sweep_bandwidth{100e3};                                 // Hz
    SweepDirectionType sweep_direction{SweepDirectionType::Up};    // N/A
    SweepIntervalType sweep_interval{SweepIntervalType::Positive}; // N/A
    EvelopeType evelope{EvelopeType::Rectangular};                 // N/A
};

struct SteppedFM : public PulseWaveform
{
    int number_of_steps{}; // N/A
};

struct PhasedCode : public PulseWaveform
{
    CodeType code{CodeType::Frank}; // N/A
    double chip_width{1e-5};        // s
    int number_of_chips{4};         // N/A
};

/*
  Continuous Waveform
*/
struct FMCW
{
    double sweep_time{10e-4};                                      // s
    double sweep_bandwidth{1e5};                                   // Hz
    SweepDirectionType sweep_direction{SweepDirectionType::Up};    // N/A
    SweepIntervalType sweep_interval{SweepIntervalType::Positive}; // N/A
    int num_sweeps{};                                              // N/A
};
