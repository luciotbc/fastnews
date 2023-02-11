# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)

ContentSource.create(
  [
    { name: "Google News", url: "https://news.google.com/rss", active: false },
    { name: "Blog Spoty", url: "https://www.blogger.com/feeds/7623356520889702488/posts/default?alt=rss" },
    { name: "Canal HP Vale do Ivaí", url: "https://www.blogger.com/feeds/6145166861278261602/posts/default?alt=rss" },
    { name: "Nova Era News", url: "https://novaeranews.com.br/feed/" },
    { name: "Ivan Maldonado Online", url: "https://ivanmaldonado.com.br/feed/" }
  ]
)
