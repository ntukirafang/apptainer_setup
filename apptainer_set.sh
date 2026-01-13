# Load Apptainer module (if necessary, depending on your system)
module load apptainer/1.2.2

# Pull the Docker image into Apptainer
#apptainer pull docker://jimmyfang/hic_pro_sample_images:latest
#(Read only)
apptainer build hic_pro_sample_images_latest.sif docker://jimmyfang/hic_pro_sample_images:latest

#(Build up sandbox could be writable, save as sif file and load sif file)
apptainer build --sandbox writable_hicpro_sandbox docker://jimmyfang/hic_pro_sample_images:latest
apptainer build hic_pro_sample_images_latest.sif writable_hicpro_sandbox/
apptainer shell hic_pro_sample_images_latest.sif


apptainer pull docker://ubuntu:22.04   .sif (read-only).

apptainer build --sandbox editor_sandbox docker://ubuntu:22.04 editable folder.

apptainer shell --writable editor_sandbox modify the sandbox.

apptainer build final.sif sandbox/  save your edited container.
