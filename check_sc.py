#check no fMRIPrep finished successfully
# import os
# import csv

# # 设置文件夹路径
# folder_path = "/work/users/t/d/tdan/HCPA-FC-OUT"

# # 初始化一个列表来保存没有 "fMRIPrep finished successfully!" 的文件名
# failed_files = []

# # 遍历文件夹中所有的.out文件
# for root, dirs, files in os.walk(folder_path):
#     for file in files:
#         if file.endswith(".out"):
#             out_file_path = os.path.join(root, file)
#             with open(out_file_path, 'r') as f:
#                 lines = f.readlines()
#                 # if len(lines) >= 3 and "fMRIPrep finished successfully!" not in lines[-3]:
#                 if len(lines) >= 3 and "Reports generated successfully" not in lines[-1]:
#                 # if len(lines) >= 2 and lines[-2].startswith("FileNotFoundError"):
#                 # if len(lines) >= 11 and "Finished \"ds_report_connectivity\"" not in lines[-11]:
#                     failed_files.append(os.path.splitext(file)[0])

# # 打印并保存到csv文件中
# print("Failed files:")
# for file in failed_files:
#     print(file)

# csv_file_path = "/work/users/t/d/tdan/hcpa_fc_check.csv"
# with open(csv_file_path, 'w', newline='') as csvfile:
#     fieldnames = ['Failed Files']
#     writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
#     writer.writeheader()
#     for file in failed_files:
#         writer.writerow({'Failed Files': file})

# print(f"Failed files saved to {csv_file_path}")


#check <2 lines

# import os
# import csv

# # 设置文件夹路径
# folder_path = "/work/users/t/d/tdan/HCPA-OUT"

# # 初始化一个列表来保存没有 "fMRIPrep finished successfully!" 的文件名
# failed_files = []

# # 遍历文件夹中所有的.out文件
# for root, dirs, files in os.walk(folder_path):
#     for file in files:
#         if file.endswith(".out"):
#             out_file_path = os.path.join(root, file)
#             with open(out_file_path, 'r') as f:
#                 lines = f.readlines()
#                 if len(lines) < 3 or "fMRIPrep finished successfully!" not in lines[-3]:
#                     failed_files.append(os.path.splitext(file)[0])

# # 打印并保存到csv文件中
# print("Failed files:")
# for file in failed_files:
#     print(file)

# csv_file_path = "/work/users/t/d/tdan/hcpa_recheck2.csv"
# with open(csv_file_path, 'w', newline='') as csvfile:
#     fieldnames = ['Failed Files']
#     writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
#     writer.writeheader()
#     for file in failed_files:
#         writer.writerow({'Failed Files': file})

# print(f"Failed files saved to {csv_file_path}")



# import os
# import csv

# # 文件夹路径
# folder_path = "/proj/grwulab/projects/HCP_A/raw_data/imagingcollection01/"

# # 获取所有子文件夹名
# subfolders = sorted([f.name for f in os.scandir(folder_path) if f.is_dir()])

# # 将子文件夹名保存到CSV文件
# csv_file_path = "/work/users/t/d/tdan/hcpa_all_subjects.csv"
# with open(csv_file_path, mode='w', newline='') as file:
#     writer = csv.writer(file)
#     writer.writerow(['Subfolder Name'])  # 写入CSV文件的表头
#     for subfolder in subfolders:
#         writer.writerow([subfolder])

# print(f"Subfolder names saved to {csv_file_path}")


#replace folder (freesurfer)
# import shutil
# import os

# 定义文件夹路径
# folder1_path = "/proj/grwulab/projects/HCPA_bids_derivatives/fmriprep2/sourcedata/freesurfer/"
# folder2_path = "/proj/grwulab/projects/HCPA_bids_derivatives/fmriprep/sourcedata/freesurfer/"

# # 获取文件夹1中的所有子文件夹
# subfolders = [f for f in os.listdir(folder1_path) if os.path.isdir(os.path.join(folder1_path, f))]
# copied_folders_count = 0

# # 遍历子文件夹并复制到文件夹2
# for subfolder in subfolders:
#     source_subfolder = os.path.join(folder1_path, subfolder)
#     target_subfolder = os.path.join(folder2_path, subfolder)

