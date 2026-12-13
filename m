Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BD8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0w9LuYWB;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IZVYmtOH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lbuCDxIll3NTYV0a6FhgsH7PoP7XS58ciaA85RSm+nk=; b=0w9LuYWBa2XCff
	rPxKSyCwzqsPgE9L/vG4jFpzJFc8H6IpQTqTb1AK/lvoHiHrxbBrBTWtgBQHZ4ghPSCZKz/KucRkN
	5YgwzLrQFjdZP7R6TZUo2wp69SYSiyPwTHzxg5qdGD6yomR25O6XFHLK9Bs1B4kzrQUAs5ibwipgm
	7/X18cdLggiyI1cW4vFCYiHy4F/Y4WP1tWvIEfJS+0NNpjyHyglOOSWB8l0C+dtcgeJVn+jQe+QXG
	KnMqu8/jfqps2bXDgWwExxBfmoWaHkTRuU2gQeqUdm4Mx0jFn2QCRQ9lqbFZGqjSJRimYunXg/7NT
	p0igxTgOldTRWnhMRofA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnFf-00000005QKr-0WNg;
	Sun, 13 Dec 2026 17:20:47 +0000
Received: from out-70.mta0.migadu.com ([2001:41d0:1004:224b::46] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnFa-00000005QK8-3GYC
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:20:44 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=itPd41sgUzyPYY2GUBREy53mV5sDKKpNyoZ1aeOQu/Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797182440; v=1; x=1797787240;
 b=IZVYmtOHVIoLtCOdvX6GonxcPdxJPHlVAgzdo1jzmaJLScGKbFvkBD48uilOREbNtpbCGUPZ
 k89MSfvRp5EkV5kUIbJHc9OcTvmH8I76lOXYeOgXxPHiza/b98950D9exz25L/BB3pZoi0KtWXD
 pxYvumnEAvyn+Cpmon3K/X1w=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 31b94e59f104bce4;
	Sun, 13 Dec 2026 17:20:31 +0000
X-Mizu-Trace-ID: 31b94e59f104bce4
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Jonathan Bell <jonathan@raspberrypi.com>,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Date: Mon, 14 Dec 2026 01:19:52 +0800
Message-ID: <20261213171954.86438-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_092042_992827_77174A06 
X-CRM114-Status: GOOD (  27.84  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stanimir Varbanov <svarbanov@suse.de>

The RP1 I/O controller on the Raspberry Pi 5 has a 12-bit SAR ADC with
four external inputs and an internal temperature sensor. Add a hwmon
driver for it.

This is not part of raspberrypi-hwmon: that driver gets its readings
from the VideoCore firmware through the mailbox interface, while the
RP1 ADC is a memory-mapped block in RP1 that the kernel drives
directly. The two share no code.

Signed-off-by: Phil Elwell <phil@raspberrypi.com>
Signed-off-by: Jonathan Bell <jonathan@raspberrypi.com>
Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 Documentation/hwmon/index.rst   |   1 +
 Documentation/hwmon/rp1-adc.rst |  35 +++++
 MAINTAINERS                     |   2 +
 drivers/hwmon/Kconfig           |  11 ++
 drivers/hwmon/Makefile          |   1 +
 drivers/hwmon/rp1-adc.c         | 243 ++++++++++++++++++++++++++++++++
 6 files changed, 293 insertions(+)
 create mode 100644 Documentation/hwmon/rp1-adc.rst
 create mode 100644 drivers/hwmon/rp1-adc.c

diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
index bfb4c0b198fc..ebd0a7a7c315 100644
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@ -244,6 +244,7 @@ Hardware Monitoring Kernel Drivers
    q54sj108a2
    qnap-mcu-hwmon
    raspberrypi-hwmon
+   rp1-adc
    rtq2886b
    sbrmi
    sbtsi_temp
diff --git a/Documentation/hwmon/rp1-adc.rst b/Documentation/hwmon/rp1-adc.rst
new file mode 100644
index 000000000000..f9131d65303d
--- /dev/null
+++ b/Documentation/hwmon/rp1-adc.rst
@@ -0,0 +1,35 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Kernel driver rp1-adc
+=====================
+
+Supported chips:
+
+  * Raspberry Pi RP1 (on the Raspberry Pi 5)
+
+    Prefix: 'rp1_adc'
+
+    Datasheet: https://datasheets.raspberrypi.com/rp1/rp1-peripherals.pdf
+
+Authors:
+
+  - Phil Elwell <phil@raspberrypi.com>
+  - Stanimir Varbanov <svarbanov@suse.de>
+
+Description
+-----------
+
+The RP1 I/O controller contains a successive-approximation ADC with 12-bit
+resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs and an
+internal temperature sensor. Each reading starts a single conversion, scaled
+by the voltage of the vref supply.
+
+Sysfs entries
+-------------
+
+======================= ======================================================
+in[0-3]_input		Voltage of ADC input ain0 to ain3 in millivolts
+in[0-3]_label		"ain0" to "ain3"
+temp1_input		RP1 die temperature in millidegrees Celsius
+temp1_label		"RP1 die temp"
+======================= ======================================================
diff --git a/MAINTAINERS b/MAINTAINERS
index be47745c7f22..5baefd486a34 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23467,6 +23467,8 @@ M:	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
+F:	Documentation/hwmon/rp1-adc.rst
+F:	drivers/hwmon/rp1-adc.c
 
 RASPBERRY PI RP1 PCI DRIVER
 M:	Andrea della Porta <andrea.porta@suse.com>
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index cd1478ada259..03d2e24ca837 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2063,6 +2063,17 @@ config SENSORS_RASPBERRYPI_HWMON
 	  This driver can also be built as a module. If so, the module
 	  will be called raspberrypi-hwmon.
 
+config SENSORS_RP1_ADC
+	tristate "Raspberry Pi RP1 ADC and temperature sensor"
+	depends on MISC_RP1 || COMPILE_TEST
+	help
+	  If you say yes here you get support for the ADC of the Raspberry
+	  Pi RP1 I/O controller, as found on the Raspberry Pi 5. It monitors
+	  four analog inputs and the RP1 die temperature.
+
+	  This driver can also be built as a module. If so, the module
+	  will be called rp1-adc.
+
 config SENSORS_SL28CPLD
 	tristate "Kontron sl28cpld hardware monitoring driver"
 	depends on MFD_SL28CPLD || COMPILE_TEST
diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index 5aea77255454..38334117b076 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -214,6 +214,7 @@ obj-$(CONFIG_SENSORS_PT5161L)	+= pt5161l.o
 obj-$(CONFIG_SENSORS_PWM_FAN)	+= pwm-fan.o
 obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)	+= qnap-mcu-hwmon.o
 obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)	+= raspberrypi-hwmon.o
