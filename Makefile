# Makefile pour générer README.md

README=README.md
SCRIPT=guessinggame.sh
DATE=$(shell date "+%Y-%m-%d %H:%M:%S")
LINES=$(shell wc -l < $(SCRIPT))

all: $(README)

$(README):
	echo "# Projet Guessing Game" > $(README)
	echo "" >> $(README)
	echo "Date d'exécution : $(DATE)" >> $(README)
	echo "" >> $(README)
	echo "Nombre de lignes dans $(SCRIPT) : $(LINES)" >> $(README)
