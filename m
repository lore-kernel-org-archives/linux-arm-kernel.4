Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42FB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=15yqSPv6;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Rx7sDwFs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Muv5DH6dfg1QeqLTnByagHtpIy+AZ7CK5gTdnbRZHOQ=; b=15yqSPv6A6Pfln
	ocKO6wh/fwRi+5VAbQNBKUBDRW13DRdd5Cbxq47wywuLUI9EBqBmhNZifaLEP7YsPuyqA3QTq2gLx
	WgWlgwbC4CL4IRACgkgt9AFIk8ytpPsQs/9GxLHf7tYEwYwkOl5QDv4Xgs8plOZ3YrVFsBVX7zXMq
	h9VoOenv37vxeKRMsDRGRqjzNTEaJhWJ381dxAUj/FP0KZaXrlUkcvo+J1GhqWO9vSYSa+N+rGicY
	zqAeeUzqVtGD7BERwMH2kIIHm+rUX7EDZq0kf2zEGYi1l0Gk6pueuqucfwYM6DC3AMM+YhQn8BBzv
	T7mUtSjFSRL2r8ygOy7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZVD-0000000E8J3-1Lf2;
	Thu, 10 Dec 2026 08:27:47 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZVA-0000000E8HO-01Vd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:27:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Muv5DH6dfg1QeqLTnByagHtpIy+AZ7CK5gTdnbRZHOQ=; b=Rx7sDwFs8KA2Tx6dguM8paTRRb
	zJmFwwZi2jkaJKRBZ2ZKf7U1becII375TwNIr99oyWiP9CjUu0/T0LIPTTvRWu2K8R2wGLT9ztmEN
	nKTFMTBHzpEw1QX4wN/W31njo1klxORbsP0WWk24zfIj7dwkj36dmQ7s6b26jNqZV1yhXpupxsSAR
	evdT0n0JzsxeqovMprf2gis6btGJlC/CWTOgJaurtRI44CUEH7x9bqZmcIZ9DdMCqERwv1LfGcljH
	zxCq7TgXqzrbNFpJgi0I9e1j8Gom5Dn3jDF0SAc1cT1F3WMVh5xVRVOj3j8cJgs9MXDTHhnpTwup8
	ZzBJq9QQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZV1-000Osg-2k;
	Thu, 10 Dec 2026 08:27:36 +0000
From: Emfox Zhou <emfox@debian.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] clk: mstar: add the M7642 eMMC PLL driver
Date: Thu, 10 Dec 2026 16:27:10 +0800
Message-ID: <20261210082710.7-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210082710.7-1-emfox@debian.org>
References: <20261210082710.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_002744_274561_5FB64FD5 
X-CRM114-Status: GOOD (  33.01  )
X-Spam-Score: -4.4 (----)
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

The PLL offers discrete frequencies, not a continuous divider: it is
programmed from a table of sixteen settings.

The gate lives in CLKGEN0, so the binding takes two register ranges.

Tested on the FFALCON 65S535D Pro (M7642, arm64) with 7.4-rc6: the clock
appears in clk_summary, reports 200000000 Hz, hardware enable reads back as
Y from the gate bit, and eMMC throughput is unchanged.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/clk/mstar/Kconfig              |  10 +
 drivers/clk/mstar/Makefile             |   1 +
 drivers/clk/mstar/clk-m7642-emmc-pll.c | 304 +++++++++++++++++++++++++
 3 files changed, 315 insertions(+)
 create mode 100644 drivers/clk/mstar/clk-m7642-emmc-pll.c

diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
index b9bcb5e02814..de3f5d254155 100644
--- a/drivers/clk/mstar/Kconfig
+++ b/drivers/clk/mstar/Kconfig
@@ -14,3 +14,13 @@ config MSTAR_MSC313_MPLL
 	help
 	  Support for the MPLL PLL and dividers block present on
 	  MStar/Sigmastar SoCs.
