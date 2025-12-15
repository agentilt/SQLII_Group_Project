#!/usr/bin/env Rscript

# ============================================================
# Football_Data_Ingestion.R
# - Loads UEFA Champions League match data from worldfootballR
# - Filters to a single season
# - Produces clean matches and stadiums CSVs
# ============================================================

# --------- Setup ---------
suppressPackageStartupMessages({
  library(worldfootballR)
  library(dplyr)
  library(readr)
})

# Target competition and season
target_comp_name       <- "UEFA Champions League"
target_season_end_year <- 2022   # 2023–24 season; change if needed

# --------- Load data from worldfootballR (pre-scraped) ---------
cat("Loading competition results for:", target_comp_name, "\n")

ucl_matches <- load_match_comp_results(
  comp_name = target_comp_name
)
# You should see a line like:
# → Data last updated 2025-01-09 ...

cat("\nColumns in raw data:\n")
print(names(ucl_matches))

# --------- Inspect available seasons ---------
cat("\nAvailable seasons (Season_End_Year) in data:\n")
season_counts <- ucl_matches %>%
  count(Season_End_Year, sort = TRUE)
print(season_counts)

# Check that target season exists
if (!target_season_end_year %in% season_counts$Season_End_Year) {
  stop(
    paste0(
      "No data for Season_End_Year = ",
      target_season_end_year,
      ".\nEdit target_season_end_year in the script to one of: ",
      paste(sort(unique(season_counts$Season_End_Year)), collapse = ", ")
    )
  )
}

# --------- Filter to Champions League + target season ---------
ucl_season <- ucl_matches %>%
  filter(
    Competition_Name == target_comp_name,
    Season_End_Year == target_season_end_year
  )

cat("\nRows for target season:", nrow(ucl_season), "\n")

if (nrow(ucl_season) == 0) {
  stop("Filtered dataset is empty; check competition name and season.")
}

# --------- Clean matches table for DB ingestion ---------
ucl_matches_clean <- ucl_season %>%
  transmute(
    competition_name = Competition_Name,
    gender           = Gender,
    country          = Country,
    season_end_year  = Season_End_Year,
    round            = Round,
    week             = Wk,
    day_name         = Day,
    match_date       = as.Date(Date),
    match_time       = Time,
    home_team        = Home,
    away_team        = Away,
    home_goals       = HomeGoals,
    away_goals       = AwayGoals,
    home_xg          = Home_xG,
    away_xg          = Away_xG,
    attendance       = Attendance,
    venue            = Venue,
    referee          = Referee,
    notes            = Notes,
    match_url        = MatchURL
  )

cat("\nPreview of cleaned matches:\n")
print(head(ucl_matches_clean, 5))

# --------- Derive a simple stadium (venue) dimension ---------
ucl_stadiums_dim <- ucl_matches_clean %>%
  filter(!is.na(venue) & venue != "") %>%
  distinct(venue, country) %>%
  arrange(venue) %>%
  mutate(
    stadium_id = row_number()
  ) %>%
  select(
    stadium_id,
    stadium_name = venue,
    country
  )

cat("\nPreview of stadium dimension:\n")
print(head(ucl_stadiums_dim, 5))

# --------- Save to CSV files ---------
out_matches_csv  <- paste0("ucl_matches_", target_season_end_year, ".csv")
out_stadiums_csv <- paste0("ucl_stadiums_", target_season_end_year, ".csv")

write_csv(ucl_matches_clean, out_matches_csv)
write_csv(ucl_stadiums_dim, out_stadiums_csv)

cat("\nSaved files:\n")
cat(" -", out_matches_csv,  "\n")
cat(" -", out_stadiums_csv, "\n")

cat("\nDone.\n")
