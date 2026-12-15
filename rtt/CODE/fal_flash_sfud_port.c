/*
 * fal_flash_sfud_port.c
 *
 *  Created on: 2026年12月15日
 *      Author: ZhuanZ（无密码）
 */




#include <fal.h>
#include <sfud.h>
#include "sfud_port.h"

#define NOR_FLASH_DEV_NAME   "w25q64"

static sfud_flash *sfud_dev = NULL;

static int init(void);
static int read(long offset, uint8_t *buf, size_t size);
static int write(long offset, const uint8_t *buf, size_t size);
static int erase(long offset, size_t size);

/* FAL 设备描述；实际容量/擦除粒度在 init 里用 SFUD 探测结果回填 */
struct fal_flash_dev nor_flash0 =
{
    .name       = NOR_FLASH_DEV_NAME,
    .addr       = 0,
    .len        = 8 * 1024 * 1024,
    .blk_size   = 4096,
    .ops = {
        .init  = init,
        .read  = read,
        .write = write,
        .erase = erase,
    },
    .write_gran = 1,      /* 新版 FAL 单位是 bit */
};

static int init(void)
{
    sfud_dev = sfud_get_device(0);   /* 只有一片，用 index 0，避免名称不一致 */
    if (sfud_dev == NULL)
        return -1;

    nor_flash0.blk_size = sfud_dev->chip.erase_gran;
    nor_flash0.len      = sfud_dev->chip.capacity;
    return 0;
}

static int read(long offset, uint8_t *buf, size_t size)
{
    if (sfud_read(sfud_dev, nor_flash0.addr + offset, size, buf) != SFUD_SUCCESS)
        return 0;
    return size;
}

static int write(long offset, const uint8_t *buf, size_t size)
{
    if (sfud_write(sfud_dev, nor_flash0.addr + offset, size, buf) != SFUD_SUCCESS)
        return 0;
    return size;
}

static int erase(long offset, size_t size)
{
    if (sfud_erase(sfud_dev, nor_flash0.addr + offset, size) != SFUD_SUCCESS)
        return -1;
    return size;
}
