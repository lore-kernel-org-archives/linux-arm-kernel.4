Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AB4606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HkwjUCir;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=JsWqxDKu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fbfiVlRYXl2Afq7gaAh4k0tqzkzIfh9wDyJ0VvZyfVM=; b=HkwjUCirzZKpa3
	aqP2tEfmRYLjx5Snl6DIiL9oOHoftyYMWRLFK2yXXdEC42FU2S0SqnJ7x5JtokMiGEQUBJgWB5G8s
	sVEFXMeq+Fn7yIcujXjlizI1EyOF9sTEUXWLVoofj7N37i5TCb+mBFOYShLMnYTEFMIxDgz9l8B/F
	L6bFbVxaYyYBK+mCtN2J2gvNRwMBprAYF0+lDYqWLi7bdSwAmr48C6VZwzPx2SZeJsfS+n8LJceyD
	mldoSsLuIErjGaS7iTU79axn/NKJpn5ZeAX/MBcugobL9wHREDXACo1OBdx9+/D5i8KoAN2F8AjaT
	azRFkwtxV0eabRRlfUag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshL-00000004hTk-1ugm;
	Sat, 19 Dec 2026 11:33:59 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesh4-00000004hKF-2jlR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:33:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680140;
	bh=fbfiVlRYXl2Afq7gaAh4k0tqzkzIfh9wDyJ0VvZyfVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JsWqxDKu/2MGi2TU82TlcEzLZ109ysv1AknyARcrMzc0V/8FcGmUPOaJAkSTtZC8J
	 /JP5Norrw3QdLd/oArMOuIvRF58F4opEfjmIutPTZ4pjKzw8nLfZWm6ozKNSrXXtz4
	 6dL5K4aGgQNBZ3L3OFBCi3ofa4R/8Ssjs6qMxfxTKFpvJkUta9kO83ziKPOn0ZL1II
	 TJapZ7nV3X8UW9ePF6DtB059GfQj2q75LZ2frOslhbo5/O1wDZe+juAKIn88p8V1YZ
	 IDADoc4Dfd5C7tBQkCppHj0reAZtCBNhnNO6PE4YgodI/BevNgyU96Ux1PVDb07YQO
	 UCWEKqZHzOUrg==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 2/6] irqchip: Add the Sky1 AUDSS auxiliary interrupt controller
Date: Sat, 19 Dec 2026 19:33:15 +0800
Message-ID: <20261219113319.2901444-3-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033343_155847_D2C61A98 
X-CRM114-Status: GOOD (  26.04  )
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Sky1 AUDSS CRU gates eight DMA interrupt outputs into a shared
parent interrupt. Model the gates as a separate auxiliary irqchip using
the CRU driver's regmap rather than putting IRQ handling in the clock
driver.

INFO_AP_IRQC at offset 0x54 contains read/write channel enables, not
pending status. Dispatch enabled children and let their handlers check
the DMA channel status. Keep level flow control and suppress spurious
accounting for the expected IRQ_NONE returns from other children.

Request the parent as a non-threaded ordinary IRQ from the domain's init
callback, after initializing the domain but before publishing it. If the
request fails, the core frees the unpublished domain without exposing it
to consumers. Set the auxiliary PM device before publication as well.

This gives disable_irq() and free_irq() the core handler tracking needed
before suspending the CRU or removing the domain. Release the parent
action and dispose child mappings from the domain's exit callback, before
the core removes the domain. Preserve the unpowered teardown protection
without depending on chained-handler synchronization or GIC state.

Associate the domain with the auxiliary PM device and pin the module
while a child IRQ is requested. These references do not cover the
lifetime of unrequested mappings.

Link: https://lore.kernel.org/878q1xi3x6.ffs@fw13/
Link: https://lore.kernel.org/87bj6ti456.ffs@fw13/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 MAINTAINERS                      |   1 +
 drivers/irqchip/Kconfig          |  16 ++
 drivers/irqchip/Makefile         |   1 +
 drivers/irqchip/irq-sky1-audss.c | 281 +++++++++++++++++++++++++++++++
 4 files changed, 299 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065de00c29cc02de16c38eac58ac5a1..bd966600deb0d4f62695207a2ac4a137f4defcc0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2904,6 +2904,7 @@ T:	git https://github.com/cixtech/linux-mainline.git
 F:	Documentation/devicetree/bindings/arm/cix.yaml
 F:	Documentation/devicetree/bindings/mailbox/cix,sky1-mbox.yaml
 F:	arch/arm64/boot/dts/cix/
