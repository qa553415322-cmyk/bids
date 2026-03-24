#%%
from nilearn import datasets
from nilearn.maskers import NiftiLabelsMasker
from matplotlib import pyplot as plt
from nilearn import plotting
from nilearn.connectome import ConnectivityMeasure
import os
import sys
import pandas as pd
from nilearn.interfaces.fmriprep import load_confounds
import numpy as np
def get_labels(file_path):
    with open(file_path, "r") as file:
    # Read the lines of the file into a list
        lines = file.readlines()
    labels = [line.split()[1].strip() for line in lines]
    return labels

#%%

def main(args):

    print('------------------------------------')
    print('Starting the script')
    print('------------------------------------')
    
    subject_list = args.subject
    dataset = datasets.fetch_atlas_aal()
    atlas_filename = dataset.maps
    labels = dataset.labels
    aal = {'atlas':atlas_filename, 'labels':labels,"name":"AAL"}
    print('aal labels:', labels)
    print("number of aal:",len(labels))
    
    # destrieux148 = datasets.fetch_atlas_destrieux_2009()
    # labels = destrieux148['labels']
    # atlas_filename = destrieux148['maps']
    # destrieux_148 = {'atlas':atlas_filename, 'labels':labels,"name":"Destrieux148"}
    # print('destrieux148 labels:', labels)
    # print("number of destrieux148:",len(labels))

    Destrieux160_path = os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/destrieux160.nii")
    Destrieux160_labels = get_labels(os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/destrieux_labels.txt"))
    Destrieux_160 = {'atlas':Destrieux160_path, 'labels':Destrieux160_labels,"name":"Destrieux160"}
    print('Destrieux160 labels:', Destrieux160_labels)
    print("number of Destrieux160:", len(Destrieux160_labels))

    BN_path = os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/BN_Atlas_246_2mm.nii.gz")
    BN_labels = get_labels(os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/BN_Atlas_246_LUT.txt"))
    brainnetome = {'atlas':BN_path, 'labels':BN_labels[1:],"name":"brainnetome246"}
    print('brainnetome labels:', BN_labels)
    print("number of brainnetome:", len(BN_labels))

    aicha_path = os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/AICHA.nii")
    aicha_labels = get_labels(os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/AICHA_ROI_MNI_V1.txt"))
    aicha = {'atlas':aicha_path, 'labels':aicha_labels,"name":"aicha384"}
    print('aicha labels:', aicha_labels)
    print("number of aicha:", len(aicha_labels))

    shen_path = os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/shen_2mm_268_parcellation.nii.gz")
    shen_labels = get_labels(os.path.join(os.getcwd(),"/work/users/t/d/tdan/hcpa-scripts/shen268.txt"))
    shen = {'atlas':shen_path, 'labels':shen_labels,"name":"shen268"}
    print('shen labels:', shen_labels)
    print("number of shen:", len(shen_labels))
    
    atlases = [Destrieux_160,aal,brainnetome,aicha,shen]

    #%%
    xcp_location = args.path
    task_list = ['rest','mid','nback','sst']
    # dir_list = ['LR']
    ses_list = ['baselineYear1Arm1','2YearFollowUpYArm1','4YearFollowUpYArm1']
    run_list =['01','02','03','04']

    print('------------------------------------')
    print('Description of the post-processing: ')
    print(f'    Subjects to process are with the following IDs : {subject_list}')
    print(f'    All procedures will be done with the AAL116 atlas/map.')
    print('------------------------------------')
    # %%
    for atlas in atlases:
        atlas_filename = atlas['atlas']
        labels = atlas['labels']
        atlas_name = atlas['name']
        for subject in subject_list:
            for ses in ses_list:
                for task in task_list:
                    for run in run_list:
                        pre_processed_fmri_file2=f'{xcp_location}/sub-{subject}/ses-{ses}/func/sub-{subject}_ses-{ses}_task-{task}_run-{run}_space-MNI152NLin2009cAsym_desc-denoised_bold.nii.gz'
                        pre_processed_fmri_file=f'{xcp_location}/sub-{subject}/ses-{ses}/func/sub-{subject}_ses-{ses}_task-{task}_run-{run}_space-MNI152NLin2009cAsym_desc-interpolated_bold.nii.gz'
                        if not os.path.isfile(pre_processed_fmri_file):
                            # pre_processed_fmri_file=f'{xcp_location}/sub-{subject}/ses-{run}/func/sub-{subject}_ses-{run}_task-{task}_space-MNI152NLin2009cAsym_desc-denoised_sbref.nii.gz'
                            pre_processed_fmri_file=f'{xcp_location}/sub-{subject}/ses-{run}/func/sub-{subject}_ses-{run}_task-{task}_space-MNI152NLin2009cAsym_desc-interpolated_bold.nii.gz'
                        if not os.path.isfile(pre_processed_fmri_file):
                            continue
                        print(f'The path for the fmri file is: {pre_processed_fmri_file}')
                        print('------------------------------------')
                        print(' ')
                        masker = NiftiLabelsMasker(labels_img=atlas_filename, standardize=True)
                        time_series = masker.fit_transform(pre_processed_fmri_file)
                        time_series2 = masker.fit_transform(pre_processed_fmri_file2)
                        print('The shape of our time series is: ', np.shape(time_series))
                        df_series = pd.DataFrame(data=time_series,columns=labels)
                        df_series.to_csv(pre_processed_fmri_file.split('.')[0] + f'_{atlas_name}_time_series.csv')
                        df_series2 = pd.DataFrame(data=time_series2,columns=labels)
                        df_series2.to_csv(pre_processed_fmri_file2.split('.')[0] + f'_{atlas_name}_time_series.csv')
                        
                        
                        correlation_measure = ConnectivityMeasure(kind ='correlation' )
                        correlation_matrix = correlation_measure.fit_transform([time_series])[0]
                        correlation_matrix2 = correlation_measure.fit_transform([time_series2])[0]
                        print('The shape of the correlation matrix is: ', np.shape(correlation_matrix))
                    ### 2)
                        print('Testing if the shape of the matrix and the lenght of the labels are matching:')
                        try:
                            len(labels) in np.shape(correlation_matrix)
                            if False:
                                raise ValueError('The length of the labels do not match the shape of the correlation_matrix')
                        except ValueError:
                            exit('The shape of the matrix and labels are not matching')
                        print('The shape of the matrix and labels are matching.')
                        subject_connectivity_matrix = pd.DataFrame(data=correlation_matrix, index=labels, columns=labels)
                        subject_connectivity_matrix.to_csv(pre_processed_fmri_file.split('.')[0] + f'_{atlas_name}_connectivity_matrix.csv')
                        subject_connectivity_matrix2 = pd.DataFrame(data=correlation_matrix2, index=labels, columns=labels)
                        subject_connectivity_matrix2.to_csv(pre_processed_fmri_file2.split('.')[0] + f'_{atlas_name}_connectivity_matrix.csv')
                        
                        fig_suffix = f'{xcp_location}/sub-{subject}/figures/'
                        subject_suffix = pre_processed_fmri_file.split('.')[0].split('/')[-1]
                        display = plotting.plot_matrix(correlation_matrix,labels=labels)
                        display.figure.savefig(fig_suffix+subject_suffix+f'_{atlas_name}_connectivity_matrix_no_labels_not_ordered.png')  
                        plt.close()

                        ## This one plots the matrix, reorders the clusters and places the labels on the figure
                        display1 = plotting.plot_matrix(correlation_matrix, figure=(30, 30), labels=labels, vmax=0.8, vmin=-0.8, reorder=True)
                        display1.figure.savefig(fig_suffix+subject_suffix+f'_{atlas_name}_connectivity_matrix_labels_ordered.png')  
                        plt.close()
    print('------------------------------------')
    print('All subjects are processed')
    print('------------------------------------')
            
if __name__ == '__main__':
    import argparse

    parser = argparse.ArgumentParser(description='Process functional connectivity.')
    parser.add_argument('--subject', nargs='+',type=str)
    parser.add_argument('--path', type=str, default='/proj/grwulab/projects/UKB_FC_tdan/xcp_d')
    args = parser.parse_args()
    print(args.subject)
    main(args)