#ifndef _FAL_CFG_H_
#define _FAL_CFG_H_

#include <rtconfig.h>
#include <board.h>
#include "headfile.h"
#undef  FAL_PART_HAS_TABLE_CFG
#define FAL_PART_HAS_TABLE_CFG          /* 使用本文件里的静态分区表 */

/* ===================== Flash device Configuration ========================= */
extern struct fal_flash_dev nor_flash0;   /* 片内 PFLASH */
extern const struct fal_flash_dev onchip_flash;     /* 片外 W25Q64 */

#define FAL_FLASH_DEV_TABLE      \
{                                \
    &nor_flash0,                 \
    &onchip_flash,               \
}

/* ====================== Partition Configuration ========================== */
#ifdef FAL_PART_HAS_TABLE_CFG
#define FAL_PART_TABLE                                                                       \
{                                                                                            \
    {FAL_PART_MAGIC_WORD, "bootloader",  "onchip_flash", 0,                256 * 1024, 0},   \
    {FAL_PART_MAGIC_WORD, "application", "onchip_flash", 256 * 1024,       512 * 1024, 0},   \
    {FAL_PART_MAGIC_WORD, "download",    "w25q64",       0,              2 * 1024 * 1024, 0}, \
    {FAL_PART_MAGIC_WORD, "factory",     "w25q64",       2 * 1024 * 1024, 2 * 1024 * 1024, 0}, \
    {FAL_PART_MAGIC_WORD, "kv",          "w25q64",       4 * 1024 * 1024, 1 * 1024 * 1024, 0}, \
}
#endif /* FAL_PART_HAS_TABLE_CFG */

#endif /* _FAL_CFG_H_ */
