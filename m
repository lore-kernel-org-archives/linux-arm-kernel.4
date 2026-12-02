Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA93606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N0vims7y;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=rQwukrvB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eegBFPSug+Yspw7nsjEWMM8kwxhmrMfrIf6/nAaa5iA=; b=N0vims7ytLdhPK
	HL/YUe3G24FFl7/pRKlp5Mji8XGXUhmMw2pH5L5SygO3McQ5/Jsk/AyY/fTMgnD3I8JkWIf5Dshgb
	UabwGXELWN7zA2SWbV1Y9NNencm3ic71Lahs+pTKDIjDZ/yCGGQbIl6dZQ+3nLy+FWks7xnPF5SkK
	F1pz+O9z4nH/4VEsZvmMiy1zGCZmin4UAfq/4Nv2pIM5Xat/RWGw9Uuw2R8bXf55Zi80Yd9X3C77M
	RqJaG50UbB8vNRDaICXaGlm/qE2UN9rmkSbtyrdUGroCHtFE5p/jaCYRsQAo7+A6eKJ9ORauoiTwg
	iGr0ZZ/Y0Kjn64QbjSkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhK5-0000000B6Yh-2li8;
	Wed, 02 Dec 2026 10:12:25 +0000
Received: from mail.tipi-net.de ([194.13.80.246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJy-0000000B6Kt-1nF1;
	Wed, 02 Dec 2026 10:12:22 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E28F6A52F7;
	Wed, 02 Dec 2026 11:12:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796206331; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eegBFPSug+Yspw7nsjEWMM8kwxhmrMfrIf6/nAaa5iA=;
	b=rQwukrvB5NVrZI2NzV7ttDuPr1NNWcOH5UQTlhPeWjjt8F4QOeP7dsuwZ3ZGya4+fSIJDR
	Ov3M1cSvK4y13O61nx73EedkwjM3Z/fcUcuQTfto71JYGRmC4kUcsk5Zm9HqSdNUWMtMCi
	vtMBpvpyK5aPe9Uimli3nJwByS6ckNHNK/XHl/vHcCtaXr3tAnOQO9xTVtdLb1glElSu0B
	84aVA1lrFjQ8q9cfwkd3sKiJUBD/KNj7m7IzLQBtWLoh+h/2zJaTm2Xvf7bCiGl8o6Da0o
	y4CofAfeI3dsCESrJf/mzOyXHOqQ7udrsLcYVX4zLN44bwm0OTpE1/ADBLhIIg==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Wed, 02 Dec 2026 11:12:05 +0100
Subject: [PATCH 2/3] irqchip/bcm2712-mip: Support multiple MSI ranges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nb-bcm2712-mip-msi-ranges-v1-2-eb3db393f2e2@tipi-net.de>
References: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
In-Reply-To: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021218_991571_80CBC841 
X-CRM114-Status: GOOD (  20.45  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
single msi-ranges entry can only describe part of a MIP. Accept one
entry per contiguous run, in output order, and look up the SPI for each
message.

brcm,msi-offset keeps its meaning for the existing single range and is
rejected when more than one range is given.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 drivers/irqchip/irq-bcm2712-mip.c | 105 +++++++++++++++++++++++++-------------
 1 file changed, 69 insertions(+), 36 deletions(-)

diff --git a/drivers/irqchip/irq-bcm2712-mip.c b/drivers/irqchip/irq-bcm2712-mip.c
index 5a13bb4c18f6..c05932dc7b12 100644
--- a/drivers/irqchip/irq-bcm2712-mip.c
+++ b/drivers/irqchip/irq-bcm2712-mip.c
@@ -26,12 +26,14 @@
 #define MIP_INT_STATUSL_VPU	0xa0
 #define MIP_INT_STATUSH_VPU	0xb0
 
+#define MIP_NUM_IRQS		64
+
 /**
  * struct mip_priv - MSI-X interrupt controller data
  * @lock:	Used to protect bitmap alloc/free
  * @base:	Base address of MMIO area
  * @msg_addr:	PCIe MSI-X address
- * @msi_base:	MSI base
+ * @parent_irqs:	GIC SPI numbers indexed by MIP message data
  * @num_msis:	Count of MSIs
  * @msi_offset:	MSI offset
  * @bitmap:	A bitmap for hwirqs
@@ -42,7 +44,7 @@ struct mip_priv {
 	spinlock_t		lock;
 	void __iomem		*base;
 	u64			msg_addr;
-	u32			msi_base;
+	u32			parent_irqs[MIP_NUM_IRQS];
 	u32			num_msis;
 	u32			msi_offset;
 	unsigned long		*bitmap;
@@ -74,10 +76,9 @@ static int mip_alloc_hwirq(struct mip_priv *mip, unsigned int nr_irqs)
 	unsigned long hwirq;
 
 	guard(spinlock)(&mip->lock);
-	hwirq = bitmap_find_next_zero_area_off(mip->bitmap, mip->num_msis, 0,
-					       nr_irqs, roundup_pow_of_two(nr_irqs) - 1,
-					       mip->msi_offset);
-	if (hwirq >= mip->num_msis)
+	hwirq = bitmap_find_next_zero_area(mip->bitmap, MIP_NUM_IRQS, 0, nr_irqs,
+					   roundup_pow_of_two(nr_irqs) - 1);
+	if (hwirq >= MIP_NUM_IRQS)
 		return -ENOSPC;
 
 	bitmap_set(mip->bitmap, hwirq, nr_irqs);
@@ -96,7 +97,7 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
 {
 	struct mip_priv *mip = domain->host_data;
 	struct irq_fwspec fwspec = {0};
-	unsigned int hwirq, i;
+	unsigned int hwirq, i, allocated = 0;
 	struct irq_data *irqd;
 	int irq, ret;
 
@@ -104,21 +105,24 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
 	if (irq < 0)
 		return irq;
 
-	hwirq = irq + mip->msi_offset;
+	hwirq = irq;
 
 	fwspec.fwnode = domain->parent->fwnode;
 	fwspec.param_count = 3;
 	fwspec.param[0] = 0;
-	fwspec.param[1] = hwirq + mip->msi_base;
 	fwspec.param[2] = IRQ_TYPE_EDGE_RISING;
 
-	ret = irq_domain_alloc_irqs_parent(domain, virq, nr_irqs, &fwspec);
-	if (ret)
-		goto err_free_hwirq;
-
 	for (i = 0; i < nr_irqs; i++) {
+		fwspec.param[1] = mip->parent_irqs[hwirq + i];
+		ret = irq_domain_alloc_irqs_parent(domain, virq + i, 1, &fwspec);
+		if (ret)
+			goto err_free;
+		allocated++;
+
 		irqd = irq_domain_get_irq_data(domain->parent, virq + i);
-		irqd->chip->irq_set_type(irqd, IRQ_TYPE_EDGE_RISING);
+		ret = irqd->chip->irq_set_type(irqd, IRQ_TYPE_EDGE_RISING);
+		if (ret)
+			goto err_free;
 
 		ret = irq_domain_set_hwirq_and_chip(domain, virq + i, hwirq + i,
 						    &mip_middle_irq_chip, mip);
@@ -133,8 +137,8 @@ static int mip_middle_domain_alloc(struct irq_domain *domain, unsigned int virq,
 	return 0;
 
 err_free:
-	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
-err_free_hwirq:
+	if (allocated)
+		irq_domain_free_irqs_parent(domain, virq, allocated);
 	mip_free_hwirq(mip, irq, nr_irqs);
 	return ret;
 }
@@ -152,7 +156,7 @@ static void mip_middle_domain_free(struct irq_domain *domain, unsigned int virq,
 	mip = irq_data_get_irq_chip_data(irqd);
 	hwirq = irqd_to_hwirq(irqd);
 	irq_domain_free_irqs_parent(domain, virq, nr_irqs);
-	mip_free_hwirq(mip, hwirq - mip->msi_offset, nr_irqs);
+	mip_free_hwirq(mip, hwirq, nr_irqs);
 }
 
 static const struct irq_domain_ops mip_middle_domain_ops = {
@@ -185,7 +189,7 @@ static int mip_init_domains(struct mip_priv *mip, struct device_node *np)
 		.fwnode		= of_fwnode_handle(np),
 		.ops		= &mip_middle_domain_ops,
 		.host_data	= mip,
-		.size		= mip->num_msis,
+		.size		= MIP_NUM_IRQS,
 		.parent		= mip->parent,
 		.dev		= mip->dev,
 	};
@@ -209,32 +213,59 @@ static int mip_init_domains(struct mip_priv *mip, struct device_node *np)
 static int mip_parse_dt(struct mip_priv *mip, struct device_node *np)
 {
 	struct of_phandle_args args;
+	struct irq_domain *parent;
+	u32 first, span, i, cells;
 	u64 size;
-	int ret;
+	int ret, count, range;
 
 	ret = of_property_read_u32(np, "brcm,msi-offset", &mip->msi_offset);
 	if (ret)
 		mip->msi_offset = 0;
-
-	ret = of_parse_phandle_with_args(np, "msi-ranges", "#interrupt-cells",
-					 0, &args);
-	if (ret)
-		return ret;
-
-	ret = of_property_read_u32_index(np, "msi-ranges", args.args_count + 1,
-					 &mip->num_msis);
-	if (ret)
-		goto err_put;
+	if (mip->msi_offset >= MIP_NUM_IRQS)
+		return -EINVAL;
 
 	ret = of_property_read_reg(np, 1, &mip->msg_addr, &size);
 	if (ret)
-		goto err_put;
+		return ret;
 
-	mip->msi_base = args.args[1];
+	/* <&gic type spi flags span> per range */
+	count = of_property_count_u32_elems(np, "msi-ranges");
+	if (count <= 0 || count % 5)
+		return -EINVAL;
+	if (count > 5 && of_property_present(np, "brcm,msi-offset"))
+		return -EINVAL;
+
+	first = mip->msi_offset;
+	for (range = 0; range < count / 5; range++) {
+		ret = of_parse_phandle_with_fixed_args(np, "msi-ranges", 4,
+						       range, &args);
+		if (ret)
+			return ret;
 
-	mip->parent = irq_find_host(args.np);
-	if (!mip->parent)
+		ret = of_property_read_u32(args.np, "#interrupt-cells", &cells);
+		if (ret)
+			goto err_put;
 		ret = -EINVAL;
+		span = args.args[3];
+		if (cells != 3 || args.args[0] != 0 ||
+		    args.args[2] != IRQ_TYPE_EDGE_RISING ||
+		    !span || span > MIP_NUM_IRQS - first)
+			goto err_put;
+
+		parent = irq_find_host(args.np);
+		if (!parent || (mip->parent && parent != mip->parent))
+			goto err_put;
+		mip->parent = parent;
+
+		/* The legacy offset shifts the SPI as well as the message data */
+		for (i = 0; i < span; i++)
+			mip->parent_irqs[first + i] = args.args[1] +
+						    mip->msi_offset + i;
+		first += span;
+		of_node_put(args.np);
+	}
+	mip->num_msis = first - mip->msi_offset;
+	return 0;
 
 err_put:
 	of_node_put(args.np);
@@ -264,18 +295,20 @@ static int mip_msi_probe(struct platform_device *pdev, struct device_node *paren
 		goto err_priv;
 	}
 
-	mip->bitmap = bitmap_zalloc(mip->num_msis, GFP_KERNEL);
+	mip->bitmap = bitmap_alloc(MIP_NUM_IRQS, GFP_KERNEL);
 	if (!mip->bitmap) {
 		ret = -ENOMEM;
 		goto err_base;
 	}
+	bitmap_fill(mip->bitmap, MIP_NUM_IRQS);
+	bitmap_clear(mip->bitmap, mip->msi_offset, mip->num_msis);
 
 	ret = mip_init_domains(mip, node);
 	if (ret)
 		goto err_map;
 
-	dev_dbg(&pdev->dev, "MIP: MSI-X count: %u, base: %u, offset: %u, msg_addr: %llx\n",
-		mip->num_msis, mip->msi_base, mip->msi_offset, mip->msg_addr);
+	dev_dbg(&pdev->dev, "MIP: MSI-X count: %u, offset: %u, msg_addr: %llx\n",
+		mip->num_msis, mip->msi_offset, mip->msg_addr);
 
 	return 0;
 

-- 
2.53.0


