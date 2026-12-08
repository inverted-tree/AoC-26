//usr/bin/clang -std=c2y "$0" && { ./a.out "$@"; ret=$?; rm -f a.out; exit "$ret"; }; exit 1

#include <stdio.h>

int main(void) {
  char waypoints[6] = {'r', 'o', 'y', 'g', 'b', 'v'};

  FILE* input = fopen("./input", "r");
  if (input == nullptr) return 1;

  int iptr;
  int dptr = 0;
  while ((iptr = getc(input)) != '\n') {
    for (; waypoints[++dptr % _Countof(waypoints)] != iptr;);
  }

  fclose(input);
  printf("%d\n", dptr);

  return 0;
}
