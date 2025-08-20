defmodule TicTacToe do
  @moduledoc """
  Documentation for `TicTacToe`.
  """

  @doc """
  Inputs must be between 00 and 22 inclusive

  """
  @empty_board {
    {:e, :e, :e},
    {:e, :e, :e},
    {:e, :e, :e}
  }
  def new_game() do
    @empty_board
  end

  def play, do: tic_tac_toe(:playing, new_game(), :x)

  def update_board(board, {x, y} = location, player) do
    if valid_move?(board, location) do
      put_in(board, [Access.elem(x), Access.elem(y)], player)
    else
      board
    end
  end

  def check_for_winner(board) do
    case board do
      {{:x, :x, :x}, _, _} -> :x
      {_, {:x, :x, :x}, _} -> :x
      {_, _, {:x, :x, :x}} -> :x
      {{:x, _, _}, {:x, _, _}, {:x, _, _}} -> :x
      {{_, :x, _}, {_, :x, _}, {_, :x, _}} -> :x
      {{_, _, :x}, {_, _, :x}, {_, _, :x}} -> :x
      {{:x, _, _}, {_, :x, _}, {_, _, :x}} -> :x
      {{_, _, :x}, {_, :x, _}, {:x, _, _}} -> :x
      {{:o, :o, :o}, _, _} -> :o
      {_, {:o, :o, :o}, _} -> :o
      {_, _, {:o, :o, :o}} -> :o
      {{:o, _, _}, {:o, _, _}, {:o, _, _}} -> :o
      {{_, :o, _}, {_, :o, _}, {_, :o, _}} -> :o
      {{_, _, :o}, {_, _, :o}, {_, _, :o}} -> :o
      {{:o, _, _}, {_, :o, _}, {_, _, :o}} -> :o
      {{_, _, :o}, {_, :o, _}, {:o, _, _}} -> :o
      _ -> :playing
    end
  end

  def is_draw?({r1, r2, r3}) do
    [Tuple.to_list(r1), Tuple.to_list(r2), Tuple.to_list(r3)]
    |> List.flatten()
    |> Enum.any?(fn a -> draw_helper?(a) end)
    |> Kernel.not()
  end

  def draw_board({{a, b, c}, {a1, b1, c1}, {a2, b2, c2}}) do
    print_row(symbol(a), symbol(b), symbol(c))
    IO.puts("----------")
    print_row(symbol(a1), symbol(b1), symbol(c1))
    IO.puts("----------")
    print_row(symbol(a2), symbol(b2), symbol(c2))
  end

  def read_move(player) do
    move = IO.gets("#{player} to move: ")

    [x, y] =
      String.trim_trailing(move, "\n")
      |> String.codepoints()
      |> Enum.map(fn n ->
        String.to_integer(n)
      end)

    {x, y}
  end

  def tic_tac_toe(:playing, board, player) do
    # game loop
    # draw board
    # prompt players
    draw_board(board)
    player_move = read_move(player)
    new_board = update_board(board, player_move, player)
    game_state = check_for_winner(new_board)

    if is_draw?(new_board) do
      tic_tac_toe(:draw, new_board, player)
    end

    if valid_move?(board, player_move) do
      tic_tac_toe(game_state, new_board, next_player(player))
    else
      IO.puts("Invalid move")
      tic_tac_toe(:playing, board, player)
    end
  end

  def tic_tac_toe(:x, board, _) do
    IO.puts("Player 1 has won!")
    draw_board(board)
  end

  def tic_tac_toe(:o, board, _) do
    IO.puts("Player 2 has won!")
    draw_board(board)
  end

  def tic_tac_toe(:draw, board, _) do
    IO.puts("How boring, another draw")
    draw_board(board)
  end

  defp draw_helper?(:e), do: true
  defp draw_helper?(_), do: false
  defp next_player(:x), do: :o
  defp next_player(:o), do: :x
  defp symbol(:e), do: " "
  defp symbol(:x), do: "X"
  defp symbol(:o), do: "O"
  defp print_row(a, b, c), do: IO.puts("#{a} | #{b} | #{c}")
  defp valid_move?(board, {x, y}), do: elem(elem(board, x), y) === :e
end
