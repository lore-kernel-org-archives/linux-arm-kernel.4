Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06AD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eo8qKBeA;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cztyyt1n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PINl+P5VtKGZs4ME51GnsHeL7/raJ5ysY2Z6UaciHDA=; b=Eo8qKBeAVxd10H
	WrtKGw0DX2dTBbw5s592SVi9hgrFaLD2jTIga9eP2LW9uLoNCQBjXiY6SHJDebB3lGPVv0cpN03Jt
	jiKTEJga93S5sLFmuJBcdpnux2vx/VOhJrGJTJalOMJTIKVLyfWpTXYYJ/5IUcWcdTiZd0xrzkY8k
	mwaXTXQ3dyQnBO3iu6AhiaLyP+cpZpDS0A/LglToffdx9Ji1OqkLGAV1ezDbHQ7jv9huhSdE+02eR
	6N5tbW8lcLyJNYLrhkD5pBwpooexIeQ5Hzo/6owWIzW6xy8QmuRvuMSFb60KIOy4TwAkzHAMm/BZ+
	sVzAGMlAf+rSn9/atnOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjel-0000000FGSv-1GEy;
	Thu, 24 Dec 2026 14:18:59 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjee-0000000FGRA-2685
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:18:56 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e11;
	Thu, 24 Dec 2026 22:18:45 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org
