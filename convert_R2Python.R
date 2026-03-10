# Rdata是标准Seurat矩阵

library(Seurat)
library(Matrix)

# 1. 提取原始 counts 矩阵 (提取你的 42454 x 175190 稀疏矩阵)
# Seurat v5 推荐使用 LayerData 提取
raw_counts <- LayerData(sce_harm, assay = "RNA", layer = "counts")

# 2. 导出稀疏矩阵为 .mtx 格式
writeMM(raw_counts, file = "raw_counts.mtx")

# 3. 导出细胞条形码 (Barcodes)
write.table(colnames(raw_counts), file = "barcodes.tsv", 
            sep = "\t", quote = FALSE, row.names = FALSE, col.names = FALSE)

# 4. 导出基因名 (Features)
write.table(rownames(raw_counts), file = "features.tsv", 
            sep = "\t", quote = FALSE, row.names = FALSE, col.names = FALSE)

# 5. 导出 Metadata（这一步很重要，里面包含你的样本批次、可能已有的细胞周期等信息）
write.csv(sce_harm@meta.data, file = "metadata.csv", quote = FALSE)