+F:	drivers/irqchip/irq-sky1-audss.c
 F:	drivers/mailbox/cix-mailbox.c
 K:	\bcix\b
 
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 136bab41f8011f231eecb1b423c0634eaf65324b..1275622851c1bf046d5142a61562cf7eaed2dd48 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -233,6 +233,22 @@ config LAN966X_OIC
 config MADERA_IRQ
 	tristate
 
+config IRQ_SKY1_AUDSS
+	tristate "CIX Sky1 AUDSS DMA interrupt controller"
+	depends on ARCH_CIX || COMPILE_TEST
+	depends on OF
+	select AUXILIARY_BUS
+	select IRQ_DOMAIN
+	select REGMAP
+	default CLK_SKY1_AUDSS
+	help
+	  Support the DMA channel interrupt gates in the CIX Sky1 audio
+	  subsystem CRU. This auxiliary driver shares the clock controller's
+	  register map and combines the channel interrupts onto a parent IRQ.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called irq-sky1-audss.
+
 config IRQ_MIPS_CPU
 	bool
 	select GENERIC_IRQ_CHIP
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index 16a5fd126c9a9c26df95dc3dedd9f6528c02b273..2862a03350829d1d9988252dfc8a157d0a2217e2 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_IRQCHIP)			+= irqchip.o
+obj-$(CONFIG_IRQ_SKY1_AUDSS)		+= irq-sky1-audss.o
 
 obj-$(CONFIG_AL_FIC)			+= irq-al-fic.o
 obj-$(CONFIG_ALPINE_MSI)		+= irq-alpine-msi.o
