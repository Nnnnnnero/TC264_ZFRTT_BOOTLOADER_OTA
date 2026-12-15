/*
 * sfud_port.h
 *
 *  Created on: 2026年12月15日
 *      Author: ZhuanZ（无密码）
 */

#ifndef __SFUD_PORT_H__
#define __SFUD_PORT_H__

#include "headfile.h"

/* ============ W25Q64 引脚配置（按你的实际接线修改！）============ */
/* 默认挂 SPI0，引脚如下；改这里即可换 SPI 或引脚 */
#define SFUD_W25Q_SPI         SPI_0
#define SFUD_W25Q_SCK_PIN     SPI0_SCLK_P20_11
#define SFUD_W25Q_MOSI_PIN    SPI0_MOSI_P20_14
#define SFUD_W25Q_MISO_PIN    SPI0_MISO_P20_12
#define SFUD_W25Q_CS_PIN      SPI0_CS0_P20_8

#define SFUD_W25Q_BAUD        (10 * 1000 * 1000)   /* 10MHz；W25Q64 标准SPI最高约 80MHz */
#define SFUD_W25Q_SPI_MODE    0                     /* CPOL=0, CPHA=0 */
/* ================================================================= */

#endif

