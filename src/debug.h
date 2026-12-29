#ifndef DEBUG_H
#define DEBUG_H

#include "glib.h"
#include <string.h>

#define ERROR "\x1b[31m"
#define RESET "\x1b[0m"

#define ERRNO_DEBUG(err) g_print("%s[DEBUG] %s\n%s", ERROR, strerror((err)), RESET)
#define STR_DEBUG(msg) g_print("%s[DEBUG] %s\n%s", ERROR, (msg), RESET)

#endif