+
+config MSTAR_M7642_EMMC_PLL
+	bool "MStar M7642 eMMC PLL driver"
+	depends on ARCH_MSTAR || COMPILE_TEST
+	help
+	  Support for the eMMC PLL on the MStar M7642 SoC.  The block has no
+	  continuous frequency control: it is programmed from a table of
+	  enumerated settings.
+
+	  Say M here if you have an M7642 based board.
diff --git a/drivers/clk/mstar/Makefile b/drivers/clk/mstar/Makefile
index 17d97eedcd36..1513aecad94b 100644
--- a/drivers/clk/mstar/Makefile
+++ b/drivers/clk/mstar/Makefile
@@ -5,3 +5,4 @@
 
 obj-$(CONFIG_MSTAR_MSC313_CPUPLL) += clk-msc313-cpupll.o
 obj-$(CONFIG_MSTAR_MSC313_MPLL) += clk-msc313-mpll.o
+obj-$(CONFIG_MSTAR_M7642_EMMC_PLL) += clk-m7642-emmc-pll.o
diff --git a/drivers/clk/mstar/clk-m7642-emmc-pll.c b/drivers/clk/mstar/clk-m7642-emmc-pll.c
new file mode 100644
index 000000000000..ef8634471ba8
--- /dev/null
+++ b/drivers/clk/mstar/clk-m7642-emmc-pll.c
@@ -0,0 +1,304 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MStar M7642 eMMC PLL clock.
+ *
+ * The PLL offers discrete frequencies, not a continuous divider: it is
+ * programmed from a table of sixteen settings, each an integer part, a 16-bit
+ * fractional part and a post divider.
+ *
+ * Byte offsets in the PLL bank: 0x10 feedback divider, 0x14 post divider,
+ * 0x18 reset, 0x1c test, 0x60 fractional part, 0x64 integer part.
+ *
+ * The gate is in CLKGEN0, so it is a second register range.
+ */
+
+#include <linux/clk-provider.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+
+#define M7642_PLL_FBDIV		0x10
+#define M7642_PLL_PDIV		0x14
+#define M7642_PLL_RESET		0x18
+#define M7642_PLL_TEST		0x1c
+#define M7642_PLL_DDFSET_LO	0x60
+#define M7642_PLL_DDFSET_HI	0x64
+
+#define M7642_PLL_FBDIV_VAL	6
+#define M7642_PLL_PDIV_MASK	GENMASK(2, 0)
+#define M7642_PLL_RESET_BIT	BIT(0)
+#define M7642_PLL_TEST_BIT	BIT(10)
+#define M7642_PLL_SETTLE_US	100
+
+/*
+ * Gate: CLKGEN0 register index 0x64, i.e. byte offset 0x190 in that window
+ * (0x64 << 2).  Bit 6 selects the PLL as the eMMC clock source.
+ */
+#define M7642_CKG_EMMC_PLL	BIT(6)
+
+struct m7642_pll_setting {
+	unsigned long	rate;
+	u8		ddfset_hi;
+	u16		ddfset_lo;
+	u8		pdiv;
+};
+
+/*
+ * The 200 MHz row was read back from a running board; the others come from the
+ * programming table and have not been checked against hardware.
+ */
+static const struct m7642_pll_setting m7642_pll_table[] = {
+	{ 200000000, 0x24, 0x03d8, 1 },
+	{ 160000000, 0x2b, 0x3333, 1 },
+	{ 140000000, 0x31, 0x5f15, 1 },
+	{ 120000000, 0x39, 0x9999, 1 },
+	{ 100000000, 0x45, 0x1eb8, 1 },
+	{  86000000, 0x28, 0x2fa0, 2 },
+	{  80000000, 0x2b, 0x3333, 2 },
+	{  72000000, 0x30, 0x0000, 2 },
+	{  62000000, 0x37, 0xbdef, 2 },
+	{  52000000, 0x42, 0x7627, 2 },
+	{  48000000, 0x48, 0x0000, 2 },
+	{  40000000, 0x2b, 0x3333, 4 },
+	{  36000000, 0x30, 0x0000, 4 },
+	{  32000000, 0x36, 0x0000, 4 },
+	{  27000000, 0x40, 0x0000, 4 },
+	{  20000000, 0x2b, 0x3333, 7 },
+};
+
+struct m7642_pll {
+	void __iomem			*base;
+	void __iomem			*gate;
+	struct clk_hw			hw;
+};
+
+static inline struct m7642_pll *to_m7642_pll(struct clk_hw *hw)
+{
+	return container_of(hw, struct m7642_pll, hw);
+}
+
+/* NULL when the PLL cannot produce that rate. */
+static const struct m7642_pll_setting *m7642_pll_find(unsigned long rate)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(m7642_pll_table); i++)
+		if (m7642_pll_table[i].rate == rate)
+			return &m7642_pll_table[i];
+	return NULL;
+}
+
+/**
+ * m7642_pll_recalc_rate - Report the rate the block is programmed to
+ * @hw: clock whose rate is wanted
+ * @parent_rate: crystal rate, reported back when the row is unknown
+ *
+ * The row is recovered from the fractional and post divider registers, so
+ * this only reads the block.  A row the table does not describe -- the
+ * bootloader may have left one -- is reported as @parent_rate; zero would
+ * claim the clock runs at no frequency at all.
+ *
+ * Context: Any context.
+ * Return: the rate in Hz.
+ */
+static unsigned long m7642_pll_recalc_rate(struct clk_hw *hw,
+					   unsigned long parent_rate)
+{
+	struct m7642_pll *pll = to_m7642_pll(hw);
+	u32 lo = readl(pll->base + M7642_PLL_DDFSET_LO);
+	u32 hi = readl(pll->base + M7642_PLL_DDFSET_HI);
+	u32 pdiv = readl(pll->base + M7642_PLL_PDIV) & M7642_PLL_PDIV_MASK;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(m7642_pll_table); i++) {
+		const struct m7642_pll_setting *s = &m7642_pll_table[i];
+
+		if (s->ddfset_hi == (hi & 0xff) && s->ddfset_lo == (lo & 0xffff) &&
+		    s->pdiv == pdiv)
+			return s->rate;
+	}
+
+	return parent_rate;
+}
+
+/**
+ * m7642_pll_determine_rate - Confirm a rate is one the block can produce
+ * @hw: clock being asked
+ * @req: request whose rate is checked, left unchanged when accepted
+ *
+ * Only exact table matches are accepted.  Answering with the nearest supported
+ * rate instead would change the timing of whoever asked, and this clock drives
+ * an eMMC card.
+ *
+ * Return: 0 if @req->rate names a table row, -EINVAL otherwise.
+ */
+static int m7642_pll_determine_rate(struct clk_hw *hw,
+				    struct clk_rate_request *req)
+{
+	const struct m7642_pll_setting *s = m7642_pll_find(req->rate);
+
+	if (!s)
+		return -EINVAL;
+
+	req->rate = s->rate;
+	return 0;
+}
+
+/**
+ * m7642_pll_set_rate - Program one table row into the PLL
+ * @hw: clock being changed
+ * @rate: row to program, must be one m7642_pll_find() accepts
+ * @parent_rate: crystal rate, unused because the rows are absolute
+ *
+ * Reprogramming the PLL while it drives the card corrupts the eMMC clock, so
+ * the clock is registered with CLK_SET_RATE_GATE and clk_set_rate() returns
+ * -EBUSY while it is enabled.  The gate itself is not touched here: the caller
+ * owns the disable / set / enable sequence.  The reset and settle delay are
+ * part of the row change.
+ *
+ * Context: Any context, but the caller must have disabled the clock.
+ * Return: 0 on success, -EINVAL if @rate is not a table row.
+ */
+static int m7642_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+			      unsigned long parent_rate)
+{
+	struct m7642_pll *pll = to_m7642_pll(hw);
+	const struct m7642_pll_setting *s = m7642_pll_find(rate);
+
+	if (!s)
+		return -EINVAL;
+
+	/* Reset first: a write into a running PLL does not latch. */
+	writel(M7642_PLL_RESET_BIT, pll->base + M7642_PLL_RESET);
+	writel(0, pll->base + M7642_PLL_RESET);
+
+	writel(s->ddfset_hi, pll->base + M7642_PLL_DDFSET_HI);
+	writel(s->ddfset_lo, pll->base + M7642_PLL_DDFSET_LO);
+
+	writel(M7642_PLL_FBDIV_VAL, pll->base + M7642_PLL_FBDIV);
+
+	writel((readl(pll->base + M7642_PLL_PDIV) & ~M7642_PLL_PDIV_MASK) |
+	       (s->pdiv & M7642_PLL_PDIV_MASK),
+	       pll->base + M7642_PLL_PDIV);
+
+	/*
+	 * Only the 20 MHz row needs the test bit; every other row clears it, so
+	 * the bit is derived from the row rather than remembered in the table.
+	 */
+	if (s->rate == 20000000)
+		writel(readl(pll->base + M7642_PLL_TEST) | M7642_PLL_TEST_BIT,
+		       pll->base + M7642_PLL_TEST);
+	else
+		writel(readl(pll->base + M7642_PLL_TEST) & ~M7642_PLL_TEST_BIT,
+		       pll->base + M7642_PLL_TEST);
+
+	udelay(M7642_PLL_SETTLE_US);
+
+	return 0;
+}
+
+/*
+ * The gate lives in CLKGEN0, not in the PLL block: bit 6 selects the PLL as
+ * the eMMC clock source.  Reprogramming the PLL while it drives the card is
+ * not safe, so callers disable, set the rate and enable again.  Without an
+ * enable op clk_prepare_enable() would do nothing and the controller would keep
+ * running on whatever clock source the bootloader picked.
+ */
+static int m7642_pll_enable(struct clk_hw *hw)
+{
+	struct m7642_pll *pll = to_m7642_pll(hw);
+
+	writel(readl(pll->gate) | M7642_CKG_EMMC_PLL, pll->gate);
+	return 0;
+}
+
+static void m7642_pll_disable(struct clk_hw *hw)
+{
+	struct m7642_pll *pll = to_m7642_pll(hw);
+
+	writel(readl(pll->gate) & ~M7642_CKG_EMMC_PLL, pll->gate);
+}
+
+static int m7642_pll_is_enabled(struct clk_hw *hw)
+{
+	struct m7642_pll *pll = to_m7642_pll(hw);
+
+	return !!(readl(pll->gate) & M7642_CKG_EMMC_PLL);
+}
+
+/* The crystal the rows are derived from, resolved from the clocks property. */
+static const struct clk_parent_data m7642_pll_parent = { .index = 0 };
+
+static const struct clk_ops m7642_pll_ops = {
+	.recalc_rate	= m7642_pll_recalc_rate,
+	.determine_rate	= m7642_pll_determine_rate,
+	.set_rate	= m7642_pll_set_rate,
+	.enable		= m7642_pll_enable,
+	.disable	= m7642_pll_disable,
+	.is_enabled	= m7642_pll_is_enabled,
+};
+
+static int m7642_pll_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk_init_data init = { };
+	struct m7642_pll *pll;
+	const char *name;
+	int ret;
+
+	pll = devm_kzalloc(dev, sizeof(*pll), GFP_KERNEL);
+	if (!pll)
+		return -ENOMEM;
+
+	pll->base = devm_platform_ioremap_resource_byname(pdev, "pll");
+	if (IS_ERR(pll->base))
+		return PTR_ERR(pll->base);
+
+	pll->gate = devm_platform_ioremap_resource_byname(pdev, "gate");
+	if (IS_ERR(pll->gate))
+		return PTR_ERR(pll->gate);
+
+	name = devm_kstrdup(dev, dev_name(dev), GFP_KERNEL);
+	if (!name)
+		return -ENOMEM;
+
+	init.name = name;
+	init.ops = &m7642_pll_ops;
+	/*
+	 * The PLL must not be reprogrammed while it is driving the card: refuse
+	 * clk_set_rate() while the clock is enabled instead of trusting callers to
+	 * disable it first.
+	 */
+	init.flags = CLK_SET_RATE_GATE;
+	init.parent_data = &m7642_pll_parent;
+	init.num_parents = 1;
+	pll->hw.init = &init;
+
+	ret = devm_clk_hw_register(dev, &pll->hw);
+	if (ret)
+		return ret;
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &pll->hw);
+}
+
+static const struct of_device_id m7642_pll_of_match[] = {
+	{ .compatible = "mstar,m7642-emmc-pll" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, m7642_pll_of_match);
+
+static struct platform_driver m7642_pll_driver = {
+	.probe	= m7642_pll_probe,
+	.driver	= {
+		.name		= "mstar-m7642-emmc-pll",
+		.of_match_table	= m7642_pll_of_match,
+	},
+};
+module_platform_driver(m7642_pll_driver);
+
+MODULE_AUTHOR("Emfox Zhou <emfox@debian.org>");
+MODULE_DESCRIPTION("MStar M7642 eMMC PLL clock");
+MODULE_LICENSE("GPL");

