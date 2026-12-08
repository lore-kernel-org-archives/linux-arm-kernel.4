Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B407606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UJrwmsNB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiNpkS2/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AS6n1Kn/F3SRK/t6qQqTA4tpHFUNM6WgffNNuXX9wqU=; b=UJrwmsNBvBBibuqcerf2kVM62t
	9VYpaWwkLY/1QsImIN14TxAzSEPunkg92fysGCl5ByzJayrb4JTRchiHdH17HLJMzkfk2l0FN9ZF9
	Qg5gCBS9katy0EMSPu/eHCzXySf9sn1xCLonYRsGyCKwxfU1o+Ml1+xYuusyGVXJyLG6Jjzb3djYj
	BRFi7oduvwJHp4VWx328414dNG4XoTWDon9R9oj+L1l3oY1GMBx30QmPWcutGRHWgA0Ah8dpJEwGf
	ov5JtlFlK1XApZlmMaeb90cpf4JBiNWQ5UU9TmeB6cgrghiumd4elA3YIHwfWFisYJcCrQfvLCDEv
	jqJ0E8Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb003-00000009zCx-25ac;
	Tue, 08 Dec 2026 18:33:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb001-00000009zCE-1hcc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:33:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2DE6B45859;
	Tue,  8 Dec 2026 18:33:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796754793;
	b=z/5v72zjcc6+JzgluS+R3r2/ikmfigWyTeJVui8Hh15XznG1El3Xlb153u8g/yGqfVqh
	 CnqLpNBpibxcbJrDxTU6Uh8J3/rEl6yqwWO8n7uXRTWkWpEPXHqes3dY/MKlimPQga4GY
	 8ydUMRdKjUQ+LQjpdN9/rGWu8J1AELdLrwY88ahNepI4KzLhCQetQT25sdVdSx/h3wrVv
	 6euf1ibkOIkBJD6oH1X5UTwilcEEyICp3RlhDiEjZdk7NBij3/Pv2snGu7gqNWhT8Bwd0
	 ASmWbMAeHv03NZrtdeszo0mahjX38ag1XwBcCr6NK41nAubXHByDyXo7G4yCUMjLZyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796754793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AS6n1Kn/F3SRK/t6qQqTA4tpHFUNM6WgffNNuXX9wqU=;
	b=qqiOymd6TtVKNQ9YfwEQWT14BTHomQXg2Yo23prUGzjeLLv+s/3anDm57+Ls3u+e/Zxx
	 OQ5GvQIFbyg5b9NbiY8DyXND5BsSaYtnuzOIwux0ic4sRqIbq+zMP/SsTQjg0OX3AEzd4
	 WfGKGApR8l7qjpgMaxy/FOpMsYkrdafqhOTJFBXuvmgxP2sjVapflYTiZy/CGVeglpXwy
	 zt5w2MvWjcc+irIOse0YTZRC6RVTmsAkWBNYu7v+N0Ig2FE2wzFTz3I+a38589J/GVQvP
	 OQA+WbsSnCGQ49GvEgEVJu/LbkAIKPZG0I+kSDyY1uw0kIcRrlEu/CQyLn8N7D/Vw8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C72C01F00A06;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754793;
	bh=AS6n1Kn/F3SRK/t6qQqTA4tpHFUNM6WgffNNuXX9wqU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fiNpkS2/6oPPDCtHjBNv7woXFrsnY9/P678H6eX73w9X883Kw3copx6FhAmt+d0bX
	 aW46f9FN/1bGKQxWXgY5E8LVBBQSmPIojqXpEVa4Ucq4jVZ0yAJYyw6ZUSL2dwNv+i
	 bKPgck2CtrCkVzpXCQd9YLj4Vzl36XWX62ZCHF44f3X3kQ6XbVEx+te31ou2WWevrd
	 KJY02Cw7Ph1R261cpU0Xg03YvIltgidn+yxAHxgbCFdjbvGyCkkyM7fNJjtj5zlQfA
	 JLr8aVPOVfTY9TCwQqL1pNRFQf2xC+wNfK2szvrX2FPzr0lk9cDJIP5kapbw4DkE7P
	 XFa0i9GUyDpVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DEEF51495;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 21:33:12 +0300
Subject: [PATCH v7 4/6] reset: Add Cortina Systems CS7542 global reset
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-cs7542-syscon-v7-4-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
In-Reply-To: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796754789; l=5781;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Y/ZozP5yZ1BH1FK/acED2gBxerQQAR3/+JwusGWn36Q=;
 b=Jy6VqMUyhn5/QBDwYArBDUUDpTEdPTOgScl7bLMVUq/7+OODUom3savvtRHyU/RbhcGTM2xS2
 X2SqQOvL9BlA4Dwf/8/Jw2APSBZna1muBZ2vpQIkl6b7qfrr3GgffhH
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index eda9c698a95f..544cb79fac33 100644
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
index 489fafd6bbe3..df183fc0a0f8 100644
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
index 000000000000..ed7a2c69eaf1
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



