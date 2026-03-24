import os
import shutil
import argparse

parser = argparse.ArgumentParser()
parser.add_argument("--bids_dir", required=True, help="输入BIDS数据集路径")
parser.add_argument("--sc_fc_dir", required=True, help="输出SC-FC目录路径")
args = parser.parse_args()

bids_dir = args.bids_dir
sc_fc_dir = args.sc_fc_dir

# 创建一个新的目标文件夹
for atlas in ["AAL_116", "Aicha_384", "Brainnetome_264", "Gordon_333",
              "Shaefer_100", "Shaefer_200", "Shaefer_400", "Shen_268", "Destrieux_160"]:
    os.makedirs(os.path.join(sc_fc_dir, atlas, "FC"), exist_ok=True)
    os.makedirs(os.path.join(sc_fc_dir, atlas, "BOLD"), exist_ok=True)

# 遍历所有子文件夹
for root, dirs, files in os.walk(bids_dir):
    if "func" in dirs:
        func_dir = os.path.join(root, "func")
        files = os.listdir(func_dir)
        for file in files:
            #SHEN 268
            if len(file) >= 24 and file.endswith("_shen268_connectivity_matrix.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shen_268/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("_shen268_time_series.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shen_268/BOLD"), file)
                shutil.copy(source_path, target_path)
            #Destrieux 160
            if len(file) >= 24 and file.endswith("_Destrieux160_connectivity_matrix.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Destrieux_160/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("_Destrieux160_time_series.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Destrieux_160/BOLD"), file)
                shutil.copy(source_path, target_path)
            #aal 90
            if len(file) >= 24 and file.endswith("_AAL_connectivity_matrix.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "AAL_116/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("_AAL_time_series.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "AAL_116/BOLD"), file)
                shutil.copy(source_path, target_path)

            #aicha 384
            if len(file) >= 24 and file.endswith("_aicha384_connectivity_matrix.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Aicha_384/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("_aicha384_time_series.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Aicha_384/BOLD"), file)
                shutil.copy(source_path, target_path)

            #brainnetome 246
            if len(file) >= 24 and file.endswith("_brainnetome246_connectivity_matrix.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Brainnetome_264/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("_brainnetome246_time_series.csv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Brainnetome_264/BOLD"), file)
                shutil.copy(source_path, target_path)

            # Gordon 333
            if len(file) >= 24 and file.endswith("Gordon_measure-pearsoncorrelation_conmat.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Gordon_333/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("Gordon_timeseries.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Gordon_333/BOLD"), file)
                shutil.copy(source_path, target_path)

            # Schaefer 100
            if len(file) >= 24 and file.endswith("Schaefer117_measure-pearsoncorrelation_conmat.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shaefer_100/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("Schaefer117_timeseries.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shaefer_100/BOLD"), file)
                shutil.copy(source_path, target_path)

                 # Schaefer 200
            if len(file) >= 24 and file.endswith("Schaefer217_measure-pearsoncorrelation_conmat.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shaefer_200/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("Schaefer217_timeseries.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shaefer_200/BOLD"), file)
                shutil.copy(source_path, target_path)

                # Schaefer 400
            if len(file) >= 24 and file.endswith("Schaefer417_measure-pearsoncorrelation_conmat.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shaefer_400/FC"), file)
                shutil.copy(source_path, target_path)
            if len(file) >= 24 and file.endswith("Schaefer417_timeseries.tsv"):
                print(file)
                source_path = os.path.join(func_dir, file)
                target_path = os.path.join(os.path.join(sc_fc_dir, "Shaefer_400/BOLD"), file)
                shutil.copy(source_path, target_path)
