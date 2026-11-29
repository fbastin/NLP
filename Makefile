# Makefile du cours IFT 3515 -- Programmation non linéaire

SLIDES_DIR = slides
PDF_DIR = pdf
STY_DIR = sty
IMGS_DIR = imgs

# Chemins de recherche de LaTeX. La compilation se fait depuis $(SLIDES_DIR),
# d'où les chemins relatifs à ce dossier.
export TEXINPUTS := .//:../$(STY_DIR)//:../$(IMGS_DIR)//:$(TEXINPUTS)

PDFLATEX = pdflatex -interaction=nonstopmode

# Les présentations qui chargent gnuplottex (01 et 02) appellent Gnuplot à la
# compilation : elles seules reçoivent -shell-escape.
shell_escape = $(if $(shell grep -l '^\\usepackage{gnuplottex}' $(1)),-shell-escape)

SLIDES_TEX = $(wildcard $(SLIDES_DIR)/*.tex)
# Les fichiers <présentation>-gnuplottex-fig<n>.tex sont produits par gnuplottex,
# ce ne sont pas des présentations.
SLIDES_SRC = $(foreach f,$(SLIDES_TEX),$(if $(findstring -gnuplottex-,$(f)),,$(f)))
SLIDES_PDF = $(patsubst $(SLIDES_DIR)/%.tex,$(PDF_DIR)/%.pdf,$(SLIDES_SRC))

.PHONY: all slides clean help

all: slides

slides: $(SLIDES_PDF)

# Deux passes, pour la table des matières et la navigation de Beamer.
$(PDF_DIR)/%.pdf: $(SLIDES_DIR)/%.tex $(STY_DIR)/macros.tex
	@mkdir -p $(PDF_DIR)
	cd $(SLIDES_DIR) && $(PDFLATEX) $(call shell_escape,$<) "$*.tex"
	cd $(SLIDES_DIR) && $(PDFLATEX) $(call shell_escape,$<) "$*.tex"
	mv "$(SLIDES_DIR)/$*.pdf" "$@"

clean:
	@echo "Suppression des fichiers intermédiaires de LaTeX..."
	@cd $(SLIDES_DIR) && rm -f *.aux *.log *.nav *.out *.snm *.toc *.vrb *.fls \
	  *.fdb_latexmk *.synctex.gz *.gnuploterrors *-gnuplottex-*
	@rm -f *.aux *.log *.nav *.out *.snm *.toc *.vrb *.fls *.fdb_latexmk

help:
	@echo "Makefile du cours de programmation non linéaire"
	@echo "Commandes :"
	@echo "  make all                     - Compile toutes les présentations"
	@echo "  make slides                  - Idem"
	@echo "  make pdf/10_Contraint-KKT.pdf - Compile une seule présentation"
	@echo "  make clean                   - Supprime les fichiers intermédiaires de LaTeX"
