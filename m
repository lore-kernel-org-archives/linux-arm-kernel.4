Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F1D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=biRVv4yu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh0Ce7qh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s1k0TIrJcWv5aM1jm632DsJqqsO2OCwrqTBJttIM1mA=; b=biRVv4yuqBttOI
	KaunUBTZcmIdngkXshAdIu9zJnqhRQhnSQPrT8ZO2bc+d7F1kJORmIeo06qy5QWVUizGluiwKsPXk
	fpNg87tUfkj/vhy2gIO8WeLCl27KNhfflvQJbWvEsrksksu+EiLfjzro1bF7jiTWkMTD8Qse5uT9r
	2x7TfsQygk9o4Gx+LpH8sBjN6ZVu2JBX7SEVY6cx+T+yr+qZ4zjn6gUGqmz2IJNdoZiF1m/2TYp1Q
	YC3Cm3qadBbLU9J5xv24NdXMuEc6JeaYcdXH4U0p5nmsEW5SSbOJm4rBT4wDQiACAtrWmd/KGVLXn
	DpQV2J4D2xfNORQBFxqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7YJ-00000001xe0-3pyy;
	Fri, 11 Dec 2026 20:49:15 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7YD-00000001xc9-0Aq2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:49:10 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so11082255e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 12:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022147; x=1797626947; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1k0TIrJcWv5aM1jm632DsJqqsO2OCwrqTBJttIM1mA=;
        b=yh0Ce7qhQCB1XMkKNqI2XOPQ4ZW9tyZ8GGdynisx3vWm7CX7Hvry2wCCnEv01Uptd8
         fHTTyaSyVtJsyMjl/8ra8LbD6bOBojhrcMsTTyvXXga5TWEHVOwGErMOuOR3T1JS+7Xk
         rlnDzJLglwZr35y6DTPvOOmt+3nafasS2pqKtXzzUn/PoWZW2wU2PLGA8vrNhvEZQoo3
         6Sf0ce3TrEuRPZ4vlVWIzAKO5GWuNUhd9R8ZxKM+D/A6BW9ahlmgGEp2p0JmYd7JO0E6
         HcKtBK9U++rX4e4BBt12LVHxt8QxQ7TyGERaHETRhzzwvpIqJg27XjiBGvPi1lcLStGl
         bGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022147; x=1797626947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1k0TIrJcWv5aM1jm632DsJqqsO2OCwrqTBJttIM1mA=;
        b=0b8xPlqZWcwJjq6kQ5L2jccOEpziNCCdxFPGPgqG5VuQtZWJytcHAvM965HfYt6cDU
         Re55hbWijP97WmpLAkdCvCX04gyMCF38QV7Ozcs1mdD8liNYyQ1HOMRq2jBX58ASQ/Ya
         6teU77U7LQo4aE6Ib4NtigPaB+QJgTn2swi4IePC4TYYoP2bJn/OnDAaIXWv1czBq6GK
         JDByHeIb8jVjvflLAIwTwbw6kbNZXdrwcDbzOiCgo1Jl4szIuplwF9bK9tff6YatTeP+
         hjp/EufmRY27lFOwq9S+n4PUIt57Snzzoaj6e0eAd3ijX0CwZ9SC8Jgc80+cYr+m58bM
         IQ2g==
X-Forwarded-Encrypted: i=1; AL+hErEQHraLC/SsHNHABOuIe5AEIV+tHkXzuyBktfDq+4S9amFcJe0SBB9wKeGHBEuBVwg7k8SfoNHaNkJOUyzYPlay@lists.infradead.org
X-Gm-Message-State: APuU4Z++QFN3CYgNDM2F/2+h8GD2m+sN60Tausol1HExW3OqjlFTyPBf
	LCWe/TSbt1wpcECuf0BIw5V1qHSEt+gLGuTJNNxZQLCDgfCkXMwLENGz
