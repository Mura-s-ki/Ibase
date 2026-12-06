/**
 * Tweet testimonials for Studio sign-in social proof.
 *
 * Empty on purpose: the original list quoted real people praising another product.
 * Add only quotes that were actually written about this project, as entries with
 * `text`, `url`, `handle`, `img_url` and an optional `weight` (default 1, higher = shown more often).
 */
type Tweet = {
  text: string
  url: string
  handle: string
  img_url: string
  weight?: number
}

const tweets: Tweet[] = []

export const getWeightedTweets = (count: number): typeof tweets => {
  const fallbackWeight = 1
  const availableTweets = [...tweets]
  const selectedTweets: typeof tweets = []
  let remainingWeight = availableTweets.reduce(
    (sum, tweet) => sum + (tweet.weight ?? fallbackWeight),
    0
  )

  for (let i = 0; i < count && availableTweets.length > 0; i++) {
    // Generate random number between 0 and remainingWeight
    const random = Math.random() * remainingWeight

    // Find the selected tweet based on cumulative weights
    let accumulatedWeight = 0
    let selectedIndex = -1

    for (let j = 0; j < availableTweets.length; j++) {
      const tweet = availableTweets[j]
      const weight = tweet.weight ?? fallbackWeight
      accumulatedWeight += weight
      if (random <= accumulatedWeight) {
        selectedTweets.push(tweet)
        selectedIndex = j
        break
      }
    }

    // Remove the selected tweet and update remaining weight
    if (selectedIndex !== -1) {
      const removedWeight = availableTweets[selectedIndex].weight ?? fallbackWeight
      remainingWeight -= removedWeight
      availableTweets.splice(selectedIndex, 1)
    }
  }

  return selectedTweets
}

// Sort by weight (highest first), then take first 18 for static pages
export const topTweets = [...tweets].sort((a, b) => (b.weight ?? 1) - (a.weight ?? 1)).slice(0, 18)

export default tweets
