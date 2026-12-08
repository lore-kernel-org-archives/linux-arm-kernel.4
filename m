Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F0E606A698
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Es623AL2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAxv2hwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=waeKvF7UiXnMN9LA2BLHObcjB0MSQIyuc41KwZ2OdkM=; b=Es623AL2+ZorPgPyBBjM+BH43/
	oDGlg8ux9cpakzGrKtNONtJDlsddIEBNt3EV2teCL8pdVdQ37ZOkgc/mie853GmSKgxyyzJ6+6f52
	vTzcdXz9YDECjVFDdd1cQtFLxDVYjxasnD7n3CP8rig7zJB8P9IwiUTPwEJgQXoTpLNx8sVBGyVkH
	4xaFy9YFFMjNSAhWQL3NeelSqrZSeFK087iznebwWPqibi8aOsyMG15YLv9wCJMu4y9aAkD+wAX8b
	EhL+gZRrbxbslz6umfx1o2aJWMiwH6mGQcF/qchRSZ0181lqf4MeQbMh4oPzIraWBdZtVs2yxtayg
	AkIeri7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb003-00000009zDA-2ti3;
	Tue, 08 Dec 2026 18:33:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb001-00000009zCL-3FD6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:33:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86F1E42241;
	Tue,  8 Dec 2026 18:33:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796754793;
	b=Jx2gqkVdomhkcF//SW5iyI81rTYf9IFvOY3+mR+F8uJqTc5cq+iP97q0OYWBa+tCR6pC
	 4hJ2sSpjWQg0Ohq/mD8RRs0IL451PVWj8PxVdFTbxR4CYs1KT014I0nC8ohc7C39BN1Ex
	 UUG6JzPrhzVzamh5pM85+seyvFpIHyl06b53iKl3U5pxWrApN6TJFhnn0rY9I/SoQZ8Tq
	 nj73BNENVxIhyFhBCDUR4i4hGXEj+FUdgJ4lSKKzGPEuhQhND3zjudilCTifJXm15MR0H
	 zgCvG9LClO9ZwZ6+gcQ/V9e/WqNLEuRADqyEmeKdjHgodQJBDIR9F6bu7llo8in+4GQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796754793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=waeKvF7UiXnMN9LA2BLHObcjB0MSQIyuc41KwZ2OdkM=;
	b=rK2vMxt2zQhQ44uu+4BkPDZP5JmLapxCbCMo527UrGSNJpa6+IGsZyoYSA6ikg9GzQ06
	 0cNSYF13K/3pLrJckhC6tvbhxK1aEIYVy+bsCdeDeAGqHz/4Rdpo6iSRI+1LWjl+0tIiM
	 Xrf99YKwA4/IWDQGw+zW75Nl3QZb/kVCJXRVbdTHDsxTPbLfH423wkwo3sbIPM8U35Px+
	 NF2q+FGa6EPGFJg1sjUqCeDqjznyByFiZaSEcRfnDC8jDqBqdwXPmxbSLF7GiZCEbnbXX
	 +GFln6sVBYNF6d9J1ngbtTs6ug/DgISlVxz8KzCq2COyppulgTTHUn/SN6oq51ndPnQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C2D01F00A15;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754793;
	bh=waeKvF7UiXnMN9LA2BLHObcjB0MSQIyuc41KwZ2OdkM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JAxv2hwzowwX2p+yxBq3Z8QfSTMq5THwm5kdGgJRQc6VAhljI8W7ecZGYJs1afApu
	 Fx5fPaWQlrMwUxxDVPMK3TCPiA6rUVCjM1UeVXJDl42HxjzAGKD8CK3Rn0h9rWaVj0
	 a33znC2HEfLMqzlW95rIHd3G1QA+oDCUAiyBihaYyEWhGMm5S/VlVJegyeNS8tolSW
	 GW3wUnRD27nzd45Y1YuEEm5HoatjCZbj964TueCADAaQ495vPazY4es9PgGqBMy3O2
	 8mQ6TupSCTYDtv8/582lHC8pR9yjaGJDKlmNMwqcu2R71GdBrrVuFXKMtTQImulLyK
	 G0FUOpAvqmVSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 232B451491;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 21:33:11 +0300
Subject: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796754789; l=7209;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Bu2NOYNRHBTD5agK/pkdliqeDb4My1L4SZYML5MP4lw=;
 b=wLvTd4vL83bfZzEs4xxKfI8sYtl3QRTFox6nq00srz7FCl9lSDZ6gadZaMqxh05dVxTgtrEcY
 GxtQid8pfTMA93pBontTo9PFNQcdD+7y2m3mGS+z5O76JQIAHJKzqLr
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