#     # 如果目标文件夹已存在，先删除再复制
#     if os.path.exists(target_subfolder):
#         shutil.rmtree(target_subfolder)
#     shutil.copytree(source_subfolder, target_subfolder)
#     print(f"复制了 {subfolder} 从 {source_subfolder} 到 {target_subfolder}")
#     copied_folders_count += 1
# print("所有子文件夹复制完成。")


# copy output file
# import shutil
# import os

# # # 定义文件夹路径
# folder1_path = "/proj/grwulab/projects/HCPA_bids_derivatives/fmriprep/sourcedata/freesurfer/"
# folder2_path = "/proj/grwulab/projects/HCPA_bids_out/sourcedata/freesurfer/"

# # 获取文件夹1中以 "sub" 开头的所有子文件夹
# subfolders = [f for f in os.listdir(folder1_path) if os.path.isdir(os.path.join(folder1_path, f)) and f.startswith("sub")]
# copied_folders_count = 0

# # 遍历子文件夹并复制到文件夹2
# for subfolder in subfolders:
#     source_subfolder = os.path.join(folder1_path, subfolder)
#     target_subfolder = os.path.join(folder2_path, subfolder)

#     # 如果目标文件夹已存在，先删除再复制
#     if os.path.exists(target_subfolder):
#         shutil.rmtree(target_subfolder)
#     shutil.copytree(source_subfolder, target_subfolder)
#     print(f"复制了 {subfolder} 从 {source_subfolder} 到 {target_subfolder}")
#     copied_folders_count += 1

# print(f"共复制了 {copied_folders_count} 个子文件夹。")


# check是否有.mat文件并复制
import os
import csv
import argparse

parser = argparse.ArgumentParser()
parser.add_argument("--process_dir", required=True, help="处理目录名，如 ADNI_process")
parser.add_argument("--user", required=True, help="用户标签，如 taowen")
parser.add_argument("--sc_fc_dir", required=True, help="输出SC-FC目录路径")
parser.add_argument("--data", required=True, help="Pipeline根目录路径")
args = parser.parse_args()

# 定义要检查的文件夹路径
folder_path = f"{args.data}/{args.process_dir}/dwi_bid_out_{args.user}/qsirecon"
destination_folder = args.sc_fc_dir

# 初始化一个空列表来存储包含.mat文件的文件夹名称
folders_with_mat = []

# 遍历文件夹
for root, dirs, files in os.walk(folder_path):
    if 'dwi' in root:
        if any(file.endswith(".mat") for file in files):
            parent_folder = os.path.basename(os.path.dirname(root))
            folders_with_mat.append(parent_folder)

# # 将结果保存到CSV文件中
# csv_file = "/work/users/t/d/tdan/hcpa_dwi2_subjects.csv"

# with open(csv_file, mode='w', newline='') as file:
#     writer = csv.writer(file)
#     writer.writerow(["Parent Folder Name"])
#     for folder in folders_with_mat:
#         writer.writerow([folder])


#check fmri 文件的完整性
# import os
# import csv

# def get_subdirectories(path):
#     subdirectories = [f[4:14] for f in os.listdir(path) if os.path.isdir(os.path.join(path, f))]
#     return subdirectories

# # 替换为你要提取子文件夹的目标文件夹路径
# target_folder_path = '/proj/grwulab/projects/HCPA_bids_out'

# subdirectories_list = get_subdirectories(target_folder_path)

# csv_file = 'fmri_file_name.csv'

# # 将子文件夹名写入CSV文件
# with open(csv_file, mode='w', newline='') as file:
#     writer = csv.writer(file)
#     writer.writerow(['Subdirectory Name'])  # 写入表头
#     for subdirectory in subdirectories_list:
#         writer.writerow([subdirectory])


# #check 失败的fmri文件名
# import csv

# def read_csv(file_path):
#     data = []
#     with open(file_path, 'r') as file:
#         reader = csv.reader(file)
#         for row in reader:
#             data.append(row)
#     return data

# # 替换为你的两个CSV文件路径
# # file1_path = '/work/users/t/d/tdan/hcpa-fmri_file_name.csv'
# # file2_path = '/work/users/t/d/tdan/hcpa_all_subjects.csv'
# file1_path = '/work/users/t/d/tdan/hcpa_all_subjects.csv'
# file2_path = '/work/users/t/d/tdan/hcpa_dwi_subjects.csv'

# # 读取两个CSV文件的数据
# file1_data = read_csv(file1_path)
# file2_data = read_csv(file2_path)

