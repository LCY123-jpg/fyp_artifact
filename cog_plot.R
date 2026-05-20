library(ggplot2)
library(dplyr)
library(tidyr)

# 读取 eggNOG 注释文件（跳过前几行注释，以#query开头的为列名）
data <- read.table("Deinococcus1_eggnog.emapper.annotations", 
                   skip = 4, sep = "\t", header = TRUE, 
                   quote = "", comment.char = "", fill = TRUE, 
                   stringsAsFactors = FALSE)

# 查看列名（确认 COG_category 列名正确）
names(data)

# COG_category 列可能包含多个字母（如 "JKL"），需要拆分为单个字母
cog_data <- data %>%
  filter(!is.na(COG_category) & COG_category != "-" & COG_category != "") %>%
  separate_rows(COG_category, sep = "") %>%
  filter(COG_category != "") %>%
  count(COG_category)

# 定义 COG 类别的全称（可选）
cog_names <- c(
  "J" = "Translation", "A" = "RNA processing", "K" = "Transcription",
  "L" = "Replication", "B" = "Chromatin", "D" = "Cell cycle",
  "Y" = "Nuclear structure", "V" = "Defense", "T" = "Signal transduction",
  "M" = "Cell wall", "N" = "Cell motility", "Z" = "Cytoskeleton",
  "W" = "Extracellular structures", "U" = "Intracellular trafficking",
  "O" = "Posttranslational modification", "X" = "Mobilome",
  "C" = "Energy production", "G" = "Carbohydrate metabolism",
  "E" = "Amino acid metabolism", "F" = "Nucleotide metabolism",
  "H" = "Coenzyme metabolism", "I" = "Lipid metabolism",
  "P" = "Inorganic ion transport", "Q" = "Secondary metabolites",
  "R" = "General function prediction", "S" = "Unknown function"
)

cog_data$Function <- cog_names[cog_data$COG_category]
cog_data$Function[is.na(cog_data$Function)] <- cog_data$COG_category[is.na(cog_data$Function)]

# 绘图（按数量降序排列）
p <- ggplot(cog_data, aes(x = reorder(Function, -n), y = n, fill = Function)) +
  geom_col(show.legend = FALSE) +
  labs(x = "COG functional category", y = "Number of genes", 
       title = "COG functional classification of Deinococcus1") +
  theme_bw(base_size = 12) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("Figure2_COG_Deinococcus1.pdf", p, width = 10, height = 6)
ggsave("Figure2_COG_Deinococcus1.png", p, width = 10, height = 6, dpi = 300)
