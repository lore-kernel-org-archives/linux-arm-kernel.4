Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D3A606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DIIzorT2;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HlrMBDL6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=; b=DIIzorT2omBGsx
	CsfpxeieMdu5KaLrC4Rz3pZ3OtzC1pJ9EDp4AfvpVTyrr+TXmGLnoQ6BoCYG/m0BwSaG0Y20fg5rv
	z9Hn6MI1+cQFdVsxV8NGcRAdic1dyDiQvvVITPDpUeD3zOGWQW8GpUG/Ik43aCr9oYA/3JT+9nLLU
	SxMarkXA5/TYypFZxPHZOfnEQOTZIdyJquUbBlEKbEoIzdi68X7k58t7/bo/Mk1Mvfw1/PF6cSBn6
	ZRlpCyUznKfbJmC58gz5feFDS268COfYTevBYRlBnlo0nxpSyHAdRMOcHU5hELL08nd2cUJjLCJiv
	kZu4FrbF6kBOYYM/hOZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKxN-00000000jiU-1g6o;
	Thu, 17 Dec 2026 23:32:17 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKxJ-00000000jfl-3xYk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:32:16 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso40579f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550332; x=1798155132; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
        b=HlrMBDL6R89V6lM0HQUOx89xWTjND5efG2f0IccywPbO/Uga4MRyE6+B8n75HQ10qR
         l0qdK0ep4pmFG6Do5MzCqkluEYJUMOmn6RbtOTjNFEFhN8BOrYAs1cfvVB6HK1YbzA+W
         HURSkkh9+fX7YZA70w9jH4WzwJGDJnIOUpUafeu9qfng8hnqLYglsgID+5BpmaNxrKcQ
         3YmZy1Cqj4o/+AAfsuLBJrQ1/a71b2i9JlmMsKv21OC//4H6ixaLa5+NXT8NCfO+BCIx
         S3c7QG7Qs2oWhIz/WCK6m5HOxKrgIPg0rlqBVhB8RDt3a3duTm61ED/eDb6S1C+koQrz
         R1ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550332; x=1798155132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UG8cU/ynlwX/swLoI7Ch/nFXWkZe/94uEqNceeK8+No=;
        b=k7x3U31mm4GxPlgKLW6CPDcBB/FqKZJ/GWvQyTD2/aHsMlwkAVg3ojWa6meJJm+ibJ
         ThLEZCndC0fQTuE65v2DebeFILNP2f0lk7I9/uzUhmTIXC8KbI9AX0onU3QOT8nO6wCD
         nLqPS43Zdxmt/DPJWLjlAXbRo2G6doB6NaCJ4wPl38KsYxx+D7aoA64/aYK7kDT7Ou4v
         KHHsW5RP2MyG9rvQ/I7SjCLAOaKthykwwJWhy7oqxOZ2pIw+JBQ1TVCNESCVw8u8Y1kr
         nVpYTrKJtYhByS+QIIGHmtW60K3w1EVeEGBaz5NxcFLBa21zF1hVzPehAgz/sA4ERCyF
         AuXA==
X-Gm-Message-State: AB4q+uF40pDIm8LQLiyQ+C61eWdhdxIaEZzBu4sIEPkzYSgd3uDDHUyv
	bZSHURxEGwZ3HOJ9fwc0KpWntCyVyJz1OkTyE8bVXuIJhtKMcV7mmkhfu14r6RWa2BQ=
X-Gm-Gg: AZFdTZc6mzH184a+XpVaY9XuA4mkT3peTOlTEJ+m1f5ydZjp8hVvZ+ShagqQUYce8dp
	Xz1+xAD+qWkCoVMBv+9E6XFLdwQV/cnoO4lvswOOUc9sexXxor2VBWE4I7AoRDLbVQiEk25rlxO
	IohG5xVDuAY3uOjsKJr0ELC4B1/HLAfgKwG8CV9EwvDA+R8/99zxdrCFo0KM0lODFZo80+vXyXj
	kbjWBia0gXQeELd9/6x3+ddNyLPzx4XpAeKE12kFtDe6Lf7BSo/2pJs1c5VIa7mwFkODuXbHTn7
	XOSVeyovA2SAcuByQY0w2mbaAMyVRG1k8NEMi22yV6YvkmAl+qN8yffgM7UWVk88r954wYTG9lj
	jm95ovF9bvqDE0Ni4apY6vYqM1Ei+cVQfltwzollyM1rizWkvuW2HWlXTIkU1tewBv11/+dfcVQ
	M05VJ9le0gECH+6IWHTS8SweJe1stdSvVdIWkxRQZP14maBLsKljlXbh6RK0M7hXiTWQzV828dz
	yC85TPhZrh6By7gD8Tjy8knKvsIwtISjOrxPQ5vvIWu7M+IHjIYTCha8HQ/0tzrMIwIyF6Ff4HJ
	ono1wvQeiRZGUO2yZ4fzbp/q05Q3/jyiEZeFOSIN0yhi5rDLuCr6+GznS615AX9XKoECWmfzBhP
	nPg==