Register the strap-selected APB clock early so the Cortex-A9 timers
can use it during time initialization. Register CPU and AXI clocks
at platform probe and defer lookups until both are available.

The rates are the seven hardware modes reported by the vendor
kernel and bootloader. The upstream mapping is limited to these
outputs until the parents of the PCIe clock gates are known.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/clk/Kconfig      |  12 ++++
 drivers/clk/Makefile     |   1 +
 drivers/clk/clk-cs7542.c | 172 +++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 185 insertions(+)

diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 37a8e35d4178..b0eca3bf216e 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -66,6 +66,18 @@ config COMMON_CLK_APPLE_NCO
 	  found on Apple SoCs such as t8103 (M1). The blocks are typically
 	  generators of audio clocks.
 
+config COMMON_CLK_CS7542
+	bool "Cortina Systems CS7542 clocks" if COMPILE_TEST && !ARCH_CORTINA_ACCESS
+	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST
+	depends on OF && HAS_IOMEM
+	default ARCH_CORTINA_ACCESS
+	select MFD_SYSCON
+	help
+	  Provide the APB, CPU and AXI clock rates selected by the boot
+	  straps on the Cortina CS7542 SoC. The Cortex-A9 timer needs its
+	  APB clock before platform devices probe. CPU and AXI are
+	  registered when the clock controller platform device probes.
+
 config COMMON_CLK_MAX77686
 	tristate "Clock driver for Maxim 77620/77686/77802 MFD"
 	depends on MFD_MAX77686 || MFD_MAX77620 || COMPILE_TEST
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 52d138d4ffc8..340cc55bbcb7 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -66,6 +66,7 @@ obj-$(CONFIG_COMMON_CLK_CDCE706)	+= clk-cdce706.o
 obj-$(CONFIG_COMMON_CLK_CDCE925)	+= clk-cdce925.o
 obj-$(CONFIG_ARCH_CLPS711X)		+= clk-clps711x.o
 obj-$(CONFIG_COMMON_CLK_CS2000_CP)	+= clk-cs2000-cp.o
+obj-$(CONFIG_COMMON_CLK_CS7542)		+= clk-cs7542.o
 obj-$(CONFIG_COMMON_CLK_EP93XX)		+= clk-ep93xx.o
 obj-$(CONFIG_ARCH_SPARX5)		+= clk-sparx5.o
 obj-$(CONFIG_COMMON_CLK_EN7523)		+= clk-en7523.o
