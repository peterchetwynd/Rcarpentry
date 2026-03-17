library(tidyverse)
data("msleep")
glimpse(msleep)
head(msleep)

heavy_sleepers <- msleep %>% 
  filter(sleep_total >15) %>% 
  select(name, vore, sleep_total) %>% 
  arrange(desc(sleep_total))
print(heavy_sleepers)

# part 3

sleep_by_diet <- msleep %>% 
  drop_na(vore) %>% 
  group_by(vore) %>% 
  summarise(
    count = n(),
    avg_sleep = mean(sleep_total),
    min_sleep = min(sleep_total)
  )

print(sleep_by_diet)

# part 4

extremes <- msleep %>% 
  filter(bodywt == max(bodywt) | bodywt == min(bodywt)) %>% 
  select(name, bodywt, sleep_total)
print(extremes)

ggplot(data = msleep, aes(x=brainwt, y = sleep_total, color = vore)) +
  geom_point(size = 3, alpha = 0.7) +
  scale_x_log10() +
  geom_smooth(method = "lm", se=FALSE)+
  theme_minimal()+
  labs(
    title="brain vs sleep",
    subtitle="brain weight vs total sleep",
    x="brain weight",
    y="sleep in hours",
    color="type of diet"
  )
  
msleep %>% filter(brainwt > 0.05 & sleep_total > 15)