diff --git a/drivers/irqchip/irq-sky1-audss.c b/drivers/irqchip/irq-sky1-audss.c
new file mode 100644
index 0000000000000000000000000000000000000000..d79a28e57da47233fc9cd0eb1e07347eb2b5cca4
--- /dev/null
+++ b/drivers/irqchip/irq-sky1-audss.c
@@ -0,0 +1,281 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright 2026 Cix Technology Group Co., Ltd. */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bitops.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
+#include <linux/module.h>
+#include <linux/of_irq.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
+
+#define INFO_AP_IRQC		0x54
+#define INFO_AP_IRQC_DMAC_MASK	GENMASK(7, 0)
+#define SKY1_AUDSS_DMAC_IRQS	8
+
+struct sky1_audss_irq {
+	struct regmap		*regmap;
+	struct irq_domain	*domain;
+	int			parent_irq;
+	bool			teardown_powered;
+};
+
+static void sky1_audss_irq_mask(struct irq_data *d)
+{
+	struct sky1_audss_irq *priv = irq_data_get_irq_chip_data(d);
+
+	regmap_update_bits(priv->regmap, INFO_AP_IRQC, BIT(d->hwirq), 0);
+}
+
+static void sky1_audss_irq_unmask(struct irq_data *d)
+{
+	struct sky1_audss_irq *priv = irq_data_get_irq_chip_data(d);
+
+	regmap_update_bits(priv->regmap, INFO_AP_IRQC, BIT(d->hwirq), BIT(d->hwirq));
+}
+
+static int sky1_audss_irq_request_resources(struct irq_data *d)
+{
+	return try_module_get(THIS_MODULE) ? 0 : -ENODEV;
+}
+
+static void sky1_audss_irq_release_resources(struct irq_data *d)
+{
+	module_put(THIS_MODULE);
+}
+
+static struct irq_chip sky1_audss_irq_chip = {
+	.name			= "sky1-audss-dmac",
+	.irq_mask		= sky1_audss_irq_mask,
+	.irq_unmask		= sky1_audss_irq_unmask,
+	.irq_disable		= sky1_audss_irq_mask,
+	.irq_request_resources	= sky1_audss_irq_request_resources,
+	.irq_release_resources	= sky1_audss_irq_release_resources,
+	.flags			= IRQCHIP_SKIP_SET_WAKE,
+};
+
+static int sky1_audss_irq_map(struct irq_domain *d, unsigned int irq,
+			      irq_hw_number_t hwirq)
+{
+	if (hwirq >= SKY1_AUDSS_DMAC_IRQS)
+		return -EINVAL;
+
+	irq_set_chip_data(irq, d->host_data);
+	irq_set_chip_and_handler(irq, &sky1_audss_irq_chip, handle_level_irq);
+	/*
+	 * INFO_AP_IRQC contains RW gates, not per-channel pending status.
+	 * Dispatch enabled children; their handlers check the DMA status.
+	 * IRQ_NONE is expected for children which did not raise this IRQ.
+	 * Retain level flow so disabled and oneshot children stay masked.
+	 */
+	irq_set_status_flags(irq, IRQ_LEVEL | IRQ_IS_POLLED);
+	irq_set_noprobe(irq);
+
+	return 0;
+}
+
+static const struct irq_domain_ops sky1_audss_irq_ops = {
+	.map	= sky1_audss_irq_map,
+	.xlate	= irq_domain_xlate_onecell,
+};
+
+static irqreturn_t sky1_audss_irq_handler(int irq, void *data)
+{
+	struct sky1_audss_irq *priv = data;
+	unsigned long enabled;
+	unsigned int hwirq;
+	u32 val;
+
+	if (regmap_read(priv->regmap, INFO_AP_IRQC, &val))
+		return IRQ_NONE;
+
+	enabled = val & INFO_AP_IRQC_DMAC_MASK;
+	for_each_set_bit(hwirq, &enabled, SKY1_AUDSS_DMAC_IRQS)
+		generic_handle_domain_irq(priv->domain, hwirq);
+
+	/* No pending register or child-handler result is available here. */
+	return enabled ? IRQ_HANDLED : IRQ_NONE;
+}
+
+static int sky1_audss_irq_runtime_suspend(struct device *dev)
+{
+	struct sky1_audss_irq *priv = dev_get_drvdata(dev);
+
+	/* The parent CRU may turn its clocks off after the child suspends. */
+	disable_irq(priv->parent_irq);
+
+	return 0;
+}
+
+static int sky1_audss_irq_runtime_resume(struct device *dev)
+{
+	struct sky1_audss_irq *priv = dev_get_drvdata(dev);
+
+	/* Parent resume has already restored the CRU registers. */
+	enable_irq(priv->parent_irq);
+
+	return 0;
+}
+
+static const struct dev_pm_ops sky1_audss_irq_pm_ops = {
+	RUNTIME_PM_OPS(sky1_audss_irq_runtime_suspend,
+		       sky1_audss_irq_runtime_resume, NULL)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
+				  pm_runtime_force_resume)
+};
+
+static void sky1_audss_irq_dispose_mappings(struct sky1_audss_irq *priv,
+					    bool powered)
+{
+	unsigned int hwirq;
+	unsigned int virq;
+
+	for (hwirq = 0; hwirq < SKY1_AUDSS_DMAC_IRQS; hwirq++) {
+		virq = irq_find_mapping(priv->domain, hwirq);
+		if (!virq)
+			continue;
+
+		/* Disassociation must not access an unpowered CRU either. */
+		if (!powered)
+			irq_set_chip(virq, NULL);
+		irq_dispose_mapping(virq);
+	}
+}
+
+static int sky1_audss_irq_domain_init(struct irq_domain *domain)
+{
+	struct sky1_audss_irq *priv = domain->host_data;
+	struct device *dev = domain->dev;
+
+	priv->domain = domain;
+	irq_domain_set_pm_device(domain, dev);
+
+	return request_irq(priv->parent_irq, sky1_audss_irq_handler,
+			   IRQF_NO_THREAD, dev_name(dev), priv);
+}
+
+static void sky1_audss_irq_domain_exit(struct irq_domain *domain)
+{
+	struct sky1_audss_irq *priv = domain->host_data;
+
+	/* Stop and synchronize the parent before removing child mappings. */
+	free_irq(priv->parent_irq, priv);
+	if (priv->teardown_powered)
+		regmap_update_bits(priv->regmap, INFO_AP_IRQC,
+				   INFO_AP_IRQC_DMAC_MASK, 0);
+
+	sky1_audss_irq_dispose_mappings(priv, priv->teardown_powered);
+}
+
+static int sky1_audss_irq_probe(struct auxiliary_device *adev,
+				const struct auxiliary_device_id *id)
+{
+	struct device *dev = &adev->dev;
+	struct irq_domain_info info = {
+		.fwnode = dev_fwnode(dev),
+		.size = SKY1_AUDSS_DMAC_IRQS,
+		.hwirq_max = SKY1_AUDSS_DMAC_IRQS,
+		.ops = &sky1_audss_irq_ops,
+		.dev = dev,
+		.init = sky1_audss_irq_domain_init,
+		.exit = sky1_audss_irq_domain_exit,
+	};
+	struct sky1_audss_irq *priv;
+	int ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!priv->regmap)
+		return dev_err_probe(dev, -ENODEV, "failed to get CRU regmap\n");
+
+	priv->parent_irq = of_irq_get(dev->of_node, 0);
+	if (priv->parent_irq < 0)
+		return dev_err_probe(dev, priv->parent_irq,
+				     "failed to get parent IRQ\n");
+	if (!priv->parent_irq)
+		return -EINVAL;
+
+	ret = pm_runtime_resume_and_get(dev->parent);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to resume CRU\n");
+
+	ret = regmap_update_bits(priv->regmap, INFO_AP_IRQC,
+				 INFO_AP_IRQC_DMAC_MASK, 0);
+	if (ret)
+		goto out_put_parent;
+
+	dev_set_drvdata(dev, priv);
+	pm_runtime_get_noresume(dev);
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto out_put_child;
+	pm_runtime_enable(dev);
+
+	info.host_data = priv;
+	priv->domain = irq_domain_instantiate(&info);
+	if (IS_ERR(priv->domain)) {
+		ret = PTR_ERR(priv->domain);
+		goto out_disable_pm;
+	}
+
+	pm_runtime_put_sync(dev);
+	pm_runtime_put_sync(dev->parent);
+
+	return 0;
+
+out_disable_pm:
+	pm_runtime_disable(dev);
+	pm_runtime_set_suspended(dev);
+out_put_child:
+	pm_runtime_put_noidle(dev);
+out_put_parent:
+	pm_runtime_put_sync(dev->parent);
+	return ret;
+}
+
+static void sky1_audss_irq_remove(struct auxiliary_device *adev)
+{
+	struct device *dev = &adev->dev;
+	struct sky1_audss_irq *priv = dev_get_drvdata(dev);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "failed to resume CRU for IRQ teardown: %d\n", ret);
+
+	priv->teardown_powered = ret >= 0;
+	irq_domain_remove(priv->domain);
+
+	pm_runtime_disable(dev);
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
+	pm_runtime_set_suspended(dev);
+}
+
+static const struct auxiliary_device_id sky1_audss_irq_ids[] = {
+	{ .name = "clk_sky1_audss.irq" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, sky1_audss_irq_ids);
+
+static struct auxiliary_driver sky1_audss_irq_driver = {
+	.probe = sky1_audss_irq_probe,
+	.remove = sky1_audss_irq_remove,
+	.id_table = sky1_audss_irq_ids,
+	.driver = {
+		.pm = pm_ptr(&sky1_audss_irq_pm_ops),
+		.suppress_bind_attrs = true,
+	},
+};
+module_auxiliary_driver(sky1_audss_irq_driver);
+
+MODULE_AUTHOR("Jelly Jia <Jelly.Jia@cixtech.com>");
+MODULE_DESCRIPTION("CIX Sky1 AUDSS DMA interrupt controller");
+MODULE_LICENSE("GPL");
-- 
2.54.0


