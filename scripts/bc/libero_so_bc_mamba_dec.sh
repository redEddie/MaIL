#!/bin/bash
cd /home/jeonchanwook/Documents/Github/MaIL
export PYTHONPATH=/home/jeonchanwook/Documents/Github/MaIL:/home/jeonchanwook/Documents/Github/LIBERO:$PYTHONPATH

python -m run_benchmark  --config-name=benchmark_libero_new \
            --multirun agents=bc_mamba_dec \
            agent_name=bc_mamba_dec \
            task_suite=libero_spatial,libero_object \
            wandb.project=3_seed \
            group=bc_mamba \
            obs_seq=1,5 \
            n_layers=16 \
            mamba_ssm_cfg.d_state=16 \
            mamba_ssm_cfg.d_conv=4 \
            seed=0,1,2 \
            num_workers=10