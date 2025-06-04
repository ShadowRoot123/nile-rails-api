# app/representers/book_representer.rb
class BookRepresenter
  def initialize(book)
    @book = book
  end

  def as_json
    {
      id: book.id,
      title: book.title,
      author_name: author_name(book),
      author_age: book.author&.age
    }
  end

  private

  attr_reader :book

  def author_name(book)
    if book.author
      "#{book.author.first_name} #{book.author.last_name}"
    else
      "Unknown Author"
    end
  end
end
