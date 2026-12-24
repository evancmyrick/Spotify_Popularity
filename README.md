# Spotify_Popularity
Some of my work regarding a personal project predicting music popularity based on genre and how "danceable" the song is.

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title</title>
</head>
<body>
  <h1>For Context</h1>
  <p>With help from my SDS 320E professor, Derik Boonstra, I was able to create my own multiple regression model predicting track_popularity by two predictors, danceability and genre (rock and pop). 
</p>
</body
Although my model ended up being inconclusive because of a lack of statistically significant predictors and failed LINE assumptions that rendered any conclusions on my predictions to be null, I found this project to be incredibly useful in learning the lengths that cleaning data can do to help answer a research question.

Below is the pasted manuscript that I used in my presentation of my results and findings:
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title</title>
</head>
<body>
  <h1>Presentation</h1>
  <p>
**Music Danceability and Popularity**

Evan Myrick
Fall 2026

**Introduction**
Motivation: As a member of a growing band, I am always
interested in what songs people like and what can get the
crowd moving and energetic. I am curious to see if the most
popular songs of all time have any relationship with how easy
they are to dance to. My findings might help me figure out
what steps to take with my band next!

**Research Questions:**
Research Question 1 – Does a songs popularity tend to increase as
its danceability score increases?
Research Question 2 – Does track popularity score differ based on
the music genre?

**Methods**
Data Collection: The sample include 1,686 songs from
Spotify’s API. Each Sampling Unit is an individual song.

Measures:** Danceability** –A score (0-1) describing how
suitable a track is for dancing by tempo, rhythm stability, beat
strength and overall regularity.
**Track Popularity** –A score (0–100) based on total number of
streams in relation to other songs.
**Playlist Genre** – The main genre associated with the playlist
Analysis Method: I performed an exploratory analysis on my
sample using the R programming language.

**Descriptives**


Median IQR       Mean Standard Deviation
Track Popularity Score 75 8

Mean Standard Deviation
Danceability 0.65 0.16
Pop Count Rock Count
Genre (Pop = 1, Rock = 0) 357 235


**Results**

Results table:
<details>
<summary>Click to see model</summary>

spotify_lm = lm(track_popularity ~ danceability + playlist_genre, data =
spotify2)
summary(spotify_lm)
</details>

**Table 2 – Model Results**
Estimate t-stat St. Error p-value
Intercept 81.52 68.8 1.18 <2e-16
danceability -2.27 -1.3 1.75 0.195
Playlist_genrerock -5.68 -10.6 0.54 <2e-16
[Adjusted R-Squared]: 0.166

**Assumptions**:
Linearity – Residuals vs. Fitted – Residuals hover around
zero, although they fit in two large clusters. Passes.
Independence – ACF Plot – Passes outside horizontal line,
Fails. Normality – Normal Q-Q – Relatively the points stick to
the line, Passes. Equal Variance – Scale Location – No
discernable pattern, only pattern visible is same in our
Residuals vs. Fitted, Passes.
Discussion

**Variable Interpretation:**
**Danceability** - After controlling for genre, there is not statistically
significant evidence (p = 0.195) that for every unit increase in
danceability, predicted track popularity decreases by 2.27.
Confidence interval does include zero (-5.7, 1.2).
**Genre** - There is statistically significant evidence that Rock songs
decrease predicted track popularity by 5.68 points on average,
holding danceability constant (p = 2e^-16).


**Limitations**: 
Given our failed Independence assumption and lack
of statistical evidence for our slope, our model is flawed and should
not be trusted in its current form. Our low Adjusted R^2 (0.166) also
means that very little of track popularity is explained by our
predictors, and we should re-evaluate what to include in the model.
Our dataset does not list a song’s most direct genre, instead having
to go by its related playlist genre. There might be Rock or Pop
songs that are simply mislabeled in our analysis!
Implications: There are more factors that play into a song’s
popularity than just its ability to get people moving, it might not help
to explain popularity at all. Pop songs are easily more popular than
Rock songs though!

**Future Research**: 
Including more variables in our model would
help to increase R^2 and weed out confounders. In the future, I’d
use a dataset that closer relates song with genre before analyzing.

**References**:
- Kim, B. (2015, September 21). Understanding diagnostic plots for linear regression analysis.
University of Virginia Library. https://library.virginia.edu/data/articles/diagnostic-plots
- solomonameh. (2025). Spotify music dataset [Data set]. Kaggle.
https://www.kaggle.com/datasets/solomonameh/spotify-music-dataset.
</p>
</body
