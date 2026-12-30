// Gives the staged app its own date, so the month looks lived in whenever the
// pictures are taken. capture.py builds this and loads it into the app on the
// simulator only; the Mac's clock is left alone.
#include <stdlib.h>
#include <sys/time.h>
#include <time.h>

static long shift(void) {
  static long seconds;
  static int known;
  if (!known) {
    const char *by = getenv("SCREENSHOTS_CLOCK_SHIFT");
    seconds = by ? atol(by) : 0;
    known = 1;
  }
  return seconds;
}

static int day(struct timeval *t, void *zone) {
  int r = gettimeofday(t, zone);
  if (t) t->tv_sec += shift();
  return r;
}

static int moment(clockid_t id, struct timespec *t) {
  int r = clock_gettime(id, t);
  if (id == CLOCK_REALTIME) t->tv_sec += shift();
  return r;
}

static time_t seconds(time_t *t) {
  time_t now = time(NULL) + shift();
  if (t) *t = now;
  return now;
}

#define INSTEAD(mine, theirs)                                        \
  __attribute__((used, section("__DATA,__interpose"))) static struct { \
    const void *a, *b;                                               \
  } swap_##mine = {(const void *)mine, (const void *)theirs}

INSTEAD(day, gettimeofday);
INSTEAD(moment, clock_gettime);
INSTEAD(seconds, time);
