FROM jasonserviss/cim-seq-publication:latest

#remove old repo with bugs
RUN rm -r /home/jason/Github/CIMseq.publication

# Clone and install CIMseq.publication (this has some updated bug fixes)
RUN git clone https://github.com/jasonserviss/CIMseq.publication.git /home/jason/Github/CIMseq.publication
RUN Rscript -e "devtools::install('/home/jason/Github/CIMseq.publication', dependencies = FALSE)"

# Run data scripts
WORKDIR /home/jason/Github/CIMseq.publication