diff --git a/drivers/clk/clk-cs7542.c b/drivers/clk/clk-cs7542.c
new file mode 100644
index 000000000000..e97024549fa8
--- /dev/null
+++ b/drivers/clk/clk-cs7542.c
@@ -0,0 +1,172 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Cortina Systems CS7542 global clocks. */
+
+#include <linux/bitfield.h>
+#include <linux/clk-provider.h>
+#include <linux/err.h>
+#include <linux/init.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/printk.h>
+#include <linux/regmap.h>
+#include <linux/smp.h>
+
+#include <dt-bindings/clock/cortina,cs7542-clock.h>
+
+#define CS7542_GLOBAL_STRAP	0x0c
+#define CS7542_STRAP_SPEED	GENMASK(3, 1)
+#define CS7542_NUM_CLKS		3
+
+/* Rates from the GPL vendor kernel's get_platform_clk(). */
+static const unsigned long cs7542_rates[][CS7542_NUM_CLKS] = {
+	/* APB, CPU, AXI */
+	{ 100000000, 400000000, 133333333 },
+	{ 100000000, 600000000, 150000000 },
+	{ 100000000, 700000000, 140000000 },
+	{ 100000000, 800000000, 160000000 },
+	{ 100000000, 900000000, 150000000 },
+	{ 150000000, 750000000, 150000000 },
+	{ 170000000, 850000000, 141666667 },
+};
+
+static const char * const cs7542_clock_names[] = {
+	[CS7542_CLK_APB] = "cs7542-apb",
+	[CS7542_CLK_CPU] = "cs7542-cpu",
+	[CS7542_CLK_AXI] = "cs7542-axi",
+};
+
+struct cs7542_clocks {
+	struct clk_hw *hws[CS7542_NUM_CLKS];
+	struct device_node *np;
+	unsigned int speed;
+	bool late_ready;
+};
+
+/* The clocks are fixed SoC resources and share the early timer lifetime. */
+static struct cs7542_clocks cs7542_clk_data;
+
+static struct clk_hw *cs7542_clk_get(struct of_phandle_args *spec, void *data)
+{
+	struct cs7542_clocks *ctl = data;
+	unsigned int id;
+
+	if (spec->args_count != 1)
+		return ERR_PTR(-EINVAL);
+	id = spec->args[0];
+	if (id >= ARRAY_SIZE(ctl->hws))
+		return ERR_PTR(-EINVAL);
+	/* Pair with publication of the complete late clock set in probe. */
+	if (id != CS7542_CLK_APB && !smp_load_acquire(&ctl->late_ready))
+		return ERR_PTR(-EPROBE_DEFER);
+
+	return ctl->hws[id];
+}
+
+static void __init cs7542_clk_init(struct device_node *np)
+{
+	struct cs7542_clocks *ctl = &cs7542_clk_data;
+	struct device_node *parent __free(device_node) = of_get_parent(np);
+	unsigned int strap, speed;
+	struct regmap *map;
+	struct clk_hw *apb;
+	int ret;
+
+	if (ctl->np)
+		return;
+	if (!parent) {
+		pr_err("%pOF: missing parent syscon\n", np);
+		return;
+	}
+
+	map = syscon_node_to_regmap(parent);
+	if (IS_ERR(map)) {
+		pr_err("%pOF: cannot get global regmap: %ld\n", np, PTR_ERR(map));
+		return;
+	}
+
+	ret = regmap_read(map, CS7542_GLOBAL_STRAP, &strap);
+	if (ret) {
+		pr_err("%pOF: cannot read clock strap: %d\n", np, ret);
+		return;
+	}
+
+	speed = FIELD_GET(CS7542_STRAP_SPEED, strap);
+	if (speed >= ARRAY_SIZE(cs7542_rates)) {
+		pr_err("%pOF: unsupported clock strap %u\n", np, speed);
+		return;
+	}
+
+	apb = clk_hw_register_fixed_rate(NULL, cs7542_clock_names[CS7542_CLK_APB],
+					 NULL, 0, cs7542_rates[speed][CS7542_CLK_APB]);
+	if (IS_ERR(apb)) {
+		pr_err("%pOF: cannot register APB clock: %ld\n", np, PTR_ERR(apb));
+		return;
+	}
+
+	ctl->hws[CS7542_CLK_APB] = apb;
+	ret = of_clk_add_hw_provider(np, cs7542_clk_get, ctl);
+	if (ret) {
+		clk_hw_unregister_fixed_rate(apb);
+		ctl->hws[CS7542_CLK_APB] = NULL;
+		pr_err("%pOF: cannot register clock provider: %d\n", np, ret);
+		return;
+	}
+
+	ctl->speed = speed;
+	ctl->np = np;
+}
+
+CLK_OF_DECLARE_DRIVER(cs7542_clk, "cortina,cs7542-clock", cs7542_clk_init);
+
+static int cs7542_clk_probe(struct platform_device *pdev)
+{
+	struct cs7542_clocks *ctl = &cs7542_clk_data;
+	struct device *dev = &pdev->dev;
+	int i, ret;
+
+	if (!ctl->np || dev->of_node != ctl->np)
+		return dev_err_probe(dev, -ENODEV, "missing early APB provider\n");
+	if (READ_ONCE(ctl->late_ready))
+		return 0;
+
+	for (i = CS7542_CLK_CPU; i < CS7542_NUM_CLKS; i++) {
+		struct clk_hw *hw;
+
+		hw = clk_hw_register_fixed_rate(NULL, cs7542_clock_names[i], NULL,
+						0, cs7542_rates[ctl->speed][i]);
+		if (IS_ERR(hw)) {
+			ret = PTR_ERR(hw);
+			goto err_unregister_rates;
+		}
+		ctl->hws[i] = hw;
+	}
+
+	/* Make the completed set visible to concurrent clock consumers. */
+	smp_store_release(&ctl->late_ready, true);
+
+	return 0;
+
+err_unregister_rates:
+	while (i-- > CS7542_CLK_CPU) {
+		clk_hw_unregister_fixed_rate(ctl->hws[i]);
+		ctl->hws[i] = NULL;
+	}
+
+	return dev_err_probe(dev, ret, "cannot register late clocks\n");
+}
+
+static const struct of_device_id cs7542_clk_of_match[] = {
+	{ .compatible = "cortina,cs7542-clock" },
+	{ }
+};
+
+static struct platform_driver cs7542_clk_driver = {
+	.probe = cs7542_clk_probe,
+	.driver = {
+		.name = "cs7542-clock",
+		.of_match_table = cs7542_clk_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+builtin_platform_driver(cs7542_clk_driver);

-- 
2.53.0



