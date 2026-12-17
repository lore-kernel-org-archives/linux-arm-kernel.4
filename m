Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACA0606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 00:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qe1gekxE;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rq94dujP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JkSSLUhPlrOzFLOulAyYBwvTh1UN8no0EvQJJ0laiXo=; b=qe1gekxEZTcIs/
	DGYDqIeNOJxalRAuyJ+elJEDgJ0vAqzQDC1fx62Y/FOZdOeNIQ+zCwkRXP3UtCV7cTrQ4rKny8mTK
	DhiaILCi4aiVp+1rDopc6TmX2TaoMwoauPRqEk5vzFmS/tq1J1kyP9JZ1eeqW6hUf0mGbMjLiAyhw
	s8SjIgD8s9y48aZ9zIZK8hSa9GL3PV1qYvm32IuvPV48Mn1hUmSlQ+9hM9pYWRtPOMM+Jg2bLZi8n
	ClaJJYTfucUxNnDNZfRgT8d96dH5qU0e7SHTkiQwdU/GEwgtGZ0GYdpcoDqU9TVmlrJXvQmZqc7ax
	2+4KtjJRO3JU1lE4K/9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3G-00000000c20-1Z2a;
	Thu, 17 Dec 2026 22:34:20 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3B-00000000bwz-0TIU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:15 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c55ae474103so184358866b.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546851; x=1798151651; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkSSLUhPlrOzFLOulAyYBwvTh1UN8no0EvQJJ0laiXo=;
        b=rq94dujP6THOYbSTM6FpjxvJ5hTG9739QW5k+FfARHoQ8I8fiWkw1Q4muBS2D0hy0+
         QddeOK4qMKvBS5Og+hmfOjQL+XZdxGOc20WdEUJ9rizKNyWyDUxiC3ZdElxZGKiwAgp/
         Yj5/fkDmkB184fgthC0wQvNB/HQEGbm077itVzCxaJYsrpCjmzMno/xEWX9iKqZYiThz
         bNXg0egDKOP+asBq/hZvM+ltZaUu3thrsS+eywl8viaAyIrNRd6M6YB/RIbr+qTEX9aV
         WwhqldKxxOv9PAiZGEc0vs/I4UjQPX+/5ull4Fw1p6qrw2l7ObpjyRcQC74KQzusmChW
         7ldw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546851; x=1798151651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkSSLUhPlrOzFLOulAyYBwvTh1UN8no0EvQJJ0laiXo=;
        b=PaiHnfZxLrEvrXuz9pl60tXoHLdLphNGHrQav12DOgVOLqyOW18pYEtGKcjV5dG8ep
         1zHlTgAMYkDe3llAI/H0hqaEmlTVokLwmXXB6pBEo62gs5Fo1rplGnVh/s4UPcq3Y25o
         Jyz3iTgVY4UheUJUhHIaRUiGOixuhYgiG1e0F444lCcWDiMgYPdJD2P7hLNs7Iurrpzs
         ABm3UjPROR06FcxO5OzB7u9OUxbE1i+0trWHW2MawFunwfyvcyOE6qfha5DydKOfawAW
         oml+FrsiHn6eYw5Eu0x4X3IBaUHxD5f8C7S5HQUM4IhjBrv1lw17Or435KduXVMFA0ty
         AP/Q==
X-Forwarded-Encrypted: i=1; AL+hErGQJMxjp1f36onjcH3f3DP6gzA6gwlk9Rw8/nX5ASfAYu6Y6tdvLA5YFvUNzY+LWnomdmpwCwHc0vjpX9ATuot9@lists.infradead.org
X-Gm-Message-State: AB4q+uFqJOqe8gMdNzX6an+buzSzy4M9LAkI5u5ez9pTYqlDmowu7ayr
	fNFCntY6nh2dn1xm/p4iEtrwqCNdieD+BIVD+VGRx6ylA2vkwLPs3/gzys0jH3L6UYY=
