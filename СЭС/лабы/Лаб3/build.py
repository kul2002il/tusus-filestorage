# build.py

from itertools import chain
import numpy as np
import scripts.graph as graph

def build_time_flow_circuits_without_diodes(
) -> None:
    # Ввод

    input_filename_csv = "Значения/АЧХ.csv"
    out_filename = "пояснительная записка/images/built/АЧХ.svg"

    signals = graph.load_time_and_signals_from_csv(input_filename_csv, {
        'number',
        'Frequency (Hz)',
        'Amplitude (Vpp)',
        'Gain (dB)',
        'Phase',
    })

    frequency = signals['Frequency (Hz)']
    amplitude = np.exp(signals["Gain (dB)"] / 10)

    # Анализ

    top = max(amplitude)
    gain = top * 0.707
    fronts = graph.get_xs_from_y_by_trigger(frequency, amplitude, gain)
    phase_low = graph.get_xs_from_y_by_trigger(signals["Phase"], frequency, fronts[0])[0]
    phase_hight = graph.get_xs_from_y_by_trigger(signals["Phase"], frequency, fronts[1])[0]

    # Отрисовка

    figure, axes = graph.make_axes(2, height_per_plot=4, log_x_scale=True, name_x="Частота f, Гц")
    graph.plot_signal(axes[0], frequency, amplitude, "Коэффициент усиления K_u")
    graph.plot_signal(axes[1], frequency, signals["Phase"], "Фаза")

    for switch_frequency in fronts:
        graph.add_vertical_line(axes, switch_frequency, f"{round(switch_frequency, int(3-np.log10(switch_frequency)))}")

    graph.add_horizontal_line(axes[0], top, f"K_u_макс={round(top, 2)}")
    graph.add_horizontal_line(axes[0], gain, f"K_u_гр={round(gain, 2)}")
    graph.add_horizontal_line(axes[1], phase_low, f"{round(phase_low, 0)}")
    graph.add_horizontal_line(axes[1], phase_hight, f"{round(phase_hight, 0)}")

    graph.adjust_figure_padding(figure)
    figure.savefig(out_filename)
    graph.plt.close(figure)

    print(f"Сохранено: {out_filename}")

def build_time_flow_circuits_with_diodes(
) -> None:
    # Ввод

    input_filename_csv = "Значения/общий.csv"
    out_filename = "пояснительная записка/images/built/осциллограмма.svg"

    signals = graph.load_time_and_signals_from_csv(input_filename_csv, {
        'time',
        'output',
    })

    time = signals['time']
    output = signals['output']

    # Анализ

    top = max(output)
    gradient = np.gradient(output, time) / 1e5
    rising_fronts = graph.get_xs_from_y_by_trigger(time, gradient, 15, 'rising')
    falling_fronts = graph.get_xs_from_y_by_trigger(time, gradient, -15, 'rising')
    T = abs(rising_fronts[0] - falling_fronts[0])
    # T = 1e-4
    rising_fronts  += T / 100
    falling_fronts -= T / 100
    top = graph.get_xs_from_y_by_trigger(output, time, rising_fronts[0])[0]
    bottom = graph.get_xs_from_y_by_trigger(output, time, falling_fronts[0])[0]

    # Отрисовка

    # figure, axes = graph.make_axes(2)
    # graph.plot_signal(axes[1], time, gradient)
    figure, axes = graph.make_axes(1, height_per_plot=4, name_x="Время, с")
    graph.plot_signal(axes[0], time, output, "U_вых")

    graph.add_vertical_line(axes, rising_fronts[0])
    graph.add_vertical_line(axes, falling_fronts[0])

    graph.add_horizontal_line(axes[0], top, f"{round(top, 3)} В")
    graph.add_horizontal_line(axes[0], bottom, f"{round(bottom, 3)} В")
    graph.draw_dimension_line(axes[0], (rising_fronts[0], -1), (rising_fronts[0]+T, -1), f"{round(T*1e6, 3)} мкс")

    graph.adjust_figure_padding(figure)
    figure.savefig(out_filename)
    graph.plt.close(figure)

    print(f"Сохранено: {out_filename}")

    # А теперь нарастающий фронт

def build_short(
) -> None:
    # Ввод

    input_filename_csv = "Значения/Передний фронт.csv"
    out_filename = "пояснительная записка/images/built/осциллограмма нарастающего фронта.svg"

    signals = graph.load_time_and_signals_from_csv(input_filename_csv, {
        'time',
        'output',
    })

    time = signals['time']
    output = signals['output']

    # Анализ

    top = max(output)
    before_rise = min(output)
    DU = top - before_rise
    U_start_front = before_rise + DU * 0.1
    U_end_front = top - DU * 0.1
    time_rise_start = graph.get_xs_from_y_by_trigger(time, output, U_start_front, 'rising')[0]
    time_rise_end = graph.get_xs_from_y_by_trigger(time, output, U_end_front, 'rising')[0]
    time_front = time_rise_end - time_rise_start

    # Отрисовка

    figure, axes = graph.make_axes(
        1,
        height_per_plot=4,
        # x_limits=(time_rise_start - time_front/10, time_rise_end + time_front/10),
        name_x="Время, с"
    )
    graph.plot_signal(axes[0], time, output, "U_вых")

    graph.add_vertical_line(axes, time_rise_start)
    graph.add_vertical_line(axes, time_rise_end)

    graph.add_horizontal_line(axes[0], U_start_front, f"{round(U_start_front, 3)} В")
    graph.add_horizontal_line(axes[0], U_end_front, f"{round(U_end_front, 3)} В")
    graph.draw_dimension_line(axes[0], (time_rise_start, -1), (time_rise_end, -1), f"{round(time_front*1e9, 3)} нс")

    graph.adjust_figure_padding(figure)
    figure.savefig(out_filename)
    graph.plt.close(figure)

    print(f"Сохранено: {out_filename}")

def sin_with_10(
) -> None:
    # Ввод

    input_filename_csv = "Значения/осциллограмма со смещением.csv"
    out_filename = "пояснительная записка/images/built/осциллограмма со смещением.svg"

    signals = graph.load_time_and_signals_from_csv(input_filename_csv, {
        'time',
        'input',
        'output',
    })

    time = signals['time']
    output = signals['output']

    # Анализ

    top = max(output)
    bottom = min(output)
    half = (top + bottom)/2

    # Отрисовка

    figure, axes = graph.make_axes(
        1,
        height_per_plot=4,
        # x_limits=(time_rise_start - time_front/10, time_rise_end + time_front/10),
        name_x="Время, с"
    )
    graph.plot_signal(axes[0], time, output, "U_вых")

    graph.add_horizontal_line(axes[0], top, f"{round(top, 3)} В")
    graph.add_horizontal_line(axes[0], bottom, f"{round(bottom, 3)} В")
    graph.add_horizontal_line(axes[0], half, f"{round(half, 3)} В")

    graph.adjust_figure_padding(figure)
    figure.savefig(out_filename)
    graph.plt.close(figure)

    print(f"Сохранено: {out_filename}")


def main():
    build_time_flow_circuits_without_diodes()
    build_time_flow_circuits_with_diodes()
    build_short()
    sin_with_10()


if __name__ == '__main__':
    main()