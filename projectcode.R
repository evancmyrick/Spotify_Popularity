library(tidyverse)
library(ggplot2)

spotify = high_popularity_spotify_data
spotify |>
  summarize(min(track_album_release_date),
            max(track_album_release_date))
spotify |>
  ggplot(aes(x = danceability)) +
  geom_histogram()
spotify |>
  ggplot(aes(x = track_popularity, y = danceability)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE)
spotify2 = spotify |>
  filter(playlist_genre %in% c("pop", "rock")) |>
  mutate(ispop = if_else(playlist_genre == "pop",1, 0))
facet_labels = c(
  "0" = "Rock",
  "1" = "Pop")
spotify2 |>
  ggplot(aes(x = danceability)) +
  geom_density(alpha = 1, linewidth = 0.8, fill = "#BF5700", color = "black") +
  facet_wrap(~ispop, labeller = labeller(ispop = facet_labels)) +
  labs(
    x = "Danceability",
    y = "Counts")