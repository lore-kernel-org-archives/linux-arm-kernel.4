Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F310B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 12:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hdvNBv0G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuGpJOND
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PofMoEW87gYKkACWEstSxKTBBQ811PUcY54h2nBrNUY=; b=hdvNBv0GV3lrRfKr5pvOYXv0cZ
	GhE8VIyIEV3RqA1BipO57odVZnMpChOIobIiUGBW1ItcISj7IIRR0JcLUFI3Nu6eIU2p4AC8tsct3
	843Edx5XdqMu9NDmrXpG38NMT7ApWtx4/X9Pihrz2tBBKlVa3yTE3sngbBdS/kLlGpDDliNRQB5hz
	f7NulBTbDkdzYpsYt+EGRGPorGPd56e61Lk6rqXxe6UNvJ8IuxSlGHaU1bhxOLhVDoSBR8gQNxhi2
	LKL1DwsTahhZflJD/8aWptxv/to80tlD4/NctWlkA5Idu8MIxVOdPk7TYt1aaD/YIgTLXIuFK+gBf
	Lgy/Zmvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdb7-00000001vcw-0yQK;
	Sun, 29 Nov 2026 12:01:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdaz-00000001vat-1a19
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 12:01:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 278E3448AD;
	Sun, 29 Nov 2026 12:01:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795953689;
	b=aBtq31WGRaDDLP+ON4vT60V49Jbd/5FPsWLEipVR+0cUYGzT4W7S2aGjFhtoqJKVPlrp
	 3ibdsUFFTRaAm+0uDMyjiMCS4akF8kYTRQVe1nDkv2U5WFg70t6iUng2TXkcprCw/nlPR
	 vkd1Zv1OhuV+vfNODiWBTves4j5bm8JrfcBdlsQ8Qcn7CTzT6ckGxUtxxtDTV7n3F5vt2
	 S+4IMSef/7RL8hB3PKwZnlfm29+vfDzqokWpaD6KTxlvcUlCggbXDJdGKVBsX6jfPcB/I
	 /sPRyI1jzUvnar1ayVIcD0iYuLEx9tnGcR6zznJfo3Mq3eU0Dr/Tw+XyHfP4Yji+LQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795953689;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PofMoEW87gYKkACWEstSxKTBBQ811PUcY54h2nBrNUY=;
	b=2pYLqV38x+jSsvHShn9n5mjqCjOTXhX56JmKzCiEIaWXhOe0Hl0LTr0z19QK+8g1t29x
	 UyozrkSdT5REyBBjsjMe9/fS7u8/YYLyClfoqvzOzIT7UQTSLjoOZBMgNv9ZTO2VHoJEc
	 EYkUU/LlpFaqulv+Du/em/+jtTaA83LTXcPDdhStMAQaNBEwayF4hHo49IbpuO9yAEu+z
	 tX40ZYfyI/+aaycEEM7ciadXPRTeA3n50xDPkTWlyn98u/5FdqAvScEed0w9t5FwjtMUf
	 BaU3D7/z56S3NUsU5Ld0MzmM2Z4rJI/YFqGNVARmBH7JpxitnYEcEoCu2f4OBl9qQwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2369C1F000C1;
	Sun, 29 Nov 2026 12:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795953688;
	bh=PofMoEW87gYKkACWEstSxKTBBQ811PUcY54h2nBrNUY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HuGpJOND4YVdrljfbIPhGQZYx1xaMPZvZfZ+rvsa2/BltcyNUHmZZ+zdjBZGzWTAH
	 SbRjfLw7Fcu8VXH9yFRdsG1yUttHZRUqSlxp1njjMMHLkoC1kgf/PndZwUdihiHRXN
	 C1mT/8TvJ5ay3cDLjaJIS2cgDCCxyz3wDFI5hm0ee7VnL0SlGQxxeMy7IpXKkmrda6
	 pjBXjZXQ+P3PzbJ9f8ri0gc2R1XWhThkX/GX1g/GzOUilH/cq3bCjrVOyVtTcTOWE5
	 QKO+dYB6IlktKSb1rKk8xcXr4bsfJ8d9HND7a0BuuhYzJKjTlSWLRi3HlNdLEwWeJS
	 l/2TN7P0IzOFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4B074E468;
	Sun, 29 Nov 2026 12:01:19 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 15:00:53 +0300
Subject: [PATCH v6 4/6] reset: Add Cortina Systems CS7542 global reset
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-cs7542-syscon-v6-4-553dc4c01460@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
In-Reply-To: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795953678; l=5763;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=kStesZ2UtTDbEbud4y2Udj/xGI/PM0PNGVPKhYtxBoY=;
 b=jTEXceXWiES3oSwfqsqcWeWCNXmPx63iRUJ1yJeoC1RILUwOp5zvIzfZTafulOKASJQBHsffy
 O6KP5j1HO/BAP2a/YL0FoNR4FqmG26mnTzNSdwEVAH1iT6BqT1g/e1F
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Use the shared syscon regmap to control three PCIe and seven network
engine reset signals. PCIe consumers supply their own assert and
recovery timing. Verify level transitions of the network resets before
the consumer releases DMA buffers. Expose the flash reset on its
own line and use the reset core translation for contiguous IDs.

The clock provider registers early for timers. Match the platform
device for the same syscon when reset consumers can probe.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/reset/Kconfig        |  10 ++++
 drivers/reset/Makefile       |   1 +
 drivers/reset/reset-cs7542.c | 118 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 129 insertions(+)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a..544cb79fa 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -73,6 +73,16 @@ config RESET_BRCMSTB_RESCAL
 	  This enables the RESCAL reset controller for SATA, PCIe0, or PCIe1 on
 	  BCM7216 or the BCM2712.
 
