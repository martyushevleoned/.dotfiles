#include <dirent.h>
#include <errno.h>
#include <fnmatch.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/stat.h>

static const size_t CHECKSUM_SIZE = 16;
static const size_t BLOCK_SIZE = (CHECKSUM_SIZE * 8) - 1;

/* Биты идут от младшего к старшему; неполный блок дополнен нулями.
 * Старший бит суммы не используется, сумма пустого файла — нули. */
static int file_checksum(FILE* file, uint8_t* checksum)
{
    memset(checksum, 0, CHECKSUM_SIZE);
    size_t position = 0;
    for (int byte; (byte = fgetc(file)) != EOF;)
    {
        for (size_t bit = 0; bit < 8; ++bit)
        {
            checksum[position / 8] ^= ((byte >> bit) & 1u) << (position % 8);
            if (++position == BLOCK_SIZE)
                position = 0;
        }
    }
    return ferror(file) ? -1 : 0;
}

static int report_error(const char* path)
{
    fprintf(stderr, "checksum: %s: %s\n", path, strerror(errno));
    return 1;
}

static int print_checksum(const char* path)
{
    /* Метаданные не нужны после проверки типа файла. */
    {
        struct stat info;
        if (stat(path, &info) != 0)
            return report_error(path);
        if (!S_ISREG(info.st_mode))
        {
            fprintf(stderr, "checksum: %s: не обычный файл\n", path);
            return 1;
        }
    }

    uint8_t checksum[CHECKSUM_SIZE];
    /* Файл не нужен коду, который печатает готовую сумму. */
    {
        FILE* file = fopen(path, "rb");
        if (file == NULL)
            return report_error(path);
        if (file_checksum(file, checksum) != 0)
        {
            int failed = report_error(path);
            fclose(file);
            return failed;
        }
        if (fclose(file) != 0)
            return report_error(path);
    }

    for (size_t i = 0; i < CHECKSUM_SIZE; ++i)
        if (printf("%02x", (unsigned int)checksum[i]) < 0)
            return report_error("stdout");
    if (printf("  %s\n", path) < 0)
        return report_error("stdout");
    return 0;
}

/* Каждая компонента пути сопоставляется через fnmatch отдельно:
 * '*' не пересекает '/', скрытые имена требуют явной точки.
 * Литералы тоже проходят через fnmatch, поэтому поддерживается экранирование. */
static int match_files(const char* directory, const char* pattern, size_t* matched)
{
    size_t length = strcspn(pattern, "/");
    char component[length + 1];
    memcpy(component, pattern, length);
    component[length] = '\0';

    DIR* entries = opendir(*directory ? directory : ".");
    if (entries == NULL)
        return report_error(*directory ? directory : ".");

    int failed = 0;
    for (;;)
    {
        struct dirent* entry;
        {
            errno = 0;
            entry = readdir(entries);
            if (entry == NULL)
            {
                if (errno != 0)
                    failed |= report_error(*directory ? directory : ".");
                break;
            }
        }
        if ((strcmp(entry->d_name, ".") == 0 || strcmp(entry->d_name, "..") == 0)
            && strcmp(component, entry->d_name) != 0)
            continue;
        if (fnmatch(component, entry->d_name, FNM_PERIOD) != 0)
            continue;

        char path[strlen(directory) + strlen(entry->d_name) + 2];
        snprintf(path, sizeof path, "%s%s%s", directory,
                 *directory && directory[strlen(directory) - 1] != '/' ? "/" : "",
                 entry->d_name);
        if (pattern[length] == '\0')
        {
            ++*matched;
            failed |= print_checksum(path);
        }
        else
        {
            /* Недиректории не могут совпасть с промежуточной компонентой. */
            struct stat info;
            if (stat(path, &info) != 0)
                failed |= report_error(path);
            else if (S_ISDIR(info.st_mode))
            {
                const char* rest = pattern + length;
                while (*rest == '/')
                    ++rest;
                if (*rest)
                    failed |= match_files(path, rest, matched);
            }
        }
    }
    if (closedir(entries) != 0)
        failed |= report_error(*directory ? directory : ".");
    return failed;
}

int main(int argc, char** argv)
{
    if (argc < 2)
    {
        fprintf(stderr, "usage: checksum <pattern>...\n");
        return 1;
    }

    int failed = 0;
    for (int i = 1; i < argc; ++i)
    {
        const char* pattern = argv[i];
        const char* directory = *pattern == '/' ? "/" : "";
        while (*pattern == '/')
            ++pattern;
        size_t matched = 0;
        failed |= match_files(directory, pattern, &matched);
        if (matched == 0)
        {
            fprintf(stderr, "checksum: %s: нет совпадений\n", argv[i]);
            failed = 1;
        }
    }
    if (fflush(stdout) != 0)
        failed |= report_error("stdout");
    return failed;
}