X-Gm-Gg: AZFdTZejks+AbIvJAq/FcEp6GYQJgJ5B/jBXPLYzUlxCCLFAHIZqT1ecZnFSUXp5PNW
	eZsdfJTOE56v2G111JFUbh4Wtvhch63Bu3YBIZP78zXkHa68ejw3WF+ZeixhBsvTlSml6pK/OCs
	YSBGCM2DJvSlTsrw/u+kFyqEniBrBV/j8o9z/DmY1Jw6dY/xzavTJnVnK/aKFiIJ9K/13vYT2tf
	Kjr8RLvHwhM8qLJhTJf53PBGLvMKHO0U0weKNl06f53w4Wh/wM9Thq/ZtJsyGVohNTxEClMcaB/
	B1ADTcgzCasEUjkLFAW4vtgB0Bq8TDxviQqfQCDeRwqdedPozAO/0ebDfX7SuggL0yLVonkJGkd
	kaq5/cYx+dBD5DKZBENyHDpIbCqtnRDK+qQuS9qd7uv1hnuUs/9W3xdgVrWd4RRwm8OJsnwSwR7
	A3E/0IdkhU+MBZWtCk78qFDbtJfKVIWLZY3X5Su/R8kclLSgMmSM+xxXTrr2XdZpX92c+oO4r3c
	y2PMSaeMAd/vMFP2Um/V9zyFM0X5Rr7FLnexs1JK6D0uDOyj0ieWA+WtaIpO99xxByP/2zu7ln5
	tGtvSbf+HDdufoCBty5EW1owl4apVEbj6LfLwfDge/A3+gg7mjU=
X-Received: by 2002:a05:600c:4e01:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bc290e4118mr75514105e9.33.1797022147159;
        Fri, 11 Dec 2026 12:49:07 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:06 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
