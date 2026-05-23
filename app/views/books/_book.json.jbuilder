json.extract! book, :id, :title, :quantity, :created_at, :updated_at
json.url book_url(book, format: :json)
