library(splatter)
library("rhdf5")
library("scater")

g_prob = c(0.25, 0.25, 0.25, 0.25)

sim <- splatSimulate(group.prob = g_prob, nGenes=10000, batchCells=4000, dropout.type="experiment", method='groups',
                         dropout.shape=-1, dropout.mid = 1,
                         de.prob = 0.2,
                         de.facScale = 0.3,  seed = 2300)

counts <- counts(sim)

dropcounts <- sim@assays@data$counts
truecounts <- sim@assays@data$TrueCounts
dropout.rate <- (sum(dropcounts==0)-sum(truecounts==0))/sum(truecounts>0)
dropout.rate

all.dropout.rate <- c(all.dropout.rate, dropout.rate)

marker = rowData(sim)[c("DEFacGroup1", "DEFacGroup2", "DEFacGroup3", "DEFacGroup4")]
outlier = rowData(sim)[c("OutlierFactor")]

file = "sim.h5"

h5write(as.matrix(marker), file, "mark")
h5write(as.matrix(outlier), file, "outlier")
h5write(as.matrix(counts), file, "X")
h5write(as.matrix(truecounts), file, "X_true")
h5write( as.integer(colData(sim)$Group), file, "Y")

