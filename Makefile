BEEB := beeb
SSD_FILE_1 := jvm-bbc-micro-art-1.ssd
SSD_FILE_2 := jvm-bbc-micro-art-2.ssd
DSD_FILE := jvm-bbc-micro-art.dsd
RM := rm -f
PROJECT_ROOT := .

dsd: ssd1 ssd2
	$(RM) $(DSD_FILE)
	$(BEEB) merge_dsd $(SSD_FILE_1) $(SSD_FILE_2) $(DSD_FILE)

ssd1:
	$(RM) $(SSD_FILE_1)
	$(BEEB) blank_ssd $(SSD_FILE_1) && \
    $(BEEB) putfile $(SSD_FILE_1) boot && \
    $(BEEB) putfile $(SSD_FILE_1) loader.bas && \
    $(BEEB) putfile $(SSD_FILE_1) rogue && \
    $(BEEB) putfile $(SSD_FILE_1) druid && \
    $(BEEB) putfile $(SSD_FILE_1) atrd && \
    $(BEEB) putfile $(SSD_FILE_1) attack && \
    $(BEEB) putfile $(SSD_FILE_1) screen1 && \
    $(BEEB) putfile $(SSD_FILE_1) screen2 && \
    $(BEEB) putfile $(SSD_FILE_1) spaceh && \
    $(BEEB) putfile $(SSD_FILE_1) topgun && \
    $(BEEB) putfile $(SSD_FILE_1) syncron && \
    $(BEEB) putfile $(SSD_FILE_1) gpcs && \
    $(BEEB) opt4 $(SSD_FILE_1) 3

ssd2:
	$(RM) $(SSD_FILE_2)
	$(BEEB) blank_ssd $(SSD_FILE_2)
	$(BEEB) putfile $(SSD_FILE_2) gpcsp && \
	$(BEEB) putfile $(SSD_FILE_2) nemrip && \
	$(BEEB) putfile $(SSD_FILE_2) atwi40s

.PHONY: dsd ssd1 ssd2
