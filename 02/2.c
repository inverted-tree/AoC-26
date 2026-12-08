//usr/bin/clang -std=c2y "$0" && { ./a.out "$@"; ret=$?; rm -f a.out; exit "$ret"; }; exit 1

#include <stdio.h>

int main(void) {
  char waypoints[6] = {'r', 'o', 'y', 'g', 'b', 'v'};
  size_t counts[6] = {0};

  FILE* input = fopen("./input", "r");
  if (input == nullptr) return 1;

  int iptr;
  while ((iptr = getc(input)) != '\n') {
    for (auto i = 0; i < _Countof(counts); i++) {
      if (iptr != waypoints[i]) continue;

      counts[i]++;
      break;
    }
  }

  fclose(input);

  int dptr = 0;
  for (auto i = _Countof(waypoints); i > 0; i--) {
    for (; counts[i % _Countof(waypoints)] > 0; counts[i % _Countof(waypoints)]--) {
      for (; waypoints[++dptr % _Countof(waypoints)] != waypoints[i % _Countof(waypoints)];);
    }
  }

  printf("%d\n", dptr);

  return 0;
}
