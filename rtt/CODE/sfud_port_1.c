/*
 * sfud_port.c
 *
 *  Created on: 2026年12月15日
 *      Author: ZhuanZ（无密码）
 */




#include <rtthread.h>
#include <string.h>
#include "headfile.h"        /* 含 zf_spi / common / systick */
#include "sfud_port.h"

/* 合并收发缓冲：一次 Flash 命令 = 命令+地址 + 数据，在单个 CS 周期内完成 */
#define SFUD_TMP_BUF_SIZE   (1024 + 8)   /* 单次 sfud_read 超过此值请增大 */

static uint8_t sfud_tx_buf[SFUD_TMP_BUF_SIZE];
static uint8_t sfud_rx_buf[SFUD_TMP_BUF_SIZE];

typedef struct
{
    SPIN_enum    spi_n;
    SPI_PIN_enum cs_pin;
} sfud_spi_port_t;

static sfud_spi_port_t s_port =
{
    SFUD_W25Q_SPI,
    SFUD_W25Q_CS_PIN,
};

/* ---------------- 传输实现 ----------------
 * SFUD 的语义：先发 write_buf(命令+地址[+哑字节])，再与 read_buf 进行
 * write_size+read_size 字节的收发。CS 必须全程保持低，结束再拉高。
 * zf_spi 的 spi_mosi(..., continuous=1) 正好满足“全程 CS 低”。
 */
static sfud_err spi_write_read(const sfud_spi *spi,
                               const uint8_t *write_buf, size_t write_size,
                               uint8_t *read_buf, size_t read_size)
{
    sfud_spi_port_t *port = (sfud_spi_port_t *)spi->user_data;
    size_t total = write_size + read_size;

    if (total == 0)
        return SFUD_SUCCESS;
    if (total > sizeof(sfud_tx_buf))
        return SFUD_ERR_NOT_FOUND;   /* 缓冲不够，请增大 SFUD_TMP_BUF_SIZE */

    /* 合并发送：命令段 + 数据段(读操作为任意值、写操作为真实数据) */
    if (write_size) memcpy(sfud_tx_buf, write_buf, write_size);
    if (read_size)  memcpy(sfud_tx_buf + write_size, read_buf, read_size);

    spi_mosi(port->spi_n, port->cs_pin, sfud_tx_buf, sfud_rx_buf, (uint32)total, 1);

    /* 回填：收到的数据从 write_size 偏移处开始才是有效数据 */
    if (read_size)  memcpy(read_buf, sfud_rx_buf + write_size, read_size);

    return SFUD_SUCCESS;
}

/* ---------------- 总线锁 ---------------- */
static struct rt_mutex sfud_spi_mutex;
static rt_bool_t        sfud_spi_mutex_inited = RT_FALSE;

static void spi_lock(const sfud_spi *spi)
{
    (void)spi;
    if (sfud_spi_mutex_inited == RT_FALSE)
    {
        rt_mutex_init(&sfud_spi_mutex, "sfudspi", RT_IPC_FLAG_PRIO);
        sfud_spi_mutex_inited = RT_TRUE;
    }
    rt_mutex_take(&sfud_spi_mutex, RT_WAITING_FOREVER);
}

static void spi_unlock(const sfud_spi *spi)
{
    (void)spi;
    rt_mutex_release(&sfud_spi_mutex);
}

/* ---------------- 重试延时(约100us) ---------------- */
static void retry_delay_100us(void)
{
    rt_thread_mdelay(1);
}

/* ---------------- SFUD 端口初始化 ---------------- */
sfud_err sfud_spi_port_init_plus(sfud_flash *flash)
{
    sfud_err result = SFUD_SUCCESS;

    /* 单片 W25Q64，不区分 index，统一绑定 */
    flash->spi.wr        = spi_write_read;
    flash->spi.lock      = spi_lock;
    flash->spi.unlock    = spi_unlock;
    flash->spi.user_data = (void *)&s_port;
    flash->retry.delay   = retry_delay_100us;
    flash->retry.times   = 10000;

    return result;
}

/* ---------------- SPI 初始化(在 SFUD 探测前调用) ---------------- */
int sfud_spi_bus_init(void)
{
    spi_init(SFUD_W25Q_SPI, SFUD_W25Q_SCK_PIN, SFUD_W25Q_MOSI_PIN,
             SFUD_W25Q_MISO_PIN, SFUD_W25Q_CS_PIN,
             SFUD_W25Q_SPI_MODE, SFUD_W25Q_BAUD);
    return 0;
}
