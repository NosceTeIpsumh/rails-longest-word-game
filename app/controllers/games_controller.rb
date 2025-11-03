require "open-uri"

class GamesController < ApplicationController

  def new
    @letters = Array.new(10){('A'..'Z').to_a.sample}
  end

  def score
    @word = params[:word]
    @letters = params[:letters].split
    @included = included?(@word, @letters)
    @english = english_word?(@word)

    if @included
      if @english
        @message = "Congratulations! **#{@word.upcase}** is a valid English word!"
        @score = @word.length
      else
        @message = "Sorry! **#{@word.upcase}** is not a valid English word!"
      end
    else
      @message = "Sorry, but **#{@word.upcase}** can't be built out of #{@letters.join(" ")}"
    end
  end

  private

  def included?(word, letters)
    word.upcase.chars.all? { |letter| word.upcase.count(letter) <= letters.count(letter) }
  end

  def english_word?(word)
    request = URI.open("https://dictionary.lewagon.com/#{word}").read
    response = JSON.parse(request)
    response["found"]
  end

end
