## Run

### init

```shell
conda create -y -p ./.conda-venv python=3.10 \
	&& conda activate ./.conda-venv \
	&& pip install z3-solver tqdm click pyelftools keystone keystone-engine
```