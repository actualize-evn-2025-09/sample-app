class ExamplePagesController < ApplicationController
  def hello_method
    render json: { message: "Hello Class" }
    # return - status code
  end

  def fortune_action
    fortunes = [
      "You will become rich.",
      "You have to go back to school.",
      "You will have to learn a new language"
    ]

    render json: fortunes.sample
  end

  def lotto_action
    numbers = []
    6.times do
      numbers << rand(1..60)
    end
    render json: { lotto_numbers: numbers.join(", ") }
  end

  def counter_action
    count = 0
    count += 1 # This doesn't work!
    render json: { count: count }
  end
end
