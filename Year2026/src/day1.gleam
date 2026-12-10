import argv
import counter
import gleam/int
import gleam/io
import gleam/list
import gleam/pair
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  io.println("Hello from Day 1!")

  case argv.load().arguments {
    ["part1", is_actual] -> part1(is_actual == "actual")
    ["part2", is_actual] -> part2(is_actual == "actual")
    _ -> -1
  }
  |> int.to_string
  |> io.println()
}

fn read_content(is_actual: Bool) {
  let path = case is_actual {
    True -> "./input/day01/actual.txt"
    False -> "./input/day01/sample.txt"
  }

  simplifile.read(from: path)
  |> result.unwrap("")
  |> string.split("\n")
  |> list.filter_map(fn(line) { int.parse(string.trim(line)) })
}

fn least_common_n(counter: counter.Counter(a), n: Int) {
  counter
  |> counter.to_list
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  |> list.take(n)
}

fn part1(is_acutal: Bool) -> Int {
  read_content(is_acutal)
  |> counter.from_list()
  |> counter.most_common_n(3)
  |> list.map(pair.first)
  |> list.reduce(int.multiply)
  |> result.unwrap(0)
}

fn part2(is_actual: Bool) -> Int {
  read_content(is_actual)
  |> counter.from_list
  |> least_common_n(3)
  |> list.map(pair.first)
  |> list.reduce(int.multiply)
  |> result.unwrap(0)
}
