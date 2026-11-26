#define _POSIX_C_SOURCE 200809L
#include "cJSON.h"
#include "guest.h"
#include <string.h>

static const struct sample {
  const char *json;
  const char *name;
  double temperature;
  int id;
  int third;
  int alive;
} samples[] = {
    { "{\"id\":17,\"temperature\":-23.75,\"alive\":true,\"window\":[1,3,5],\"name\":\"alpha\"}",
      "alpha", -23.75, 17, 5, 1 },
    { "{\"id\":23,\"temperature\":0.0009765625,\"alive\":false,\"window\":[2,4,8],\"name\":\"bravo\"}",
      "bravo", 0.0009765625, 23, 8, 0 },
    { "{\"id\":31,\"temperature\":1.25e+3,\"alive\":true,\"window\":[13,21,34],\"name\":\"charlie\"}",
      "charlie", 1250.0, 31, 34, 1 },
    { "{\"id\":47,\"temperature\":-9.87654321e-7,\"alive\":false,\"window\":[55,89,144],\"name\":\"delta\"}",
      "delta", -9.87654321e-7, 47, 144, 0 },
};

int main(void) {
  const unsigned count = 8192;
  uint64_t checksum = UINT64_C(14695981039346656037);
  bench_report_mode();
  struct bench_interval interval;
  bench_start(&interval);
  for (unsigned i = 0; i < count; ++i) {
    const struct sample *expected = &samples[i % (sizeof(samples) / sizeof(samples[0]))];
    cJSON *root = cJSON_Parse(expected->json);
    if (root == NULL)
      return 1;
    cJSON *id = cJSON_GetObjectItemCaseSensitive(root, "id");
    cJSON *temp = cJSON_GetObjectItemCaseSensitive(root, "temperature");
    cJSON *alive = cJSON_GetObjectItemCaseSensitive(root, "alive");
    cJSON *window = cJSON_GetObjectItemCaseSensitive(root, "window");
    cJSON *name = cJSON_GetObjectItemCaseSensitive(root, "name");
    cJSON *third = cJSON_GetArrayItem(window, 2);
    if (!cJSON_IsNumber(id) || id->valueint != expected->id ||
        !cJSON_IsNumber(temp) || temp->valuedouble != expected->temperature ||
        !cJSON_IsBool(alive) || cJSON_IsTrue(alive) != expected->alive ||
        !cJSON_IsArray(window) || cJSON_GetArraySize(window) != 3 ||
        !cJSON_IsNumber(third) || third->valueint != expected->third ||
        !cJSON_IsString(name) || strcmp(name->valuestring, expected->name))
      return 2;
    const unsigned word = 100000u * id->valueint + 100u * third->valueint +
                          10u * (unsigned)cJSON_IsTrue(alive) + (unsigned char)name->valuestring[0];
    checksum = (checksum ^ word) * UINT64_C(1099511628211);
    cJSON_Delete(root);
  }
  bench_stop(&interval);
  bench_result("c workload=cjson", count, checksum, &interval);
  return 0;
}
