require 'rails_helper'

describe 'Books API', type: :request do
  describe 'GET /books' do 
  before do
    author = FactoryBot.create(:author, first_name: 'Test', last_name: 'Author', age: 50)
    FactoryBot.create(:book, title: 'Test Book', author: author)
  end

  it 'returns all books' do
    get '/api/v1/books'

    expect(response).to have_http_status(:ok)
    json = response_body
    expect(json.size).to be > 0
    expect(json.first).to eq(
      {
        'id' => Book.first.id,
        'title' => 'Test Book',
        'author_name' => 'Test Author',
        'author_age' => 50
      }
    )
  end

   it 'returns a subset of books based on pagination' do
    get '/api/v1/books', params: { limit: 1 }
    expect(response).to have_http_status(:ok)
    expect(response_body.size).to eq(1)
    expect(response_body.first).to eq(
        {
          'id' => Book.first.id,
          'title' => 'Test Book',
          'author_name' => 'Test Author',
          'author_age' => 50
        }
      )
  end

  it 'returns a subset of books based on limit and offset' do
    get '/api/v1/books', params: { limit: 1, offset: 1 }
    expect(response).to have_http_status(:ok)
    expect(response_body.size).to eq(1)
    expect(response_body.first).to eq(
        {
          'id' => Book.first.id,
          'title' => 'Test Book',
          'author_name' => 'Test Author',
          'author_age' => 50
        }
      )
    end
end



    describe 'POST /books' do
    it 'creates a new book' do
        book_params = {
        book: {
            title: 'New Book'
        },
        author: {
            first_name: "Andy",
            last_name: "John",
            age: 48
        }
        }

        expect {
        post '/api/v1/books', params: book_params
        }.to change { Book.count }.from(0).to(1)

        expect(response).to have_http_status(:created)
        expect(Author.count).to eq(1)

        json = response_body
        expect(json).to eq(
        {
            'id' => Book.first.id,
            'title' => 'New Book',
            'author_name' => 'Andy John',
            'author_age' => 48
        }
        )
    end
    end



    describe 'DELETE /books/:id' do
        let!(:author) { FactoryBot.create(:author, first_name: 'Name', last_name: 'Last') }
        let!(:book) { FactoryBot.create(:book, title: '1888', author: author) }


    it 'deletes a book' do
        expect {
        delete "/api/v1/books/#{book.id}"
        }.to change { Book.count }.from(1).to(0)

        expect(response).to have_http_status(:no_content)
    end
 end

end