# # 提取表一每一行的前10位名称
# names_file1 = [row[0][:10] for row in file1_data]

# # 提取表二中没有出现在表一中的名称
# names_not_in_file1 = [row[0][4:14] for row in file2_data if row[0][:10] not in names_file1]

# # 输出结果
# print("Names in Table 1:")
# print(names_file1)
# print("\nNames not in Table 1:")
# print(names_not_in_file1)

# ['Subfolder ', 'HCA6002236',  'HCA7181873', 'HCA7182067', 'HCA7667899',  'HCA7919698'] ('HCA6326767''HCA7698204' no T1w )


#check dwi
# import pandas as pd

# # 读取两个表格
# df2 = pd.read_csv('/work/users/t/d/tdan/hcpa_all_subjects.csv', usecols=[0])  # 假设第一张表格只有第一列是文件名
# df1 = pd.read_csv('/work/users/t/d/tdan/hcpa_dwi_subjects.csv', usecols=[0])  # 假设第二张表格只有第一列是文件名

# # 提取文件名的子字符串
# df1['Parent Folder Name'] = df1['Parent Folder Name'].str[4:14]
# df2['Subfolder Name'] = df2['Subfolder Name'].str[:10]

# # 将文件名转换为集合，以便进行快速查找
# set1 = set(df1['Parent Folder Name'])
# set2 = set(df2['Subfolder Name'])

# # 找到在表2中但不在表1中的文件名
# unique_file_names = set2 - set1

# # 打印这些文件名
# for file_name in unique_file_names:
#     print(file_name)

# HCA7000843 (no free)
# HCA7698204(no t1)
# HCA9760091 (no free)
# HCA9067178 (no dwi)
# HCA8435277 (no free)
# HCA8580387 (no free)
# HCA7182067 (no free)
# HCA8361577 (no free)
# HCA6086975 (no free)
# HCA8959211 (no dwi)
# HCA7667899 (no free)
# HCA7164267 (no free)
# HCA8826090 (no free)
# HCA7438480 (no dwi)
# HCA6429272 (err)
# HCA6010538
# HCA9743900 (no free)
# HCA6627377 (no dwi)
# HCA8705381 (no free)
# HCA6002236 (no free)
# HCA9260071 (no free)
# HCA6792190 (no dwi)
# HCA9546089 (no free)
# HCA7492688 (no free)
# HCA6312352
# HCA6576689 (no free)
# HCA7181873 (no free)
# HCA7919698
# HCA6326767(no t1)
# HCA9461182


# import os
# import csv
# from collections import Counter

# # 定义两个文件夹的路径
# folder1 = "/proj/grwulab/projects/HCP-A-SC_FC/Shaefer_400/FC/"
# folder2 = "/proj/grwulab/projects/HCP-A-SC_FC/Shen_268/FC/"

# # 获取文件名列表
# files1 = os.listdir(folder1)
# files2 = os.listdir(folder2)

# # 提取前14位作为文件名前缀
# prefixes1 = [file[:14] for file in files1]
# prefixes2 = [file[:14] for file in files2]

# # 使用 Counter 统计文件名出现的次数
# counter1 = Counter(prefixes1)
# counter2 = Counter(prefixes2)

# # 找出相同文件名和不同文件名
# common_files = [file for file in files1 if file[:14] in prefixes2]
# mismatched_files = [file for file in files1 if file[:14] not in prefixes2]
# mismatched_names = set(counter1.keys()) ^ set(counter2.keys())

# # 打印相同文件名和不同文件名的个数
# print(f"相同文件名的个数：{len(common_files)}")
# print(f"不同文件名的个数：{len(mismatched_files)}")

# # 打印每个文件名的重复次数
# for name, count in counter1.items():
#     print(f"文件名 {name} 在文件夹1中出现了 {count} 次")

# for name, count in counter2.items():
#     print(f"文件名 {name} 在文件夹2中出现了 {count} 次")


# # 保存到CSV文件
# csv_file = "/work/users/t/d/tdan/mismatched_fc2.csv"

# with open(csv_file, mode='w', newline='') as file:
#     writer = csv.writer(file)
#     writer.writerow(["File Name", "Count in Folder 1", "Count in Folder 2"])
#     for name in mismatched_names:
#         count1 = counter1[name]
#         count2 = counter2[name]
#         writer.writerow([name, count1, count2])
