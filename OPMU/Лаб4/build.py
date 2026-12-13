# build.py

from itertools import chain
import numpy as np
import scripts.graph as graph
from scipy.signal import find_peaks

def build_S_graph(
    input_suffix: str,
    output_name: str,
) -> None:
    # Ввод
    signals2 = graph.load_time_and_signals_from_csv(
        f"Значения/s12_NO_{input_suffix}.csv",
        {
            'Stimulus(Гц)',
            'S11(дБ)',
            'S21(дБ)',
        }
    )

    signals3 = graph.load_time_and_signals_from_csv(
        f"Значения/s13_NO_{input_suffix}.csv",
        {
            'Stimulus(Гц)',
            'S11(дБ)',
            'S21(дБ)',
        }
    )

    signals4 = graph.load_time_and_signals_from_csv(
        f"Значения/s14_NO_{input_suffix}.csv",
        {
            'Stimulus(Гц)',
            'S11(дБ)',
            'S21(дБ)',
        }
    )

    frequency = signals2['Stimulus(Гц)']
    s11 = signals2['S11(дБ)']
    s21 = signals2['S21(дБ)']
    s31 = signals3['S21(дБ)']
    s41 = signals4['S21(дБ)']

    # Анализ

    max31_peaks, _ = find_peaks(s31, prominence=2)
    max31 = frequency[max31_peaks]
    min21, _ = find_peaks(-s21, prominence=2)
    min21 = frequency[min21]

    graph.save_json(f"Значения/built/{output_name}.json", {
        "f0": round(max31[0]/1e9, 3),
        "s11(f0)": round(s11[max31_peaks[0]], 3),
        "s21(f0)": round(s21[max31_peaks[0]], 3),
        "s31(f0)": round(s31[max31_peaks[0]], 3),
        "s41(f0)": round(s41[max31_peaks[0]], 3),
    })

    # Отрисовка

    figure, axes = graph.make_axes(4, height_per_plot=2.5, name_x="Частота f, Гц")

    graph.plot_signal(axes[0], frequency, signals2['S11(дБ)'], "Измерение 2-1")
    graph.plot_signal(axes[0], frequency, signals3['S11(дБ)'], "Измерение 3-1", line_style="--")
    graph.plot_signal(axes[0], frequency, signals4['S11(дБ)'], "Измерение 4-1", line_style="-.")
    graph.plot_signal(axes[1], frequency, s21, "S_21, дБ")
    graph.plot_signal(axes[2], frequency, s31, "S_31, дБ")
    graph.plot_signal(axes[3], frequency, s41, "S_41, дБ")

    graph.configure_axis(axes[0], "S_11, дБ", position_legend="lower right")
    graph.configure_axis(axes[1], "S_21, дБ")
    graph.configure_axis(axes[2], "S_31, дБ")
    graph.configure_axis(axes[3], "S_41, дБ")

    for switch_frequency in chain(max31): # min21
        graph.add_vertical_line(axes, switch_frequency, f"{round(switch_frequency / 1e9, 2)}")

    # Сохранение
    out_filename = f"пояснительная записка/images/built/{output_name}.svg"
    graph.adjust_figure_padding(figure)
    figure.savefig(out_filename)
    # graph.plt.show()
    graph.plt.close(figure)

    print(f"Сохранено: {out_filename}")


def main():
    build_S_graph(input_suffix="0_5GG_2pl", output_name="СПЛ")
    build_S_graph(input_suffix="2GG_vert", output_name="вертикальный")
    build_S_graph(input_suffix="1GG_krt", output_name="кристалл")


if __name__ == '__main__':
    main()