+config RESET_CS7542
+	tristate "Cortina Systems CS7542 reset controller"
+	depends on OF && HAS_IOMEM
+	select MFD_SYSCON
+	help
+	  Control the individual PCIe and network engine reset signals in
+	  the CS7542 global register block.
+	  The PCIe controllers have independent level resets. The network
+	  engine uses seven reset lines, including the shared DMA block.
+
 config RESET_DR1V90
 	tristate "Anlogic DR1V90 reset controller"
 	depends on ARCH_ANLOGIC || COMPILE_TEST
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 489fafd6b..df183fc0a 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -14,6 +14,7 @@ obj-$(CONFIG_RESET_BCM6345) += reset-bcm6345.o
 obj-$(CONFIG_RESET_BERLIN) += reset-berlin.o
 obj-$(CONFIG_RESET_BRCMSTB) += reset-brcmstb.o
 obj-$(CONFIG_RESET_BRCMSTB_RESCAL) += reset-brcmstb-rescal.o
+obj-$(CONFIG_RESET_CS7542) += reset-cs7542.o
 obj-$(CONFIG_RESET_DR1V90) += reset-dr1v90.o
 obj-$(CONFIG_RESET_EIC7700) += reset-eic7700.o
 obj-$(CONFIG_RESET_EIC7700_HSP) += reset-eic7700-hsp.o
diff --git a/drivers/reset/reset-cs7542.c b/drivers/reset/reset-cs7542.c
new file mode 100644
index 000000000..ed7a2c69e
--- /dev/null
+++ b/drivers/reset/reset-cs7542.c
@@ -0,0 +1,118 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Cortina Systems CS7542 global reset controller */
+
+#include <linux/bits.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/reset-controller.h>
+#include <linux/slab.h>
+
+#include <dt-bindings/reset/cortina,cs7542-reset.h>
+
+#define CS7542_GLOBAL_RESET	0x04
+
+static const u32 cs7542_reset_masks[] = {
+	[CS7542_RESET_PCIE0] = BIT(6),
+	[CS7542_RESET_PCIE1] = BIT(7),
+	[CS7542_RESET_PCIE2] = BIT(8),
+	[CS7542_RESET_NI] = BIT(0),
+	[CS7542_RESET_FE] = BIT(1),
+	[CS7542_RESET_TM] = BIT(2),
+	[CS7542_RESET_SCH] = BIT(3),
+	[CS7542_RESET_QM] = BIT(5),
+	[CS7542_RESET_DMA] = BIT(16),
+	[CS7542_RESET_NI_XRAM] = BIT(17),
+	[CS7542_RESET_FLASH] = BIT(14),
+};
+
+struct cs7542_reset {
+	struct reset_controller_dev rcdev;
+	struct regmap *map;
+};
+
+static int cs7542_reset_update(struct reset_controller_dev *rcdev,
+			       unsigned long id, bool assert)
+{
+	struct cs7542_reset *rst = container_of(rcdev, struct cs7542_reset, rcdev);
+	u32 mask = cs7542_reset_masks[id];
+	u32 target = assert ? mask : 0;
+	unsigned int value;
+	int ret;
+
+	ret = regmap_update_bits(rst->map, CS7542_GLOBAL_RESET, mask, target);
+	if (ret || id < CS7542_RESET_NI)
+		return ret;
+
+	return regmap_read_poll_timeout(rst->map, CS7542_GLOBAL_RESET, value,
+					(value & mask) == target, 1, 1000);
+}
+
+static int cs7542_reset_assert(struct reset_controller_dev *rcdev,
+			       unsigned long id)
+{
+	return cs7542_reset_update(rcdev, id, true);
+}
+
+static int cs7542_reset_deassert(struct reset_controller_dev *rcdev,
+				 unsigned long id)
+{
+	return cs7542_reset_update(rcdev, id, false);
+}
+
+static int cs7542_reset_status(struct reset_controller_dev *rcdev,
+			       unsigned long id)
+{
+	struct cs7542_reset *rst = container_of(rcdev, struct cs7542_reset, rcdev);
+
+	return regmap_test_bits(rst->map, CS7542_GLOBAL_RESET, cs7542_reset_masks[id]);
+}
+
+static const struct reset_control_ops cs7542_reset_ops = {
+	.assert = cs7542_reset_assert,
+	.deassert = cs7542_reset_deassert,
+	.status = cs7542_reset_status,
+};
+
+static int cs7542_reset_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cs7542_reset *rst;
+
+	rst = devm_kzalloc_obj(dev, *rst);
+	if (!rst)
+		return -ENOMEM;
+
+	rst->map = syscon_node_to_regmap(dev->of_node);
+	if (IS_ERR(rst->map))
+		return dev_err_probe(dev, PTR_ERR(rst->map), "cannot get global regmap\n");
+
+	rst->rcdev.owner = THIS_MODULE;
+	rst->rcdev.dev = dev;
+	rst->rcdev.of_node = dev->of_node;
+	rst->rcdev.ops = &cs7542_reset_ops;
+	rst->rcdev.nr_resets = ARRAY_SIZE(cs7542_reset_masks);
+
+	return devm_reset_controller_register(dev, &rst->rcdev);
+}
+
+static const struct of_device_id cs7542_reset_of_match[] = {
+	{ .compatible = "cortina,cs7542-syscon" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, cs7542_reset_of_match);
+
+static struct platform_driver cs7542_reset_driver = {
+	.probe = cs7542_reset_probe,
+	.driver = {
+		.name = "cs7542-reset",
+		.of_match_table = cs7542_reset_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+module_platform_driver(cs7542_reset_driver);
+
+MODULE_DESCRIPTION("Cortina Systems CS7542 global reset controller");
+MODULE_LICENSE("GPL");

-- 
2.53.0