X-Received: by 2002:a05:6000:240e:b0:4eb:8af3:f44b with SMTP id ffacd0b85a97d-4ec1d0dd4d6mr6314059f8f.6.1797550332010;
        Thu, 17 Dec 2026 15:32:12 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:11 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Thu, 17 Dec 2026 23:31:59 +0000
Subject: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com>
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
In-Reply-To: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_153214_500253_72415B4E 
X-CRM114-Status: GOOD (  23.76  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MT8196, each interrupt of the multimedia SMMUv3 must be acknowledged in
a MediaTek wrapper, which otherwise keeps its GIC line asserted.

Add a driver for the wrapper as a chained interrupt controller. Each source
is masked through the IRQ_DIS register of the wrapper, which drops the
occurrences that come while the source is masked.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/irqchip/Kconfig           |  11 +++
 drivers/irqchip/Makefile          |   1 +
 drivers/irqchip/irq-mtk-smmu-wp.c | 175 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 187 insertions(+)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 2edf121c7841..9825745d4535 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -807,6 +807,17 @@ config MTK_IRQ
 	  system suspend and resume when the primary interrupt controller
 	  is powered down.
 
+config MTK_SMMU_WP
+	bool "MediaTek SMMU wrapper interrupt controller"
+	depends on (ARCH_MEDIATEK && ARM64) || COMPILE_TEST
+	default ARCH_MEDIATEK && ARM64
+	select IRQ_DOMAIN
+	help
+	  Support for the wrapper block that MediaTek integrates
+	  with the multimedia SMMUv3 of MT8196.
+	  The interrupts of that SMMU do not work without this
+	  driver.
+
 config WPCM450_AIC
 	bool "Nuvoton WPCM450 Advanced Interrupt Controller"
 	depends on ARCH_WPCM450
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index eb539d41251e..573b6c06fe06 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -73,6 +73,7 @@ obj-$(CONFIG_BRCMSTB_L2_IRQ)		+= irq-brcmstb-l2.o
 obj-$(CONFIG_KEYSTONE_IRQ)		+= irq-keystone.o
 obj-$(CONFIG_MIPS_GIC)			+= irq-mips-gic.o
 obj-$(CONFIG_MTK_IRQ)			+= irq-mtk-sysirq.o irq-mtk-cirq.o
+obj-$(CONFIG_MTK_SMMU_WP)		+= irq-mtk-smmu-wp.o
 obj-$(CONFIG_ARCH_DIGICOLOR)		+= irq-digicolor.o
 obj-$(CONFIG_ARCH_SA1100)		+= irq-sa11x0.o
 obj-$(CONFIG_INGENIC_IRQ)		+= irq-ingenic.o
diff --git a/drivers/irqchip/irq-mtk-smmu-wp.c b/drivers/irqchip/irq-mtk-smmu-wp.c
new file mode 100644
index 000000000000..3de2ba428c63
--- /dev/null
+++ b/drivers/irqchip/irq-mtk-smmu-wp.c
@@ -0,0 +1,175 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek SMMU wrapper interrupt controller
+ *
+ * Copyright (C) 2026 BayLibre, SAS
+ * Author: Alexandre Mergnat <amergnat@baylibre.com>
+ *
+ * The wrapper latches each SMMUv3 interrupt source in IRQ_STA and keeps its
+ * single output line asserted while a latched source is not acknowledged.
+ * An acknowledgment clears every pending occurrence of the source, so each
+ * source is handled as an edge, acknowledged before its handler reads the
+ * SMMU state. IRQ_DIS masks a source before it is latched, so an occurrence
+ * that comes while the source is masked is lost.
+ */
+
+#include <linux/bitops.h>
+#include <linux/cleanup.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/irq.h>
+#include <linux/irqchip.h>
+#include <linux/irqchip/chained_irq.h>
+#include <linux/irqdomain.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/spinlock.h>
+
+#define MTK_SMMU_WP_IRQ_STA		0x80
+#define MTK_SMMU_WP_IRQ_ACK		0x84
+#define MTK_SMMU_WP_IRQ_ACK_CNT		0x88
+#define MTK_SMMU_WP_IRQ_ACK_CNT_MASK	GENMASK(7, 0)
+#define MTK_SMMU_WP_IRQ_DIS		0x8c
+
+#define MTK_SMMU_WP_NR_IRQS		8
+
+struct mtk_smmu_wp {
+	struct device		*dev;
+	void __iomem		*base;
+	struct irq_domain	*domain;
+	raw_spinlock_t		lock;
+};
+
+static void mtk_smmu_wp_ack_source(struct mtk_smmu_wp *wp, unsigned int src)
+{
+	writel_relaxed(BIT(src), wp->base + MTK_SMMU_WP_IRQ_ACK);
+	/* Flush the posted ACK before the SMMU is read */
+	readl(wp->base + MTK_SMMU_WP_IRQ_STA);
+}
+
+static void mtk_smmu_wp_irq_ack(struct irq_data *d)
+{
+	mtk_smmu_wp_ack_source(irq_data_get_irq_chip_data(d), d->hwirq);
+}
+
+static void mtk_smmu_wp_irq_mask(struct irq_data *d)
+{
+	struct mtk_smmu_wp *wp = irq_data_get_irq_chip_data(d);
+	u32 val;
+
+	guard(raw_spinlock)(&wp->lock);
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
+	writel_relaxed(val | BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
+}
+
+static void mtk_smmu_wp_irq_unmask(struct irq_data *d)
+{
+	struct mtk_smmu_wp *wp = irq_data_get_irq_chip_data(d);
+	u32 val;
+
+	guard(raw_spinlock)(&wp->lock);
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_DIS);
+	writel_relaxed(val & ~BIT(d->hwirq), wp->base + MTK_SMMU_WP_IRQ_DIS);
+}
+
+static const struct irq_chip mtk_smmu_wp_chip = {
+	.name		= "mtk-smmu-wp",
+	.irq_ack	= mtk_smmu_wp_irq_ack,
+	.irq_mask	= mtk_smmu_wp_irq_mask,
+	.irq_unmask	= mtk_smmu_wp_irq_unmask,
+};
+
+static void mtk_smmu_wp_handler(struct irq_desc *desc)
+{
+	struct mtk_smmu_wp *wp = irq_desc_get_handler_data(desc);
+	struct irq_chip *chip = irq_desc_get_chip(desc);
+	unsigned long pending;
+	unsigned int src;
+
+	guard_chained_irq(chip, desc);
+
+	pending = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
+	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS) {
+		if (generic_handle_domain_irq(wp->domain, src)) {
+			/* Release an unused source, which would hold the line */
+			mtk_smmu_wp_ack_source(wp, src);
+			dev_warn_ratelimited(wp->dev, "unexpected source %u\n", src);
+		}
+	}
+}
+
+static int mtk_smmu_wp_map(struct irq_domain *d, unsigned int virq, irq_hw_number_t hwirq)
+{
+	irq_set_chip_and_handler(virq, &mtk_smmu_wp_chip, handle_edge_irq);
+	irq_set_chip_data(virq, d->host_data);
+	return 0;
+}
+
+static const struct irq_domain_ops mtk_smmu_wp_domain_ops = {
+	.map	= mtk_smmu_wp_map,
+	.xlate	= irq_domain_xlate_onecell,
+};
+
+static void mtk_smmu_wp_setup(struct mtk_smmu_wp *wp)
+{
+	u32 val;
+
+	/* Mask every source: they are unmasked at reset */
+	writel_relaxed(~0U, wp->base + MTK_SMMU_WP_IRQ_DIS);
+
+	/* Make each IRQ_ACK write clear every pending occurrence */
+	val = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_ACK_CNT);
+	val |= MTK_SMMU_WP_IRQ_ACK_CNT_MASK;
+	writel_relaxed(val, wp->base + MTK_SMMU_WP_IRQ_ACK_CNT);
+}
+
+static int mtk_smmu_wp_probe(struct platform_device *pdev, struct device_node *parent)
+{
+	struct irq_domain_info info = {
+		.fwnode		= dev_fwnode(&pdev->dev),
+		.size		= MTK_SMMU_WP_NR_IRQS,
+		.hwirq_max	= MTK_SMMU_WP_NR_IRQS,
+		.ops		= &mtk_smmu_wp_domain_ops,
+	};
+	struct device *dev = &pdev->dev;
+	struct mtk_smmu_wp *wp;
+	unsigned long pending;
+	unsigned int src;
+	int parent_irq;
+
+	wp = devm_kzalloc_obj(dev, *wp);
+	if (!wp)
+		return -ENOMEM;
+
+	wp->dev = dev;
+	raw_spin_lock_init(&wp->lock);
+
+	wp->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(wp->base))
+		return PTR_ERR(wp->base);
+
+	parent_irq = platform_get_irq(pdev, 0);
+	if (parent_irq < 0)
+		return parent_irq;
+
+	mtk_smmu_wp_setup(wp);
+
+	/* Release the sources that an earlier boot stage left latched */
+	pending = readl_relaxed(wp->base + MTK_SMMU_WP_IRQ_STA);
+	for_each_set_bit(src, &pending, MTK_SMMU_WP_NR_IRQS)
+		mtk_smmu_wp_ack_source(wp, src);
+
+	info.host_data = wp;
+	wp->domain = devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(wp->domain))
+		return PTR_ERR(wp->domain);
+
+	irq_set_chained_handler_and_data(parent_irq, mtk_smmu_wp_handler, wp);
+
+	return 0;
+}
+
+IRQCHIP_PLATFORM_DRIVER_BEGIN(mtk_smmu_wp)
+IRQCHIP_MATCH("mediatek,mt8196-mm-smmu-wp", mtk_smmu_wp_probe)
+IRQCHIP_PLATFORM_DRIVER_END(mtk_smmu_wp)

-- 
2.43.0


