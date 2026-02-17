<!-- seed -->

puts "Cleaning the DB..."
Pet.destroy_all

puts "Creating pets..."
50.times do
  Pet.create!(
    name: Faker::Creature::Horse.unique.name,
    address: Faker::Address.street_address,
    species: Pet::SPECIES.sample,
    found_on: Date.today - rand(1..10),
  )
end
puts "... created #{Pet.count} pets."


<!-- Index -->

<div class="container">
  <h1>Found Pets</h1>
  <div class="cards">
    <% @pets.each do |pet| %>
      <%= link_to pet_path(pet), class: 'text-dark text-decoration-none' do %>
        <div class="card-product">
          <%= image_tag "#{pet.species}.jpg", alt: "text" %>
          <div class="card-product-infos">
            <h2><%= pet.name %></h2>
            <p>Found near <%= pet.address %>, <%= pet.days_ago %> days ago</p>
          </div>
        </div>
      <% end %>
    <% end %>
  </div>
</div>


<!-- css style -->

.card-product {
  overflow: hidden;
  height: 120px;
  background: white;
  box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
  display: flex;
  align-items: center;
}

.card-product img {
  height: 100%;
  width: 120px;
  object-fit: cover;
}

.card-product h2 {
  font-size: 16px;
  font-weight: bold;
  margin: 0;
}

.card-product p {
  font-size: 12px;
  line-height: 1.4;
  opacity: .7;
  margin-bottom: 0;
  margin-top: 8px;
}

.card-product .card-product-infos {
  padding: 16px;
}

.cards {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  grid-gap: 16px;
}

@media (min-width: 100px) and (max-width: 575px) {
  .cards {
    grid-template-columns: 1fr;
  }
}

@media (min-width: 576px) {
  .cards {
    grid-template-columns: 1fr;
  }
}

@media (min-width: 768px) {
  .cards {
    grid-template-columns: 1fr 1fr;
  }
}

@media (min-width: 992px) {
  .cards {
    grid-template-columns: 1fr 1fr 1fr;
  }
}

@media (min-width: 1200px) {
  .cards {
    grid-template-columns: 1fr 1fr 1fr;
  }
}


<!-- Pet model -->

class Pet < ApplicationRecord
  validates :address, presence: true
  validates :found_on, presence: true
  SPECIES = ["bird", "cat", "dog", "hamster", "lizard", "crocodile"]
  validates :species, inclusion: { in: SPECIES }

  def days_ago
    (Date.today - found_on).to_i
  end
end


<!-- _form -->

<%= simple_form_for @pet do |f| %>
  <%= f.input :name %>
  <%= f.input :address %>
  <%= f.input :species, collection: Pet::SPECIES %>
  <%= f.input :found_on %>
  <%= f.submit class: "btn btn-primary mt-4" %>
<% end %>


<!-- show -->

<div class="container mt-5">
  <h1><%= @pet.name %> <small>(<%= @pet.species %>)</small></h1>
  <ul>
    <li>Address: <%= @pet.address %></li>
    <li>Found on: <%= @pet.found_on %></li>
  </ul>
  <br>
  <%= link_to "Delete #{@pet.name}", pet_path(@pet), data: { turbo_method: :delete, turbo_confirm: "Are your sure?" } %>
  <br>
  <%= link_to "Back to all pets", pets_path %>
</div>

<!-- routes -->

  # # CRUD Routes
  # # See all pets
  # get '/pets', to: 'pets#index', as: :pets

  # # form
  # get '/pets/new', to: 'pets#new', as: :new_pet
  # # create the instance
  # post '/pets', to: 'pets#create'

  # # See one pet
  # get '/pets/:id', to: 'pets#show', as: :pet

  # # Return a pet
  # delete '/pets/:id', to: 'pets#destroy'

  resources :pets, only: [:index, :show, :new, :create, :destroy]

<!-- bootstrap head -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">


<!-- generate simple form -->

bundle install
rails generate simple_form:install --bootstrap