+obj-$(CONFIG_SENSORS_RP1_ADC)	+= rp1-adc.o
 obj-$(CONFIG_SENSORS_SBTSI)	+= sbtsi_temp.o
 obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+= sch56xx-common.o
 obj-$(CONFIG_SENSORS_SCH5627)	+= sch5627.o
diff --git a/drivers/hwmon/rp1-adc.c b/drivers/hwmon/rp1-adc.c
new file mode 100644
index 000000000000..251d8ef968d1
--- /dev/null
+++ b/drivers/hwmon/rp1-adc.c
@@ -0,0 +1,243 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Driver for the RP1 ADC and temperature sensor
+ *
+ * Copyright (C) 2023 Raspberry Pi Ltd.
+ * Copyright (c) 2025, SUSE.
+ */
+
+#include <linux/clk.h>
+#include <linux/err.h>
+#include <linux/hwmon.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/math64.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/regulator/consumer.h>
+
+#define RP1_ADC_CS			0x00
+#define RP1_ADC_RESULT			0x04
+#define RP1_ADC_INTE			0x18
+
+#define RP1_ADC_RWTYPE_SET		0x2000
+#define RP1_ADC_RWTYPE_CLR		0x3000
+
+#define RP1_ADC_CS_AINSEL_MASK		0x7
+#define RP1_ADC_CS_AINSEL_SHIFT		12
+#define RP1_ADC_CS_ERR_STICKY		0x400
+#define RP1_ADC_CS_ERR			0x200
+#define RP1_ADC_CS_READY		0x100
+#define RP1_ADC_CS_START_ONCE		0x4
+#define RP1_ADC_CS_TS_EN		0x2
+#define RP1_ADC_CS_EN			0x1
+
+#define RP1_ADC_TEMP_CHAN		4
+#define RP1_ADC_RAW_MAX			0xfff
+
+struct rp1_adc_data {
+	void __iomem		*base;
+	struct clk		*clk;
+	int			vref_mv;
+};
+
+static int rp1_adc_read(struct rp1_adc_data *rp1, int channel, int *mv)
+{
+	u32 regval;
+	int ret;
+
+	writel(RP1_ADC_CS_AINSEL_MASK << RP1_ADC_CS_AINSEL_SHIFT,
+	       rp1->base + RP1_ADC_RWTYPE_CLR + RP1_ADC_CS);
+	writel(channel << RP1_ADC_CS_AINSEL_SHIFT,
+	       rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
+	writel(RP1_ADC_CS_START_ONCE,
+	       rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
+
+	ret = readl_poll_timeout(rp1->base + RP1_ADC_CS, regval,
+				 regval & RP1_ADC_CS_READY, 10, 1000);
+	if (ret)
+		return ret;
+
+	/* Asserted if the completed conversion had a convergence error */
+	if (readl(rp1->base + RP1_ADC_CS) & RP1_ADC_CS_ERR)
+		return -EIO;
+
+	regval = readl(rp1->base + RP1_ADC_RESULT);
+	*mv = rp1->vref_mv * regval / RP1_ADC_RAW_MAX;
+
+	return 0;
+}
+
+static int rp1_adc_read_temp(struct rp1_adc_data *rp1, long *val)
+{
+	int ret, mv;
+
+	writel(RP1_ADC_CS_TS_EN, rp1->base + RP1_ADC_RWTYPE_SET + RP1_ADC_CS);
+
+	ret = rp1_adc_read(rp1, RP1_ADC_TEMP_CHAN, &mv);
+	if (ret)
+		return ret;
+
+	/* T = 27 - (ADC_voltage - 0.706)/0.001721 */
+	*val = 27000 - DIV_S64_ROUND_CLOSEST((s64)(mv - 706) * 1000000, 1721);
+
+	return 0;
+}
+
+static int rp1_adc_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+			      u32 attr, int channel, long *val)
+{
+	struct rp1_adc_data *rp1 = dev_get_drvdata(dev);
+	int ret, mv;
+
+	switch (type) {
+	case hwmon_in:
+		ret = rp1_adc_read(rp1, channel, &mv);
+		if (ret)
+			return ret;
+		*val = mv;
+		return 0;
+	case hwmon_temp:
+		return rp1_adc_read_temp(rp1, val);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static const char *const rp1_adc_hwmon_in_labels[] = {
+	"ain0", "ain1", "ain2", "ain3",
+};
+
+static int rp1_adc_hwmon_read_string(struct device *dev,
+				     enum hwmon_sensor_types type, u32 attr,
+				     int channel, const char **str)
+{
+	switch (type) {
+	case hwmon_in:
+		*str = rp1_adc_hwmon_in_labels[channel];
+		return 0;
+	case hwmon_temp:
+		*str = "RP1 die temp";
+		return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static const struct hwmon_ops rp1_adc_hwmon_ops = {
+	.visible	= 0444,
+	.read		= rp1_adc_hwmon_read,
+	.read_string	= rp1_adc_hwmon_read_string,
+};
+
+static const struct hwmon_channel_info * const rp1_adc_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(in,
+			   HWMON_I_INPUT | HWMON_I_LABEL,
+			   HWMON_I_INPUT | HWMON_I_LABEL,
+			   HWMON_I_INPUT | HWMON_I_LABEL,
+			   HWMON_I_INPUT | HWMON_I_LABEL),
+	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT | HWMON_T_LABEL),
+	NULL
+};
+
+static const struct hwmon_chip_info rp1_adc_chip_info = {
+	.ops	= &rp1_adc_hwmon_ops,
+	.info	= rp1_adc_hwmon_info,
+};
+
+static void rp1_adc_hw_init(struct rp1_adc_data *rp1)
+{
+	/* Disable interrupts */
+	writel(0, rp1->base + RP1_ADC_INTE);
+
+	/* Enable the block, clearing any sticky error */
+	writel(RP1_ADC_CS_EN | RP1_ADC_CS_ERR_STICKY, rp1->base + RP1_ADC_CS);
+}
+
+static int rp1_adc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct rp1_adc_data *rp1;
+	struct device *hwmon;
+	int ret;
+
+	rp1 = devm_kzalloc(dev, sizeof(*rp1), GFP_KERNEL);
+	if (!rp1)
+		return -ENOMEM;
+
+	rp1->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(rp1->base))
+		return PTR_ERR(rp1->base);
+
+	rp1->clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(rp1->clk))
+		return dev_err_probe(dev, PTR_ERR(rp1->clk), "can't get clock\n");
+
+	ret = clk_set_rate(rp1->clk, 50000000);
+	if (ret)
+		return dev_err_probe(dev, ret, "can't set clock rate\n");
+
+	ret = devm_regulator_get_enable_read_voltage(dev, "vref");
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "can't get vref voltage\n");
+
+	rp1->vref_mv = DIV_ROUND_CLOSEST(ret, 1000);
+
+	platform_set_drvdata(pdev, rp1);
+
+	rp1_adc_hw_init(rp1);
+
+	hwmon = devm_hwmon_device_register_with_info(dev, "rp1_adc", rp1,
+						     &rp1_adc_chip_info, NULL);
+	return PTR_ERR_OR_ZERO(hwmon);
+}
+
+static int rp1_adc_suspend(struct device *dev)
+{
+	struct rp1_adc_data *rp1 = dev_get_drvdata(dev);
+
+	clk_disable_unprepare(rp1->clk);
+
+	return 0;
+}
+
+static int rp1_adc_resume(struct device *dev)
+{
+	struct rp1_adc_data *rp1 = dev_get_drvdata(dev);
+	int ret;
+
+	ret = clk_prepare_enable(rp1->clk);
+	if (ret)
+		return ret;
+
+	/* The registers are lost if RP1 was powered off */
+	rp1_adc_hw_init(rp1);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(rp1_adc_pm_ops, rp1_adc_suspend, rp1_adc_resume);
+
+static const struct of_device_id rp1_adc_match_table[] = {
+	{ .compatible = "raspberrypi,rp1-adc", },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, rp1_adc_match_table);
+
+static struct platform_driver rp1_adc_driver = {
+	.probe = rp1_adc_probe,
+	.driver = {
+		.name = "rp1-adc",
+		.of_match_table = rp1_adc_match_table,
+		.pm = pm_ptr(&rp1_adc_pm_ops),
+	},
+};
+module_platform_driver(rp1_adc_driver);
+
+MODULE_DESCRIPTION("RP1 ADC driver");
+MODULE_AUTHOR("Phil Elwell <phil@raspberrypi.com>");
+MODULE_AUTHOR("Stanimir Varbanov <svarbanov@suse.de>");
+MODULE_AUTHOR("Cheng-Yang Chou <cheng-yang.chou@linux.dev>");
+MODULE_LICENSE("GPL");
-- 
2.56.0