Date: Fri, 11 Dec 2026 21:49:02 +0100
Message-ID: <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_124909_244307_29358E56 
X-CRM114-Status: GOOD (  35.72  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a spi-mem driver for the controller of the boot SPI flash of the
SigmaStar SSD201 and SSD202D. The file name follows the msc313 prefix
of the other drivers of this platform.

The controller has two parts:
- FSP, a command engine: it sends up to 15 bytes from a write buffer,
  then receives up to 10 bytes into a read buffer. The driver uses it
  on one line only.
- A memory-mapped window: each CPU read sends a read command with the
  window offset as address. The opcode, the address length and the
  data bus width are set in the QSPI registers.

Every op goes through FSP, split to the buffer sizes, except reads
that fit the window: one opcode line, 2 or 3 address bytes, 8 dummy
cycles and data on 1, 2 or 4 lines. Those cover the SPI NAND read from
cache ops and the SPI NOR fast read ops.

The SPI NAND core already splits page writes into random program loads
(84h), so the small FSP buffer works for writes too.

Other notes:
- The window cannot keep the chip select asserted across accesses, so
  the driver sets no_cs_assertion. The SPI NAND core then does not use
  continuous reads.
- FSP raises an interrupt when a command ends. Commands are short, so
  the driver polls the done flag instead.
- The second chip select of the controller is not used.
- Probe sets the registers the driver depends on, so it does not rely
  on the boot loader.

Tested with SPI NAND only.

Add the driver to the MStar/SigmaStar platform entry of MAINTAINERS.

The register layout comes from the vendor kernel [1] and from the
QSPI register table of the datasheet [2].

[1] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[2] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 MAINTAINERS                   |   1 +
 drivers/spi/Kconfig           |  11 +
 drivers/spi/Makefile          |   1 +
 drivers/spi/spi-msc313-qspi.c | 391 ++++++++++++++++++++++++++++++++++
 4 files changed, 404 insertions(+)
 create mode 100644 drivers/spi/spi-msc313-qspi.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 609b3f96bb69a..8c9228acbcd87 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3333,6 +3333,7 @@ F:	drivers/clk/mstar/
 F:	drivers/clocksource/timer-msc313e.c
 F:	drivers/gpio/gpio-msc313.c
 F:	drivers/rtc/rtc-msc313.c
+F:	drivers/spi/spi-msc313-qspi.c
 F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
 F:	include/dt-bindings/gpio/msc313-gpio.h
diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 045e96837d2dd..13dd5699db0e0 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -760,6 +760,17 @@ config SPI_MPC512x_PSC
 	  This enables using the Freescale MPC5121 Programmable Serial
 	  Controller in SPI master mode.
 
+config SPI_MSC313_QSPI
+	tristate "MStar/SigmaStar SPI flash controller"
+	depends on ARCH_MSTARV7 || COMPILE_TEST
+	depends on SPI_MEM
+	help
+	  This enables the controller of the boot SPI flash of the SigmaStar
+	  SSD201 and SSD202D SoCs.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called spi-msc313-qspi.
+
 config SPI_MT65XX
 	tristate "MediaTek SPI controller"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/spi/Makefile b/drivers/spi/Makefile
index 3af58eaa391a3..6168a3bc2735b 100644
--- a/drivers/spi/Makefile
+++ b/drivers/spi/Makefile
@@ -96,6 +96,7 @@ obj-$(CONFIG_SPI_MICROCHIP_CORE_SPI)	+= spi-microchip-core-spi.o
 obj-$(CONFIG_SPI_MPC512x_PSC)		+= spi-mpc512x-psc.o
 obj-$(CONFIG_SPI_MPC52xx_PSC)		+= spi-mpc52xx-psc.o
 obj-$(CONFIG_SPI_MPC52xx)		+= spi-mpc52xx.o
+obj-$(CONFIG_SPI_MSC313_QSPI)		+= spi-msc313-qspi.o
 obj-$(CONFIG_SPI_MT65XX)                += spi-mt65xx.o
 obj-$(CONFIG_SPI_MT7621)		+= spi-mt7621.o
 obj-$(CONFIG_SPI_MTK_NOR)		+= spi-mtk-nor.o
diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
new file mode 100644
index 0000000000000..57f9297e2b9c6
--- /dev/null
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -0,0 +1,391 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MStar/SigmaStar SPI flash controller (QSPI)
+ *
+ * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+ *
+ * The controller has two parts:
+ * - FSP, a small command engine: up to 15 bytes are sent from a write
+ *   buffer, then up to 10 bytes are received into a read buffer. The
+ *   driver uses it on one line only.
+ * - A memory-mapped window: a CPU read from the window sends a read
+ *   command with the window offset as address and returns the data.
+ *   The opcode, the address length and the data bus width are set in
+ *   the QSPI registers.
+ *
+ * All registers are 16 bits wide, at a 4-byte stride.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/minmax.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/spi/spi.h>
+#include <linux/spi/spi-mem.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#define MSC313_REG(n)			((n) * 4)
+
+/* FSP registers */
+#define FSP_WBUF(n)			MSC313_REG(0x60 + (n))
+#define FSP_WBUF2(n)			MSC313_REG(0x70 + (n))
+#define FSP_RBUF(n)			MSC313_REG(0x65 + (n))
+#define FSP_WSIZE			MSC313_REG(0x6a)
+#define FSP_RSIZE			MSC313_REG(0x6b)
+#define FSP_CTRL			MSC313_REG(0x6c)
+#define   FSP_CTRL_EN			BIT(0)
+#define   FSP_CTRL_NRESET		BIT(1)
+#define FSP_TRIGGER			MSC313_REG(0x6d)
+#define   FSP_TRIGGER_GO		BIT(0)
+#define FSP_DONE			MSC313_REG(0x6e)
+#define   FSP_DONE_FLAG			BIT(0)
+#define FSP_CLEAR			MSC313_REG(0x6f)
+#define   FSP_CLEAR_DONE		BIT(0)
+#define FSP_QUAD			MSC313_REG(0x75)
+
+/* The first 10 write buffer bytes are at FSP_WBUF, the others at FSP_WBUF2 */
+#define FSP_WBUF_LEN			10
+/* FSP_WSIZE and FSP_RSIZE are 4-bit fields */
+#define FSP_WRITE_MAX			15
+#define FSP_READ_MAX			10
+
+/* QSPI registers */
+#define QSPI_REG(n)			(0x200 + MSC313_REG(n))
+#define QSPI_SW_MODE			QSPI_REG(0x0a)
+#define   QSPI_SW_MODE_CS_EN		BIT(0)
+#define QSPI_CMD_111			QSPI_REG(0x50)
+#define   QSPI_CMD_111_FAST		GENMASK(15, 8)
+#define QSPI_CMD_112			QSPI_REG(0x51)
+#define   QSPI_CMD_112_OP		GENMASK(7, 0)
+#define QSPI_CMD_114			QSPI_REG(0x52)
+#define   QSPI_CMD_114_OP		GENMASK(7, 0)
+#define QSPI_CFG			QSPI_REG(0x70)
+#define   QSPI_CFG_4BYTE		BIT(11)
+#define QSPI_MODE_SEL			QSPI_REG(0x72)
+#define   QSPI_MODE_111_FAST		0x1
+#define   QSPI_MODE_112			0x2
+#define   QSPI_MODE_114			0xa
+#define QSPI_FUNC			QSPI_REG(0x7d)
+#define   QSPI_FUNC_USER_CMD		BIT(3)
+#define   QSPI_FUNC_ADDR_2BYTE		BIT(11)
+#define QSPI_ENDIAN			QSPI_REG(0x7f)
+
+#define MSC313_QSPI_TIMEOUT_US		10000
+
+struct msc313_qspi {
+	void __iomem *base;
+	void __iomem *window;
+	resource_size_t window_size;
+	struct clk *clk;
+	unsigned int freq;
+};
+
+static void msc313_qspi_fsp_set_wbuf(struct msc313_qspi *qspi,
+				     const u8 *buf, unsigned int len)
+{
+	unsigned int i;
+	u16 val;
+
+	for (i = 0; i < len; i += 2) {
+		val = buf[i];
+		if (i + 1 < len)
+			val |= buf[i + 1] << 8;
+
+		if (i < FSP_WBUF_LEN)
+			writew(val, qspi->base + FSP_WBUF(i / 2));
+		else
+			writew(val, qspi->base + FSP_WBUF2((i - FSP_WBUF_LEN) / 2));
+	}
+}
+
+static void msc313_qspi_fsp_get_rbuf(struct msc313_qspi *qspi,
+				     u8 *buf, unsigned int len)
+{
+	unsigned int i;
+	u16 val = 0;
+
+	for (i = 0; i < len; i++) {
+		if (!(i & 1))
+			val = readw(qspi->base + FSP_RBUF(i / 2));
+		buf[i] = val >> (8 * (i & 1));
+	}
+}
+
+static unsigned int msc313_qspi_hdr_len(const struct spi_mem_op *op)
+{
+	return op->cmd.nbytes + op->addr.nbytes + op->dummy.nbytes;
+}
+
+static int msc313_qspi_fsp_exec(struct msc313_qspi *qspi,
+				const struct spi_mem_op *op)
+{
+	unsigned int hdr = msc313_qspi_hdr_len(op);
+	unsigned int wlen = hdr, rlen = 0;
+	u8 buf[FSP_WRITE_MAX] = { };
+	unsigned int i;
+	u16 val;
+	int ret;
+
+	buf[0] = op->cmd.opcode;
+	for (i = 0; i < op->addr.nbytes; i++)
+		buf[1 + i] = op->addr.val >> (8 * (op->addr.nbytes - i - 1));
+	/* Dummy bytes are sent as 0x00 */
+
+	if (op->data.dir == SPI_MEM_DATA_OUT) {
+		memcpy(&buf[hdr], op->data.buf.out, op->data.nbytes);
+		wlen += op->data.nbytes;
+	} else if (op->data.dir == SPI_MEM_DATA_IN) {
+		rlen = op->data.nbytes;
+	}
+
+	msc313_qspi_fsp_set_wbuf(qspi, buf, wlen);
+	writew(wlen, qspi->base + FSP_WSIZE);
+	writew(rlen, qspi->base + FSP_RSIZE);
+	writew(FSP_TRIGGER_GO, qspi->base + FSP_TRIGGER);
+
+	ret = readw_poll_timeout(qspi->base + FSP_DONE, val,
+				 val & FSP_DONE_FLAG, 0,
+				 MSC313_QSPI_TIMEOUT_US);
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
+	if (ret)
+		return ret;
+
+	if (rlen)
+		msc313_qspi_fsp_get_rbuf(qspi, op->data.buf.in, rlen);
+
+	return 0;
+}
+
+/* The window offset is the flash address: it cannot go past either */
+static u64 msc313_qspi_window_end(struct msc313_qspi *qspi,
+				  const struct spi_mem_op *op)
+{
+	return min_t(u64, qspi->window_size, BIT_ULL(8 * op->addr.nbytes));
+}
+
+/*
+ * The window reads with an opcode set by software, 2 or 3 address bytes
+ * on one line, 8 dummy cycles on one line, and data on 1, 2 or 4 lines.
+ * Each CPU access sends a new command, so a read cannot rely on the chip
+ * select staying asserted.
+ */
+static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
+				     const struct spi_mem_op *op)
+{
+	if (op->data.dir != SPI_MEM_DATA_IN || !op->data.nbytes)
+		return false;
+
+	if (op->addr.nbytes != 2 && op->addr.nbytes != 3)
+		return false;
+
+	if (op->addr.val >= msc313_qspi_window_end(qspi, op))
+		return false;
+
+	return op->dummy.nbytes == 1;
+}
+
+static void msc313_qspi_update_bits(struct msc313_qspi *qspi,
+				    unsigned int reg, u16 mask, u16 val)
+{
+	writew((readw(qspi->base + reg) & ~mask) | val, qspi->base + reg);
+}
+
+static void msc313_qspi_window_read(struct msc313_qspi *qspi,
+				    const struct spi_mem_op *op)
+{
+	u16 func = QSPI_FUNC_USER_CMD;
+	u16 mode;
+
+	if (op->addr.nbytes == 2)
+		func |= QSPI_FUNC_ADDR_2BYTE;
+
+	switch (op->data.buswidth) {
+	case 4:
+		msc313_qspi_update_bits(qspi, QSPI_CMD_114, QSPI_CMD_114_OP,
+					FIELD_PREP(QSPI_CMD_114_OP, op->cmd.opcode));
+		mode = QSPI_MODE_114;
+		break;
+	case 2:
+		msc313_qspi_update_bits(qspi, QSPI_CMD_112, QSPI_CMD_112_OP,
+					FIELD_PREP(QSPI_CMD_112_OP, op->cmd.opcode));
+		mode = QSPI_MODE_112;
+		break;
+	default:
+		msc313_qspi_update_bits(qspi, QSPI_CMD_111, QSPI_CMD_111_FAST,
+					FIELD_PREP(QSPI_CMD_111_FAST, op->cmd.opcode));
+		mode = QSPI_MODE_111_FAST;
+		break;
+	}
+
+	writew(func, qspi->base + QSPI_FUNC);
+	writew(mode, qspi->base + QSPI_MODE_SEL);
+
+	memcpy_fromio(op->data.buf.in, qspi->window + op->addr.val,
+		      op->data.nbytes);
+}
+
+static bool msc313_qspi_supports_op(struct spi_mem *mem,
+				    const struct spi_mem_op *op)
+{
+	struct msc313_qspi *qspi = spi_controller_get_devdata(mem->spi->controller);
+	unsigned int hdr = msc313_qspi_hdr_len(op);
+
+	/* Only data in can be on more than one line (see mode_bits) */
+	if (!spi_mem_default_supports_op(mem, op))
+		return false;
+
+	if (msc313_qspi_is_window_op(qspi, op))
+		return op->addr.val + op->data.nbytes <=
+		       msc313_qspi_window_end(qspi, op);
+
+	if (op->data.nbytes && op->data.buswidth != 1)
+		return false;
+
+	if (op->data.dir == SPI_MEM_DATA_OUT)
+		return hdr + op->data.nbytes <= FSP_WRITE_MAX;
+
+	if (op->data.dir == SPI_MEM_DATA_IN && op->data.nbytes > FSP_READ_MAX)
+		return false;
+
+	return hdr <= FSP_WRITE_MAX;
+}
+
+static int msc313_qspi_adjust_op_size(struct spi_mem *mem,
+				      struct spi_mem_op *op)
+{
+	struct msc313_qspi *qspi = spi_controller_get_devdata(mem->spi->controller);
+	unsigned int hdr = msc313_qspi_hdr_len(op);
+
+	if (msc313_qspi_is_window_op(qspi, op)) {
+		op->data.nbytes = min_t(u64, op->data.nbytes,
+					msc313_qspi_window_end(qspi, op) -
+					op->addr.val);
+		return 0;
+	}
+
+	if (hdr > FSP_WRITE_MAX ||
+	    (op->data.dir == SPI_MEM_DATA_OUT && hdr == FSP_WRITE_MAX))
+		return -EOPNOTSUPP;
+
+	if (op->data.dir == SPI_MEM_DATA_OUT)
+		op->data.nbytes = min(op->data.nbytes, FSP_WRITE_MAX - hdr);
+	else if (op->data.dir == SPI_MEM_DATA_IN)
+		op->data.nbytes = min(op->data.nbytes, FSP_READ_MAX);
+
+	return 0;
+}
+
+static int msc313_qspi_exec_op(struct spi_mem *mem,
+			       const struct spi_mem_op *op)
+{
+	struct msc313_qspi *qspi = spi_controller_get_devdata(mem->spi->controller);
+	int ret;
+
+	if (op->max_freq && op->max_freq != qspi->freq) {
+		ret = clk_set_rate(qspi->clk, op->max_freq);
+		if (ret)
+			return ret;
+		qspi->freq = op->max_freq;
+	}
+
+	if (msc313_qspi_is_window_op(qspi, op)) {
+		msc313_qspi_window_read(qspi, op);
+		return 0;
+	}
+
+	return msc313_qspi_fsp_exec(qspi, op);
+}
+
+static const struct spi_controller_mem_ops msc313_qspi_mem_ops = {
+	.adjust_op_size = msc313_qspi_adjust_op_size,
+	.supports_op = msc313_qspi_supports_op,
+	.exec_op = msc313_qspi_exec_op,
+};
+
+static const struct spi_controller_mem_caps msc313_qspi_mem_caps = {
+	.per_op_freq = true,
+	.no_cs_assertion = true,
+};
+
+/* Do not depend on what the boot loader left in the registers */
+static void msc313_qspi_hw_init(struct msc313_qspi *qspi)
+{
+	/* FSP on one line, with no command done pending */
+	writew(FSP_CTRL_EN | FSP_CTRL_NRESET, qspi->base + FSP_CTRL);
+	writew(0, qspi->base + FSP_QUAD);
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
+
+	/* Hardware chip select, 3-byte window addresses, CPU byte order */
+	msc313_qspi_update_bits(qspi, QSPI_SW_MODE, QSPI_SW_MODE_CS_EN, 0);
+	msc313_qspi_update_bits(qspi, QSPI_CFG, QSPI_CFG_4BYTE, 0);
+	writew(0, qspi->base + QSPI_ENDIAN);
+}
+
+static int msc313_qspi_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct spi_controller *ctlr;
+	struct msc313_qspi *qspi;
+	struct resource *res;
+	struct clk *mmap_clk;
+
+	ctlr = devm_spi_alloc_host(dev, sizeof(*qspi));
+	if (!ctlr)
+		return -ENOMEM;
+
+	qspi = spi_controller_get_devdata(ctlr);
+
+	qspi->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(qspi->base))
+		return PTR_ERR(qspi->base);
+
+	qspi->window = devm_platform_get_and_ioremap_resource(pdev, 1, &res);
+	if (IS_ERR(qspi->window))
+		return PTR_ERR(qspi->window);
+	qspi->window_size = resource_size(res);
+
+	qspi->clk = devm_clk_get_enabled(dev, "spi");
+	if (IS_ERR(qspi->clk))
+		return dev_err_probe(dev, PTR_ERR(qspi->clk),
+				     "failed to get the spi clock\n");
+
+	/* A window read hangs the bus when this clock is off */
+	mmap_clk = devm_clk_get_enabled(dev, "mmap");
+	if (IS_ERR(mmap_clk))
+		return dev_err_probe(dev, PTR_ERR(mmap_clk),
+				     "failed to get the mmap clock\n");
+
+	msc313_qspi_hw_init(qspi);
+
+	ctlr->num_chipselect = 1;
+	ctlr->mem_ops = &msc313_qspi_mem_ops;
+	ctlr->mem_caps = &msc313_qspi_mem_caps;
+	ctlr->mode_bits = SPI_RX_DUAL | SPI_RX_QUAD;
+
+	return devm_spi_register_controller(dev, ctlr);
+}
+
+static const struct of_device_id msc313_qspi_of_match[] = {
+	{ .compatible = "sstar,ssd20xd-qspi" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, msc313_qspi_of_match);
+
+static struct platform_driver msc313_qspi_driver = {
+	.probe = msc313_qspi_probe,
+	.driver = {
+		.name = "msc313-qspi",
+		.of_match_table = msc313_qspi_of_match,
+	},
+};
+module_platform_driver(msc313_qspi_driver);
+
+MODULE_AUTHOR("Angelo Compagnucci <angelo.compagnucci@gmail.com>");
+MODULE_DESCRIPTION("MStar/SigmaStar SPI flash controller driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0