X-Gm-Gg: AZFdTZcxRf0mUmrL+SiimqlU7wXfa0zHIdHGOatxpXgoAqcUDisjtOHKRgycbLv9iUr
	IS8jeUxa38dHx019Zf22aN39UzhSrl0t4CNDuVjAGzH91aWVDyfwCWZzslqQbTrIvNlxItwwfwh
	4GbYC95JcKUUlplSBfaz5TYm2FWu4NY1vvnTF3VmhKpedFtnTgSnxFQV9R2Uu9gf8jUmkBFRy7w
	BMd3p73Fo0YSr4zuppgc+1uUH/vyr5HKvHJlDNRq601qGkeNwyRbECj+poY3bpYoQFqC/FF5q8E
	m55dOdUoewBaAZshsg/PHFXF9CmRs3WPnpwEtNWWy16mfPF9NnxJKomBI9CPAVKgMDTtLm7ojom
	ZrbDjEalnS7iQStcveXlH26X1rJiVWKRmDJamaTPWppu/fAn3JwGHgW2iHI0qqmo1VpirRjOGSi
	/aCceuXqm426HXMETVBZaMRQKqjCzcIX5mx6l0KHb5VjaxjtkdhPW+kX7FuJFABtgph39q9bcBO
	zPoxNTnl3a113Q25L093I/F37I58OMgFOhOUjXlC7Fzu7dKLnRUOGxzO5HJ+hTsItnZj70t9Lbm
	E6vP81dzfWBhU1d0aRJClGsQNA4iUdS7581K5uBPvoH05Qp3uOm0BzPzmnxlw8IYvs2kkEB4bcG
	ZGzfaJ+qnfy6TNkTtXRKDnvWR2HfaFziTlOY+ua0=
X-Received: by 2002:a17:907:c64a:10b0:c56:c2ac:cd26 with SMTP id a640c23a62f3a-c56c2accfc1mr292466b.30.1797546851375;
        Thu, 17 Dec 2026 14:34:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:11 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:07 +0000
