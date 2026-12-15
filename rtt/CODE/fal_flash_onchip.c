/*
 * fal_flash_onchip.c
 *
 *  Created on: 2026年12月15日
 *      Author: ZhuanZ（无密码）
 */




#include <fal.h>
#include <string.h>

/* TC264 PFLASH0 基址(带缓存) 0x80000000，共 2.5MB；只读直读 */
#define ONCHIP_FLASH_BASE   0x80000000
#define ONCHIP_FLASH_SIZE   (2500 * 1024)   /* 2.5MB */

static int init(void);
static int read(long offset, uint8_t *buf, size_t size);
static int write(long offset, const uint8_t *buf, size_t size);
static int erase(long offset, size_t size);

const struct fal_flash_dev onchip_flash =
{
    .name       = "onchip_flash",
    .addr       = ONCHIP_FLASH_BASE,
    .len        = ONCHIP_FLASH_SIZE,
    .blk_size   = 16 * 1024,
    .ops = {
        .init  = init,
        .read  = read,
        .write = write,
        .erase = erase,
    },
    .write_gran = 1,      /* 新版 FAL 单位是 bit：NOR Flash 填 1 */
};

static int init(void) { return 0; }

static int read(long offset, uint8_t *buf, size_t size)
{
    memcpy(buf, (const void *)(ONCHIP_FLASH_BASE + offset), size);
    return size;
}

/* G1 再用 IfxFlash_eraseSector / IfxFlash_programPage 实现，这里先只读 */
static int write(long offset, const uint8_t *buf, size_t size)
{
    (void)offset; (void)buf; (void)size;
    return 0;   /* TODO: G1 */
}

static int erase(long offset, size_t size)
{
    (void)offset; (void)size;
    return -1;  /* TODO: G1 */
}
