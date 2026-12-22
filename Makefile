build:
	python scripts/build.py

serve:
	rsync -avz --chmod=g+w ./dist/* subhams@studentconf.lids.mit.edu:/home/subhams/studentconf-website-files
