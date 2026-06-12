# db/seeds.rb
# Run with: rails db:seed

puts "Cleaning existing podcasts..."
Podcast.destroy_all

puts "Creating 10 podcasts..."

# Sample data pools for variety
podcast_titles = [
  "The Daily Byte", "Deep Tech Explorations", "Startup Stories", "Code & Coffee",
  "AI Unlocked", "Creative Coder Radio", "Data Driven", "Open Source Voices",
  "Cloud Native Weekly", "The Indie Hacker Journey"
]

authors = [
  "Alex Morgan", "Jamie Chen", "Taylor Reed", "Jordan Lee", "Casey Kim",
  "Riley Smith", "Morgan Taylor", "Casey Jones", "Avery Patil", "Quinn Harper"
]

owner_names = [
  "TechVoice Network", "IndiePod Collective", "DevLife Media", "FutureCast Studio",
  "Geeky Productions", "Code Story Lab", "DataFiction", "OSS United",
  "Cloud Native Foundation", "Startup Fuel"
]

descriptions = [
  "Daily news and insights from the world of technology and software development.",
  "Deep dives into emerging tech, programming paradigms, and software architecture.",
  "Interviews with founders and engineers who built successful tech companies.",
  "Casual conversations about coding, productivity, and developer tools.",
  "Exploring the frontiers of artificial intelligence and machine learning.",
  "Creative approaches to problem-solving, design, and coding projects.",
  "Data science, analytics, and engineering – from notebooks to production.",
  "Celebrating the people and projects behind open source software.",
  "Kubernetes, containers, serverless, and the cloud native ecosystem.",
  "Bootstrapping, side projects, and building sustainable digital businesses."
]

# Base URL pattern for podcast landing pages
base_url = "https://podcast.example"

# Create 10 podcasts
10.times do |i|
  # Generate timestamps within the last 6 months
  last_update = Time.current - rand(0..30).days - rand(0..23).hours
  last_crawl  = Time.current - rand(0..45).days - rand(0..23).hours
  last_parse  = Time.current - rand(0..15).days - rand(0..23).hours

  podcast = Podcast.create!(
    origin_id:          rand(1000..9999),                     # External system ID
    title:              podcast_titles[i],
    url:                "#{base_url}/feed/#{i+1}.xml",
    original_url:       "#{base_url}/original/#{i+1}.rss",
    link:               "#{base_url}/show/#{i+1}",
    description:        descriptions[i],
    author:              authors[i],
    owner_name:         owner_names[i],
    image:              "https://picsum.photos/200",
    artwork:            "https://picsum.photos/200",
    last_update_time:   last_update,
    last_crawl_time:    last_crawl,
    last_parse_time:    last_parse
  )

  puts "Created: #{podcast.title}"
end

puts "Seed completed. Total podcasts: #{Podcast.count}"
