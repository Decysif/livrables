
default: main.pdf

main.pdf: main.tex generated.bib extra.bib
	pdflatex -interaction=nonstopmode main
	bibtex main || true
	pdflatex -interaction=nonstopmode main
	pdflatex -interaction=nonstopmode main

main.aux: main.tex
	pdflatex -interaction=nonstopmode main

generated.bib: main.aux Makefile
	if command -v aux2bib > /dev/null 2>&1; then \
		aux2bib $< > temp.bib && \
		bib2bib --rename hal url -ob $@ temp.bib && \
		rm temp.bib; \
	else \
		touch $@; \
	fi

clean:
	rm -f *.aux *.log *.out *.toc *.bbl *.blg main.pdf
