Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA32C606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4SDlzs+u;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q3gkalHy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QHCtJXGTlYO9jw+TJllZF19fRMrEw9LQaB0rKPij8JI=; b=4SDlzs+uF7hDeW
	fosUxzv8IFPr+wisGMlZ4PQpaSlCETuDabqyGjTAp7pv8oXc5eVYFjPxloTttF0GCk5X6cVoZ2/6x
	z9w4nJXEyx1c3NiW0P88l4fPkDxXghBV0CJyCUV7nwrgUtZWExMMAtWLvwD9cMzHBSxi+oVxA3Qz3
	mr3Fgyblq9Ar7uOLs4nbL60Ca/joomtDByKlCf/vH5FnhHifYRAIWQsBDY7RsP0HiWza0vLShOYci
	RvU5vVh33zLyqqVyVhin+dTd5JotBswfKAygXevG/uXqjSPrW19MMDNXAJfya5f2819tNpM2K/6Yq
	N2GUMUlKRnr+pXUwCnHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9JD-00000008HWU-2atv;
	Mon, 14 Dec 2026 16:53:55 +0000
Received: from out-198.mta1.migadu.com ([2001:41d0:203:375::c6] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9J9-00000008HTo-1e5Y
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:53:53 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=dw2AlQkhLhF21U+6Cja/S8doqMS1/+6nV4+foql/nQ0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267228; v=1; x=1797872028;
 b=Q3gkalHyfZQWsfL+bL3HpRz6BePKhgITTRBvLctliBli47O+VJ2MeCsL9OTYyjTn8BCqNVzd
 B6svHUDcYLyZJCX+V02rCns6gM5fdnaX7yeO8AThu7E9GYtl1SMh6hrhOwAMDVEdqQmzvtAPBa4
 OAHmz/Zog0vpN7lqjErW9viU=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id efee169fbdb6ca93;
	Mon, 14 Dec 2026 16:53:47 +0000
X-Mizu-Trace-ID: efee169fbdb6ca93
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
Subject: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Date: Tue, 15 Dec 2026 00:52:53 +0800
Message-ID: <20261214165301.24998-3-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085351_642661_96F30724 
X-CRM114-Status: GOOD (  27.95  )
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
 Documentation/hwmon/rp1-adc.rst |  36 +++++
 MAINTAINERS                     |   2 +
 drivers/hwmon/Kconfig           |  11 ++
 drivers/hwmon/Makefile          |   1 +
 drivers/hwmon/rp1-adc.c         | 268 ++++++++++++++++++++++++++++++++
 6 files changed, 319 insertions(+)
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
index 000000000000..8d23cf8099d0
--- /dev/null
+++ b/Documentation/hwmon/rp1-adc.rst
@@ -0,0 +1,36 @@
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
+  - Cheng-Yang Chou <cheng-yang.chou@linux.dev>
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
index 9b69ba3a6dde..fce86dcb7a04 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23463,6 +23463,8 @@ M:	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
+F:	Documentation/hwmon/rp1-adc.rst
+F:	drivers/hwmon/rp1-adc.c
 
 RASPBERRY PI RP1 PCI DRIVER
 M:	Andrea della Porta <andrea.porta@suse.com>
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 9dbe74acb1da..8930973f5c48 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2073,6 +2073,17 @@ config SENSORS_RAZER_PWM_PC_FAN_CONTROLLER
 	  This driver can also be built as a module. If so, the module
 	  will be called razer_pwm_pc_fan_controller.
 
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
index 903b93f47fba..8822dc003d59 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -215,6 +215,7 @@ obj-$(CONFIG_SENSORS_PWM_FAN)	+= pwm-fan.o
 obj-$(CONFIG_SENSORS_QNAP_MCU_HWMON)	+= qnap-mcu-hwmon.o
 obj-$(CONFIG_SENSORS_RASPBERRYPI_HWMON)	+= raspberrypi-hwmon.o
 obj-$(CONFIG_SENSORS_RAZER_PWM_PC_FAN_CONTROLLER) += razer_pwm_pc_fan_controller.o
+obj-$(CONFIG_SENSORS_RP1_ADC)	+= rp1-adc.o
 obj-$(CONFIG_SENSORS_SBTSI)	+= sbtsi_temp.o
 obj-$(CONFIG_SENSORS_SCH56XX_COMMON)+= sch56xx-common.o
 obj-$(CONFIG_SENSORS_SCH5627)	+= sch5627.o
diff --git a/drivers/hwmon/rp1-adc.c b/drivers/hwmon/rp1-adc.c
new file mode 100644
index 000000000000..a5b315b91a4f
--- /dev/null
+++ b/drivers/hwmon/rp1-adc.c
@@ -0,0 +1,268 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Driver for the RP1 ADC and temperature sensor
+ *
+ * Copyright (C) 2023 Raspberry Pi Ltd.
+ * Copyright (C) 2025, SUSE.
+ */
+
+#include <linux/bits.h>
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
+#define RP1_ADC_CS_ERR_STICKY		BIT(10)
+#define RP1_ADC_CS_ERR			BIT(9)
+#define RP1_ADC_CS_READY		BIT(8)
+#define RP1_ADC_CS_START_ONCE		BIT(2)
+#define RP1_ADC_CS_TS_EN		BIT(1)
+#define RP1_ADC_CS_EN			BIT(0)
+
+#define RP1_ADC_TEMP_CHAN		4
+#define RP1_ADC_RAW_MAX			0xfff
+
+struct rp1_adc_data {
+	void __iomem		*base;
+	struct clk		*clk;
+	int			vref_uv;
+};
+
+static int rp1_adc_read(struct rp1_adc_data *rp1, int channel, int *uv)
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
+	regval = readl(rp1->base + RP1_ADC_RESULT) & RP1_ADC_RAW_MAX;
+	*uv = DIV_ROUND_CLOSEST_ULL((u64)rp1->vref_uv * regval,
+				    RP1_ADC_RAW_MAX);
+
+	return 0;
+}
+
+static int rp1_adc_read_temp(struct rp1_adc_data *rp1, long *val)
+{
+	int ret, uv;
+
+	ret = rp1_adc_read(rp1, RP1_ADC_TEMP_CHAN, &uv);
+	if (ret)
+		return ret;
+
+	/* T = 27 - (ADC_voltage - 0.706)/0.001721 */
+	*val = 27000 - DIV_S64_ROUND_CLOSEST((s64)(uv - 706000) * 1000, 1721);
+
+	return 0;
+}
+
+static int rp1_adc_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
+			      u32 attr, int channel, long *val)
+{
+	struct rp1_adc_data *rp1 = dev_get_drvdata(dev);
+	int ret, uv;
+
+	switch (type) {
+	case hwmon_in:
+		ret = rp1_adc_read(rp1, channel, &uv);
+		if (ret)
+			return ret;
+		*val = DIV_ROUND_CLOSEST(uv, 1000);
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
+static int rp1_adc_hw_init(struct rp1_adc_data *rp1)
+{
+	u32 cs;
+
+	/* Disable interrupts */
+	writel(0, rp1->base + RP1_ADC_INTE);
+
+	/*
+	 * Enable the block and the temperature sensor, clearing any sticky
+	 * error, and wait for the ADC to power up
+	 */
+	writel(RP1_ADC_CS_EN | RP1_ADC_CS_TS_EN | RP1_ADC_CS_ERR_STICKY,
+	       rp1->base + RP1_ADC_CS);
+
+	return readl_poll_timeout(rp1->base + RP1_ADC_CS, cs,
+				  cs & RP1_ADC_CS_READY, 10, 1000);
+}
+
+static void rp1_adc_disable(void *data)
+{
+	struct rp1_adc_data *rp1 = data;
+
+	/* Power down the ADC and the temperature sensor */
+	writel(0, rp1->base + RP1_ADC_CS);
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
+	rp1->vref_uv = ret;
+
+	platform_set_drvdata(pdev, rp1);
+
+	ret = devm_add_action_or_reset(dev, rp1_adc_disable, rp1);
+	if (ret)
+		return ret;
+
+	ret = rp1_adc_hw_init(rp1);
+	if (ret)
+		return dev_err_probe(dev, ret, "ADC not ready\n");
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
+	rp1_adc_disable(rp1);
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
+	/*
+	 * Suspend powered the ADC down, and RP1 may have lost power as
+	 * well, so set the registers up again
+	 */
+	return rp1_adc_hw_init(rp1);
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
+		.pm = pm_sleep_ptr(&rp1_adc_pm_ops),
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