Subject: [PATCH v2 06/18] iio: adc: add Samsung S2MPG10 power meter driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-6-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143414_053721_475DA3E2 
X-CRM114-Status: GOOD (  21.51  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an initial IIO driver for the Samsung S2MPG10 PMIC power meter.

This initial version supports single-shot power and current readings
for all S2MPG10 buck converter and LDO outputs, as well as the battery
voltage (VBAT), using slot 0 and stopping the meter while idle.
Optional devicetree channel nodes can override rail labels, and
fwnode_xlate exposes the channels to in-kernel consumers such as
iio-hwmon.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 MAINTAINERS                     |   1 +
 drivers/iio/adc/Kconfig         |  11 +
 drivers/iio/adc/Makefile        |   1 +
 drivers/iio/adc/s2mpg10-meter.c | 619 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 632 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 4bd92938e87e..f212ee7a98f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25499,6 +25499,7 @@ F:	Documentation/devicetree/bindings/mfd/samsung,s5m*.yaml
 F:	Documentation/devicetree/bindings/regulator/samsung,s2m*.yaml
 F:	Documentation/devicetree/bindings/regulator/samsung,s5m*.yaml
 F:	drivers/clk/clk-s2mps11.c
+F:	drivers/iio/adc/s2mpg10-meter.c
 F:	drivers/mfd/sec*.[ch]
 F:	drivers/regulator/s2*.c
 F:	drivers/regulator/s5m*.c
diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 560f7c16d84f..3aec7bf9c8e6 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1668,6 +1668,17 @@ config RZT2H_ADC
 	  To compile this driver as a module, choose M here: the
 	  module will be called rzt2h_adc.
 
+config S2MPG10_METER
+	tristate "Samsung S2MPG10 PMIC power meter"
+	depends on MFD_SEC_CORE || COMPILE_TEST
+	help
+	  Say yes here to build support for the power meter of the Samsung
+	  S2MPG10 PMIC. It measures the current and power of the PMIC's
+	  regulator outputs and of external rails.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called s2mpg10-meter.
+
 config SC27XX_ADC
 	tristate "Spreadtrum SC27xx series PMICs ADC"
 	depends on MFD_SC27XX_PMIC || COMPILE_TEST
diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
index 341b78eff65c..1546af2cdddc 100644
--- a/drivers/iio/adc/Makefile
+++ b/drivers/iio/adc/Makefile
@@ -140,6 +140,7 @@ obj-$(CONFIG_ROCKCHIP_SARADC) += rockchip_saradc.o
 obj-$(CONFIG_RZG2L_ADC) += rzg2l_adc.o
 obj-$(CONFIG_RZN1_ADC) += rzn1-adc.o
 obj-$(CONFIG_RZT2H_ADC) += rzt2h_adc.o
+obj-$(CONFIG_S2MPG10_METER) += s2mpg10-meter.o
 obj-$(CONFIG_SC27XX_ADC) += sc27xx_adc.o
 obj-$(CONFIG_SD_ADC_MODULATOR) += sd_adc_modulator.o
 obj-$(CONFIG_SOPHGO_CV1800B_ADC) += sophgo-cv1800b-adc.o
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
new file mode 100644
index 000000000000..43454ad430ed
--- /dev/null
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -0,0 +1,619 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright 2015 Samsung Electronics Co., Ltd
+ * Copyright 2020 Google LLC
+ * Copyright 2026 Linaro Ltd.
+ * Author: André Draszik <andre.draszik@linaro.org>
+ *
+ * Samsung S2MPG10 PMIC power meter driver
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/build_bug.h>
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/device-id/of.h>
+#include <linux/errno.h>
+#include <linux/lockdep.h>
+#include <linux/math64.h>
+#include <linux/mfd/samsung/s2mpg10.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
+#include <linux/types.h>
+#include <linux/unaligned.h>
+#include <linux/units.h>
+
+#include <asm/byteorder.h>
+
+#include <linux/iio/iio.h>
+
+#include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
+
+/* METER_CTRL1 */
+#define S2MPG10_METER_CTRL1_INT_SAMP_RATE	GENMASK(4, 2)
+#define S2MPG10_METER_CTRL1_METER_EN		BIT(0)
+
+#define S2MPG10_METER_LPF_C0_BYPASS		0x80
+
+#define S2MPG10_METER_NUM_SLOTS			8
+#define S2MPG10_METER_LPF_BYTES			3
+#define S2MPG10_METER_LPF_MASK			GENMASK(20, 0)
+
+/* Hardware MUXSEL register values */
+#define S2MPG10_METER_MUXSEL_BUCK_FIRST		0x01
+#define S2MPG10_METER_MUXSEL_BUCK_LAST		0x0d
+#define S2MPG10_METER_MUXSEL_VBAT		0x1f
+
+#define S2MPG10_METER_MAX_VOLTS			1
+
+#define S2MPG10_METER_INT_RATE_DEFAULT		3	/* 62.5 Hz */
+#define S2MPG10_METER_INT_SETTLE_PERIODS	2UL
+#define S2MPG10_METER_INT_SETTLE_DEFAULT_US \
+	(S2MPG10_METER_INT_SETTLE_PERIODS * 16000UL)	/* 16 ms @ 62.5 Hz */
+
+#define S2MPG10_METER_ADC_MAX			4095
+#define S2MPG10_METER_VBUS_FS_UV		5400000
+
+/*
+ * Voltage inputs report the ADC code when their slot is in current mode. In
+ * power mode, VSEN_P inputs read zero, while VBAT reads the same code. The
+ * datasheet gives a VSENP resolution of 5.4 V / 4095 and no VBAT LSB; VBAT
+ * uses the VSENP LSB here.
+ */
+#define S2MPG10_METER_VOLTAGE_FS_MV		(S2MPG10_METER_VBUS_FS_UV / MILLI)
+
+struct s2mpg10_meter_input {
+	u8 id;
+	u8 muxsel;
+	const char *name;
+	u32 current_lsb_pa;
+	u32 power_lsb_pw;
+};
+
+struct s2mpg10_meter_rail {
+	const char *label;
+	u64 current_lsb_pa;
+	u64 power_lsb_pw;
+	u8 id;
+	u8 muxsel;
+};
+
+struct s2mpg10_meter_volt {
+	const char *label;
+	u8 muxsel;
+	u8 channel;
+};
+
+struct s2mpg10_meter_slot {
+	u8 muxsel;
+	bool lpf_current;
+};
+
+struct s2mpg10_meter {
+	struct device *dev;
+	struct regmap *regmap;
+	struct s2mpg10_meter_rail *rails;
+	unsigned int num_rails;
+	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
+	unsigned int num_volts;
+	/* Protects hardware register sequences and @shutdown */
+	struct mutex lock;
+	bool shutdown;
+};
+
+#define S2MPG10_METER_CMS_BUCK \
+	.current_lsb_pa = 976800977, .power_lsb_pw = 6105006
+#define S2MPG10_METER_CMD_BUCK \
+	.current_lsb_pa = 1953601954, .power_lsb_pw = 12210012
+#define S2MPG10_METER_CMT_BUCK \
+	.current_lsb_pa = 2930402930U, .power_lsb_pw = 18315018
+#define S2MPG10_METER_150MA_DVS_NLDO \
+	.current_lsb_pa = 36630037, .power_lsb_pw = 228938
+#define S2MPG10_METER_150MA_NLDO \
+	.current_lsb_pa = 36630037, .power_lsb_pw = 457875
+#define S2MPG10_METER_150MA_PLDO \
+	.current_lsb_pa = 36630037, .power_lsb_pw = 915751
+#define S2MPG10_METER_300MA_NLDO \
+	.current_lsb_pa = 73260073, .power_lsb_pw = 915751
+#define S2MPG10_METER_300MA_PLDO \
+	.current_lsb_pa = 73260073, .power_lsb_pw = 1831502
+#define S2MPG10_METER_450MA_DVS_NLDO \
+	.current_lsb_pa = 109890110, .power_lsb_pw = 686813
+#define S2MPG10_METER_800MA_DVS_NLDO \
+	.current_lsb_pa = 195360195, .power_lsb_pw = 1221001
+#define S2MPG10_METER_800MA_NLDO \
+	.current_lsb_pa = 195360195, .power_lsb_pw = 2442002
+#define S2MPG10_METER_800MA_PLDO \
+	.current_lsb_pa = 195360195, .power_lsb_pw = 4884005
+
+#define S2MPG10_METER_INPUT(_id, _mux, _name, _res) \
+	{ .id = S2MPG10_METER_##_id, .muxsel = _mux, .name = _name, _res }
+
+static const struct s2mpg10_meter_input s2mpg10_meter_inputs[] = {
+	S2MPG10_METER_INPUT(BUCK1, 0x01, "buck1m", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK2, 0x02, "buck2m", S2MPG10_METER_CMT_BUCK),
+	S2MPG10_METER_INPUT(BUCK3, 0x03, "buck3m", S2MPG10_METER_CMD_BUCK),
+	S2MPG10_METER_INPUT(BUCK4, 0x04, "buck4m", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK5, 0x05, "buck5m", S2MPG10_METER_CMT_BUCK),
+	S2MPG10_METER_INPUT(BUCK6, 0x06, "buck6m", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK7, 0x07, "buck7m", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK8, 0x08, "buck8m", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK9, 0x09, "buck9m", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK10, 0x0a, "buck10m", S2MPG10_METER_CMT_BUCK),
+	S2MPG10_METER_INPUT(LDO1, 0x21, "ldo1m", S2MPG10_METER_150MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO2, 0x22, "ldo2m", S2MPG10_METER_800MA_PLDO),
+	S2MPG10_METER_INPUT(LDO3, 0x23, "ldo3m", S2MPG10_METER_800MA_NLDO),
+	S2MPG10_METER_INPUT(LDO4, 0x24, "ldo4m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO5, 0x25, "ldo5m", S2MPG10_METER_150MA_NLDO),
+	S2MPG10_METER_INPUT(LDO6, 0x26, "ldo6m", S2MPG10_METER_150MA_NLDO),
+	S2MPG10_METER_INPUT(LDO7, 0x27, "ldo7m", S2MPG10_METER_450MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO8, 0x28, "ldo8m", S2MPG10_METER_300MA_NLDO),
+	S2MPG10_METER_INPUT(LDO9, 0x29, "ldo9m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO10, 0x2a, "ldo10m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO11, 0x2b, "ldo11m", S2MPG10_METER_150MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO12, 0x2c, "ldo12m", S2MPG10_METER_800MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO13, 0x2d, "ldo13m", S2MPG10_METER_800MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO14, 0x2e, "ldo14m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO15, 0x2f, "ldo15m", S2MPG10_METER_800MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO16, 0x30, "ldo16m", S2MPG10_METER_800MA_NLDO),
+	S2MPG10_METER_INPUT(LDO17, 0x31, "ldo17m", S2MPG10_METER_800MA_NLDO),
+	S2MPG10_METER_INPUT(LDO18, 0x32, "ldo18m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO19, 0x33, "ldo19m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO20, 0x34, "ldo20m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO21, 0x35, "ldo21m", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO22, 0x36, "ldo22m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO23, 0x37, "ldo23m", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO24, 0x38, "ldo24m", S2MPG10_METER_150MA_NLDO),
+	S2MPG10_METER_INPUT(LDO25, 0x39, "ldo25m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO26, 0x3a, "ldo26m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO27, 0x3b, "ldo27m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO28, 0x3c, "ldo28m", S2MPG10_METER_300MA_NLDO),
+	S2MPG10_METER_INPUT(LDO29, 0x3d, "ldo29m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO30, 0x3e, "ldo30m", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO31, 0x3f, "ldo31m", S2MPG10_METER_300MA_PLDO),
+};
+
+/* s2mpg10_meter_parse_dt() tracks the inputs in a u64 */
+static_assert(ARRAY_SIZE(s2mpg10_meter_inputs) <= 64);
+
+static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
+{
+	static const u8 zero[2];
+	int ret, r;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL1,
+				S2MPG10_METER_CTRL1_METER_EN);
+	r = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1, zero,
+			      sizeof(zero));
+
+	return ret ?: r;
+}
+
+static int s2mpg10_meter_start(struct s2mpg10_meter *st,
+			       const struct s2mpg10_meter_slot *slots,
+			       unsigned int num_slots)
+{
+	u8 mux[S2MPG10_METER_NUM_SLOTS] = { };
+	unsigned int ctrl1;
+	__le16 bucken_le;
+	u8 lpf_mode = 0;
+	u16 bucken = 0;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	for (unsigned int s = 0; s < num_slots; s++) {
+		u8 muxsel = slots[s].muxsel;
+
+		mux[s] = muxsel;
+		if (slots[s].lpf_current)
+			lpf_mode |= BIT(s);
+
+		if (muxsel >= S2MPG10_METER_MUXSEL_BUCK_FIRST &&
+		    muxsel <= S2MPG10_METER_MUXSEL_BUCK_LAST)
+			bucken |= BIT(muxsel - S2MPG10_METER_MUXSEL_BUCK_FIRST);
+	}
+
+	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_MUXSEL0, mux,
+				sizeof(mux));
+	if (ret)
+		goto err_stop;
+
+	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL4, lpf_mode);
+	if (ret)
+		goto err_stop;
+
+	bucken_le = cpu_to_le16(bucken);
+	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1,
+				&bucken_le, sizeof(bucken_le));
+	if (ret)
+		goto err_stop;
+
+	/* Never write CTRL1 whole: preserve NTC_SAMP_RATE bits */
+	ctrl1 = FIELD_PREP(S2MPG10_METER_CTRL1_INT_SAMP_RATE,
+			   S2MPG10_METER_INT_RATE_DEFAULT) |
+		S2MPG10_METER_CTRL1_METER_EN;
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_CTRL1,
+				 S2MPG10_METER_CTRL1_INT_SAMP_RATE |
+				 S2MPG10_METER_CTRL1_METER_EN, ctrl1);
+	if (ret)
+		goto err_stop;
+
+	fsleep(S2MPG10_METER_INT_SETTLE_DEFAULT_US);
+	return 0;
+
+err_stop:
+	s2mpg10_meter_stop(st);
+	return ret;
+}
+
+static void s2mpg10_meter_stop_action(void *data)
+{
+	struct s2mpg10_meter *st = data;
+
+	guard(mutex)(&st->lock);
+
+	s2mpg10_meter_stop(st);
+}
+
+static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
+{
+	u8 lpf_coeff[S2MPG10_METER_NUM_SLOTS];
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = s2mpg10_meter_stop(st);
+	if (ret)
+		return ret;
+
+	memset(lpf_coeff, S2MPG10_METER_LPF_C0_BYPASS, sizeof(lpf_coeff));
+	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_LPF_C0_0,
+				lpf_coeff, sizeof(lpf_coeff));
+	if (ret)
+		return ret;
+
+	/* Accumulate power on all slots */
+	return regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+}
+
+static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
+				     struct iio_chan_spec const *chan, int *val)
+{
+	struct s2mpg10_meter_slot slot = {
+		.muxsel = chan->type == IIO_VOLTAGE ?
+			  st->volts[chan->address].muxsel :
+			  st->rails[chan->address].muxsel,
+		.lpf_current = chan->type != IIO_POWER,
+	};
+	u8 buf[S2MPG10_METER_LPF_BYTES];
+	int ret, stop_ret;
+
+	guard(mutex)(&st->lock);
+
+	if (st->shutdown)
+		return -ESHUTDOWN;
+
+	ret = s2mpg10_meter_start(st, &slot, 1);
+	if (ret)
+		return ret;
+
+	ret = regmap_bulk_read(st->regmap, S2MPG10_METER_LPF_DATA_CH0_1,
+			       buf, sizeof(buf));
+	if (!ret)
+		*val = get_unaligned_le24(buf) & S2MPG10_METER_LPF_MASK;
+
+	stop_ret = s2mpg10_meter_stop(st);
+
+	return ret ?: stop_ret;
+}
+
+static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
+				  struct iio_chan_spec const *chan,
+				  int *val, int *val2, long mask)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	const struct s2mpg10_meter_rail *r;
+	u32 rem;
+	int ret;
+
+	switch (mask) {
+	case IIO_CHAN_INFO_RAW:
+		ret = s2mpg10_meter_read_single(st, chan, val);
+		return ret ?: IIO_VAL_INT;
+	case IIO_CHAN_INFO_SCALE:
+		switch (chan->type) {
+		case IIO_VOLTAGE:
+			*val = S2MPG10_METER_VOLTAGE_FS_MV;
+			*val2 = S2MPG10_METER_ADC_MAX;
+			return IIO_VAL_FRACTIONAL;
+		case IIO_POWER:
+			r = &st->rails[chan->address];
+			*val = div_u64_rem(r->power_lsb_pw, NANO, &rem);
+			*val2 = rem;
+			return IIO_VAL_INT_PLUS_NANO;
+		case IIO_CURRENT:
+			r = &st->rails[chan->address];
+			*val = div_u64_rem(r->current_lsb_pa, NANO, &rem);
+			*val2 = rem;
+			return IIO_VAL_INT_PLUS_NANO;
+		default:
+			return -EINVAL;
+		}
+	default:
+		return -EINVAL;
+	}
+}
+
+static int s2mpg10_meter_read_label(struct iio_dev *indio_dev,
+				    struct iio_chan_spec const *chan,
+				    char *label)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	if (chan->type == IIO_VOLTAGE)
+		return sysfs_emit(label, "%s\n",
+				  st->volts[chan->address].label);
+
+	return sysfs_emit(label, "%s\n", st->rails[chan->address].label);
+}
+
+static int s2mpg10_meter_fwnode_xlate(struct iio_dev *indio_dev,
+				      const struct fwnode_reference_args *iiospec)
+{
+	enum iio_chan_type type;
+
+	if (iiospec->nargs != 2)
+		return -EINVAL;
+
+	switch (iiospec->args[0]) {
+	case S2MPG10_METER_POWER:
+		type = IIO_POWER;
+		break;
+	case S2MPG10_METER_CURRENT:
+		type = IIO_CURRENT;
+		break;
+	case S2MPG10_METER_VOLTAGE:
+		type = IIO_VOLTAGE;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	for (unsigned int i = 0; i < indio_dev->num_channels; i++) {
+		const struct iio_chan_spec *chan = &indio_dev->channels[i];
+
+		if (chan->type == type && chan->channel >= 0 &&
+		    (u64)chan->channel == iiospec->args[1])
+			return i;
+	}
+
+	return -EINVAL;
+}
+
+static const struct iio_info s2mpg10_meter_iio_info = {
+	.read_raw = s2mpg10_meter_read_raw,
+	.read_label = s2mpg10_meter_read_label,
+	.fwnode_xlate = s2mpg10_meter_fwnode_xlate,
+};
+
+static int s2mpg10_meter_find_input_idx(u32 reg)
+{
+	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
+		if (s2mpg10_meter_inputs[i].id == reg)
+			return i;
+	}
+
+	return -EINVAL;
+}
+
+static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
+{
+	struct device *dev = st->dev;
+	u64 seen_int = 0;
+
+	st->rails = devm_kzalloc_objs(dev, *st->rails,
+				      ARRAY_SIZE(s2mpg10_meter_inputs));
+	if (!st->rails)
+		return -ENOMEM;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
+		st->rails[i] = (struct s2mpg10_meter_rail) {
+			.label = s2mpg10_meter_inputs[i].name,
+			.current_lsb_pa = s2mpg10_meter_inputs[i].current_lsb_pa,
+			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
+			.id = s2mpg10_meter_inputs[i].id,
+			.muxsel = s2mpg10_meter_inputs[i].muxsel,
+		};
+	}
+	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);
+
+	device_for_each_child_node_scoped(dev, child) {
+		struct s2mpg10_meter_rail *r;
+		int idx, ret;
+		u32 reg;
+
+		ret = fwnode_property_read_u32(child, "reg", &reg);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to read channel reg\n");
+
+		idx = s2mpg10_meter_find_input_idx(reg);
+		if (idx < 0)
+			return dev_err_probe(dev, -EINVAL,
+					     "invalid input %#x\n", reg);
+
+		if (seen_int & BIT_ULL(idx))
+			return dev_err_probe(dev, -EINVAL,
+					     "duplicate channel %#x\n", reg);
+		seen_int |= BIT_ULL(idx);
+
+		r = &st->rails[idx];
+		if (fwnode_property_present(child, "label")) {
+			ret = fwnode_property_read_string(child, "label",
+							  &r->label);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "invalid label for channel %#x\n",
+						     reg);
+		}
+	}
+
+	st->volts[st->num_volts++] = (struct s2mpg10_meter_volt) {
+		.label = "vbat",
+		.muxsel = S2MPG10_METER_MUXSEL_VBAT,
+		.channel = S2MPG10_METER_VBAT,
+	};
+
+	return 0;
+}
+
+static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
+					struct iio_dev *indio_dev)
+{
+	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE);
+	unsigned int vbase = 2 * st->num_rails;
+	unsigned int cbase = st->num_rails;
+	struct iio_chan_spec *chans;
+	unsigned int num_chans;
+
+	num_chans = vbase + st->num_volts;
+	chans = devm_kzalloc_objs(st->dev, *chans, num_chans);
+	if (!chans)
+		return -ENOMEM;
+
+	for (unsigned int i = 0; i < st->num_rails; i++) {
+		const struct s2mpg10_meter_rail *r = &st->rails[i];
+
+		chans[i] = (struct iio_chan_spec) {
+			.type = IIO_POWER,
+			.indexed = 1,
+			.channel = r->id,
+			.address = i,
+			.info_mask_separate = lpf_sep,
+		};
+
+		chans[cbase + i] = (struct iio_chan_spec) {
+			.type = IIO_CURRENT,
+			.indexed = 1,
+			.channel = r->id,
+			.address = i,
+			.info_mask_separate = lpf_sep,
+		};
+	}
+
+	for (unsigned int v = 0; v < st->num_volts; v++) {
+		chans[vbase + v] = (struct iio_chan_spec) {
+			.type = IIO_VOLTAGE,
+			.indexed = 1,
+			.channel = st->volts[v].channel,
+			.address = v,
+			.info_mask_separate = lpf_sep,
+		};
+	}
+
+	indio_dev->channels = chans;
+	indio_dev->num_channels = num_chans;
+
+	return 0;
+}
+
+static int s2mpg10_meter_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct iio_dev *indio_dev;
+	struct s2mpg10_meter *st;
+	struct regmap *regmap;
+	int ret;
+
+	regmap = dev_get_regmap(dev->parent, "meter");
+	if (!regmap)
+		return dev_err_probe(dev, -ENODEV,
+				     "failed to get meter regmap\n");
+
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	st = iio_priv(indio_dev);
+	st->dev = dev;
+	st->regmap = regmap;
+
+	ret = devm_mutex_init(dev, &st->lock);
+	if (ret)
+		return ret;
+
+	ret = s2mpg10_meter_parse_dt(st);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, s2mpg10_meter_stop_action, st);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &st->lock) {
+		ret = s2mpg10_meter_hw_init(st);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to initialize meter\n");
+	}
+
+	ret = s2mpg10_meter_build_channels(st, indio_dev);
+	if (ret)
+		return ret;
+
+	indio_dev->name = "s2mpg10";
+	indio_dev->info = &s2mpg10_meter_iio_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+
+	platform_set_drvdata(pdev, st);
+
+	return devm_iio_device_register(dev, indio_dev);
+}
+
+static void s2mpg10_meter_shutdown(struct platform_device *pdev)
+{
+	struct s2mpg10_meter *st = platform_get_drvdata(pdev);
+
+	guard(mutex)(&st->lock);
+
+	st->shutdown = true;
+	s2mpg10_meter_stop(st);
+}
+
+static const struct of_device_id s2mpg10_meter_of_match[] = {
+	{ .compatible = "samsung,s2mpg10-meter" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
+
+static const struct platform_device_id s2mpg10_meter_id[] = {
+	{ "s2mpg10-meter" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);
+
+static struct platform_driver s2mpg10_meter_driver = {
+	.driver = {
+		.name = "s2mpg10-meter",
+		.of_match_table = s2mpg10_meter_of_match,
+	},
+	.probe = s2mpg10_meter_probe,
+	.shutdown = s2mpg10_meter_shutdown,
+	.id_table = s2mpg10_meter_id,
+};
+module_platform_driver(s2mpg10_meter_driver);
+
+MODULE_AUTHOR("André Draszik <andre.draszik@linaro.org>");
+MODULE_DESCRIPTION("Samsung S2MPG10 PMIC power meter driver");
+MODULE_LICENSE("GPL");

-- 
2.98.0.rc1.299.g237ac43ce3-goog