Cc: radu@rendec.net,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 2/3] irqchip/ti-sci-intr: Dispose of mappings and remove domain on unbind
Date: Thu, 24 Dec 2026 22:18:40 +0800
Message-ID: <20261224141841.1265627-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
References: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b2bea03a1kunmf4c5a2541d69b6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTBoaVhlOGR4aSE1OSE8YGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Cztyyt1nkPJ8NofwjGJqV7oT724u5Fk5NlqeEqmOf668i/g9ub3DZ2KOQQK5mbuqNvzbk3kcRUVV5GMq/xK6XnBHKqRk+DchBwiD6lUH9motky9dsAdfa2YWshquiZhDtaML+OOIrYLtyBg/j14BEekMkirvUX95kbVDm0+wKkE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=PINl+P5VtKGZs4ME51GnsHeL7/raJ5ysY2Z6UaciHDA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061853_634102_91D0A24B 
X-CRM114-Status: GOOD (  19.16  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ti_sci_intr_irq_domain_driver can be built as a loadable module, but it
leaves its hierarchical IRQ domain and any mapped virtual IRQs
registered when the platform device is unbound or the module is
unloaded, after devres releases the TISCI handle, output IRQ resources,
and private state.

Because the domain is created as a tree domain (size 0) for arbitrary
router input numbers, track allocated virtual IRQs in an XArray and
dispose of any remaining mappings via irq_dispose_mapping() in .remove()
before calling irq_domain_remove().

Fixes: cd844b0715ce ("irqchip/ti-sci-intr: Add support for Interrupt Router driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Dispose of active IRQ mappings before calling irq_domain_remove(), as
  pointed out by Radu Rendec and Andrew Davis. Since ti-sci-intr uses a
  tree domain (size = 0), track allocated virqs in an XArray rather than
  iterating over a fixed hwirq range.

 drivers/irqchip/irq-ti-sci-intr.c | 44 ++++++++++++++++++++++++++++---
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-ti-sci-intr.c b/drivers/irqchip/irq-ti-sci-intr.c
index 1d2e5af3ac4f..6b9efe2d1149 100644
--- a/drivers/irqchip/irq-ti-sci-intr.c
+++ b/drivers/irqchip/irq-ti-sci-intr.c
@@ -16,12 +16,15 @@
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/soc/ti/ti_sci_protocol.h>
+#include <linux/xarray.h>
 
 /**
  * struct ti_sci_intr_irq_domain - Structure representing a TISCI based
  *				   Interrupt Router IRQ domain.
  * @sci:	Pointer to TISCI handle
  * @out_irqs:	TISCI resource pointer representing INTR irqs.
+ * @domain:	Pointer to Interrupt Router IRQ domain
+ * @virqs:	XArray tracking active virtual IRQs mapped in @domain
  * @dev:	Struct device pointer.
  * @ti_sci_id:	TI-SCI device identifier
  * @type:	Specifies the trigger type supported by this Interrupt Router
@@ -29,6 +32,8 @@
 struct ti_sci_intr_irq_domain {
 	const struct ti_sci_handle *sci;
 	struct ti_sci_resource *out_irqs;
+	struct irq_domain *domain;
+	struct xarray virqs;
 	struct device *dev;
 	u32 ti_sci_id;
 	u32 type;
@@ -124,6 +129,7 @@ static void ti_sci_intr_irq_domain_free(struct irq_domain *domain,
 	data = irq_domain_get_irq_data(domain, virq);
 	out_irq = (uintptr_t)data->chip_data;
 
+	xa_erase(&intr->virqs, virq);
 	intr->sci->ops.rm_irq_ops.free_irq(intr->sci,
 					   intr->ti_sci_id, data->hwirq,
 					   intr->ti_sci_id, out_irq);
@@ -216,6 +222,7 @@ static int ti_sci_intr_irq_domain_alloc(struct irq_domain *domain,
 					unsigned int virq, unsigned int nr_irqs,
 					void *data)
 {
+	struct ti_sci_intr_irq_domain *intr = domain->host_data;
 	struct irq_fwspec *fwspec = data;
 	unsigned int hwirq_type;
 	unsigned long hwirq;
@@ -229,6 +236,16 @@ static int ti_sci_intr_irq_domain_alloc(struct irq_domain *domain,
 	if (out_irq < 0)
 		return out_irq;
 
+	err = xa_err(xa_store(&intr->virqs, virq, xa_mk_value(virq), GFP_KERNEL));
+	if (err) {
+		intr->sci->ops.rm_irq_ops.free_irq(intr->sci,
+						   intr->ti_sci_id, hwirq,
+						   intr->ti_sci_id, out_irq);
+		ti_sci_release_resource(intr->out_irqs, out_irq);
+		irq_domain_free_irqs_parent(domain, virq, 1);
+		return err;
+	}
+
 	irq_domain_set_hwirq_and_chip(domain, virq, hwirq,
 				      &ti_sci_intr_irq_chip,
 				      (void *)(uintptr_t)out_irq);
@@ -244,7 +261,7 @@ static const struct irq_domain_ops ti_sci_intr_irq_domain_ops = {
 
 static int ti_sci_intr_irq_domain_probe(struct platform_device *pdev)
 {
-	struct irq_domain *parent_domain, *domain;
+	struct irq_domain *parent_domain;
 	struct ti_sci_intr_irq_domain *intr;
 	struct device_node *parent_node;
 	struct device *dev = &pdev->dev;
@@ -292,18 +309,36 @@ static int ti_sci_intr_irq_domain_probe(struct platform_device *pdev)
 		return PTR_ERR(intr->out_irqs);
 	}
 
-	domain = irq_domain_create_hierarchy(parent_domain, 0, 0, dev_fwnode(dev),
-					     &ti_sci_intr_irq_domain_ops, intr);
-	if (!domain) {
+	xa_init(&intr->virqs);
+
+	intr->domain = irq_domain_create_hierarchy(parent_domain, 0, 0,
+						   dev_fwnode(dev),
+						   &ti_sci_intr_irq_domain_ops,
+						   intr);
+	if (!intr->domain) {
 		dev_err(dev, "Failed to allocate IRQ domain\n");
 		return -ENOMEM;
 	}
 
+	platform_set_drvdata(pdev, intr);
 	dev_info(dev, "Interrupt Router %d domain created\n", intr->ti_sci_id);
 
 	return 0;
 }
 
+static void ti_sci_intr_irq_domain_remove(struct platform_device *pdev)
+{
+	struct ti_sci_intr_irq_domain *intr = platform_get_drvdata(pdev);
+	unsigned long virq;
+	void *entry;
+
+	xa_for_each(&intr->virqs, virq, entry)
+		irq_dispose_mapping(virq);
+
+	xa_destroy(&intr->virqs);
+	irq_domain_remove(intr->domain);
+}
+
 static const struct of_device_id ti_sci_intr_irq_domain_of_match[] = {
 	{ .compatible = "ti,sci-intr", },
 	{ /* sentinel */ },
@@ -312,6 +347,7 @@ MODULE_DEVICE_TABLE(of, ti_sci_intr_irq_domain_of_match);
 
 static struct platform_driver ti_sci_intr_irq_domain_driver = {
 	.probe = ti_sci_intr_irq_domain_probe,
+	.remove = ti_sci_intr_irq_domain_remove,
 	.driver = {
 		.name = "ti-sci-intr",
 		.of_match_table = ti_sci_intr_irq_domain_of_match,
-- 
2.43.0


