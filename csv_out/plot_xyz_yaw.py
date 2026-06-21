import argparse
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--root",
        type=Path,
        default=Path("csv_out"),
        help="Directory containing plan_xyz_yaw.csv / controller_refpose_xyz_yaw.csv / px4_fdb_pose_xyz_yaw.csv",
    )
    parser.add_argument("--show", action="store_true", help="Show plot window")
    args = parser.parse_args()

    root = args.root
    plan = pd.read_csv(root / "plan_xyz_yaw.csv").sort_values("t_sec").reset_index(drop=True)
    ctrl = pd.read_csv(root / "controller_refpose_xyz_yaw.csv").sort_values("t_sec").reset_index(drop=True)
    fdb = pd.read_csv(root / "px4_fdb_pose_xyz_yaw.csv").sort_values("t_sec").reset_index(drop=True)

    t_plan = plan["t_sec"].to_numpy()
    t_ctrl = ctrl["t_sec"].to_numpy()
    t_fdb = fdb["t_sec"].to_numpy()

    t0 = max(t_plan.min(), t_ctrl.min(), t_fdb.min())
    t1 = min(t_plan.max(), t_ctrl.max(), t_fdb.max())
    mask = (t_ctrl >= t0) & (t_ctrl <= t1)
    ctrl2 = ctrl.loc[mask].reset_index(drop=True)
    t = ctrl2["t_sec"].to_numpy()
    t_rel = t - t0

    plan_interp = {}
    fdb_interp = {}
    for c in ["x", "y", "z", "yaw_rad"]:
        plan_interp[c] = np.interp(t, t_plan, plan[c].to_numpy())
        fdb_interp[c] = np.interp(t, t_fdb, fdb[c].to_numpy())

    yaw_ctrl = np.unwrap(ctrl2["yaw_rad"].to_numpy())
    yaw_plan = np.unwrap(plan_interp["yaw_rad"])
    yaw_fdb = np.unwrap(fdb_interp["yaw_rad"])

    fig, axes = plt.subplots(4, 1, sharex=True, figsize=(12, 10))

    for ax, c, ylabel in zip(axes[:3], ["x", "y", "z"], ["X (m)", "Y (m)", "Z (m)"]):
        ax.plot(t_rel, ctrl2[c].to_numpy(), label="Controller target (/reference/pose)", alpha=0.85, zorder=2)
        ax.plot(t_rel, fdb_interp[c], label="PX4 feedback (/mavros/local_position/pose)", alpha=0.85, zorder=1)
        ax.plot(
            t_rel,
            plan_interp[c],
            label="Planner (/reference/flatsetpoint + /reference/yaw)",
            linestyle="--",
            linewidth=2.0,
            zorder=3,
        )
        ax.set_ylabel(ylabel)
        ax.grid(True, linestyle="--", alpha=0.3)
        ax.legend(loc="best")

    axes[3].plot(t_rel, yaw_ctrl, label="Controller target yaw", color="C0", alpha=0.85, zorder=2)
    axes[3].plot(t_rel, yaw_fdb, label="PX4 feedback yaw", color="C1", alpha=0.85, zorder=1)
    axes[3].plot(
        t_rel,
        yaw_plan,
        label="Planner yaw",
        color="C2",
        linestyle="--",
        linewidth=2.0,
        zorder=3,
    )
    axes[3].set_ylabel("Yaw (rad)")
    axes[3].set_xlabel("t (s, aligned)")
    axes[3].grid(True, linestyle="--", alpha=0.3)
    axes[3].legend(loc="best")

    out = root / "compare_xyz_yaw_3curves.png"
    fig.tight_layout()
    fig.savefig(out, dpi=160)
    if args.show:
        plt.show()
    else:
        plt.close(fig)

    print("saved:", out.resolve())


if __name__ == "__main__":
    main()
