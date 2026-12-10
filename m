Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A1D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wfmlftd8;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gLUplVrN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zRJlcuvwAiiUaHEGWOdouPK3P2W6dwVcQ0TJwouqRzk=; b=wfmlftd80rN8gE
	kDr8rvnlZaDPB8AqBzmnkvTRGeQS4Snw86SBfn5lfnSvSLMFy2jsP52oSpRxsCf3xYhiZtbGfiMgT
	TUINzeY53+ZgkTrGEJbPTtnYEitaJ6qewh5wl4ehV8+x5qtdhUkxsgWNOcpkoQ7llZyhZO3clQN4P
	d/8EQ5QLtddEBgrLs+vQ265rtF3bIVVjbIMvmT4RT8npzJRwBs8fAvRj5/Gz7JOfhuN+fbzga9RLB
	TGDb8ewizVReIwdrUpn3g2n563m7FkiCICf/ovUvk58aZmSN5R7wron5a4b0IfdJ6JHGhAw9ROVrG
	Cr8NeRFWagXK0hWk2jkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcTy-0000000EouJ-2old;
	Thu, 10 Dec 2026 11:38:42 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcTv-0000000Eosy-3kgx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:38:41 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70751f46b;
	Thu, 10 Dec 2026 19:38:36 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: krzk@kernel.org
Cc: s.nawrocki@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/2] pinctrl: samsung: Detach chained IRQ handlers on probe failure
Date: Thu, 10 Dec 2026 19:38:32 +0800
Message-ID: <20261210113833.117434-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fbf832303a1kunmea708dff8fb7a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0tDVklLGB5MGBlKH01NH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gLUplVrNZpujwjMOzOFya6VsZyBZ7OFCH0A10jhVTtVAgxOscCCdJtudmxAvTBMC2v7wxAEzl7HdRDe0SZMHdMukWEpI0uvWqsRzyrnlKsce0jH8aqhiD5soYBbezqZCT1s98DsUX2a6jCGHWO/glNnwIFTB7QCj7df22KEXn98=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=zRJlcuvwAiiUaHEGWOdouPK3P2W6dwVcQ0TJwouqRzk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033840_191839_DE49E891 
X-CRM114-Status: GOOD (  20.30  )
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

Exynos and S3C64xx install chained handlers before GPIO registration
and pinctrl_enable(). If either step fails, the parent IRQs retain
pointers to freed handler data.

Record the parent IRQs during EINT setup and add the cleanup resource
last so the handlers are detached before their data is freed. Install
the demultiplexers only once their lookup tables are ready.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 152a81a0b120 ("pinctrl: samsung: Finish initializing the gpios before registering them")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c  | 10 ++--
 drivers/pinctrl/samsung/pinctrl-s3c64xx.c | 16 +++---
 drivers/pinctrl/samsung/pinctrl-samsung.c | 62 +++++++++++++++++++++--
 drivers/pinctrl/samsung/pinctrl-samsung.h |  5 ++
 4 files changed, 74 insertions(+), 19 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index c45da9f13411..ed79650316c2 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -830,9 +830,8 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			}
 			weint_data[idx].irq = idx;
 			weint_data[idx].bank = bank;
-			irq_set_chained_handler_and_data(irq,
-							 exynos_irq_eint0_15,
-							 &weint_data[idx]);
+			samsung_eint_set_handler(d, irq, exynos_irq_eint0_15,
+						 &weint_data[idx]);
 		}
 	}
 
@@ -851,9 +850,6 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 		return -ENOMEM;
 	muxed_data->nr_banks = muxed_banks;
 
-	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
-					 muxed_data);
-
 	bank = d->pin_banks;
 	idx = 0;
 	for (i = 0; i < d->nr_banks; ++i, ++bank) {
@@ -863,6 +859,8 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 		muxed_data->banks[idx++] = bank;
 	}
 
+	samsung_eint_set_handler(d, irq, exynos_irq_demux_eint16_31, muxed_data);
+
 	return 0;
 }
 
diff --git a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
index 53c895f5d3c0..eb2d3e9bf9fc 100644
--- a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
+++ b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
@@ -508,7 +508,7 @@ static int s3c64xx_eint_gpio_init(struct samsung_pinctrl_drv_data *d)
 		data->domains[nr_domains++] = bank->irq_domain;
 	}
 
-	irq_set_chained_handler_and_data(d->irq, s3c64xx_eint_gpio_irq, data);
+	samsung_eint_set_handler(d, d->irq, s3c64xx_eint_gpio_irq, data);
 
 	return 0;
 }
@@ -701,6 +701,7 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 	struct device_node *np;
 	struct samsung_pin_bank *bank;
 	struct s3c64xx_eint0_data *data;
+	unsigned int irqs[NUM_EINT0_IRQ];
 	unsigned int i;
 
 	for_each_child_of_node(dev->of_node, np) {
@@ -720,18 +721,12 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 	data->drvdata = d;
 
 	for (i = 0; i < NUM_EINT0_IRQ; ++i) {
-		unsigned int irq;
-
-		irq = irq_of_parse_and_map(eint0_np, i);
-		if (!irq) {
+		irqs[i] = irq_of_parse_and_map(eint0_np, i);
+		if (!irqs[i]) {
 			dev_err(dev, "failed to get wakeup EINT IRQ %d\n", i);
 			of_node_put(eint0_np);
 			return -ENXIO;
 		}
-
-		irq_set_chained_handler_and_data(irq,
-						 s3c64xx_eint0_handlers[i],
-						 data);
 	}
 	of_node_put(eint0_np);
 
@@ -774,6 +769,9 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 		}
 	}
 
+	for (i = 0; i < NUM_EINT0_IRQ; ++i)
+		samsung_eint_set_handler(d, irqs[i], s3c64xx_eint0_handlers[i], data);
+
 	return 0;
 }
 
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 646d3990152f..0fa4ebe4c190 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -20,10 +20,12 @@
 #include <linux/gpio/driver.h>
 #include <linux/init.h>
 #include <linux/io.h>
+#include <linux/irq.h>
 #include <linux/irqdomain.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/rcupdate.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -1253,6 +1255,37 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 	return ctrl;
 }
 
+struct samsung_eint_handlers {
+	unsigned int count;
+	unsigned int irqs[];
+};
+
+void samsung_eint_set_handler(struct samsung_pinctrl_drv_data *d, unsigned int irq,
+			      irq_flow_handler_t handler, void *data)
+{
+	struct samsung_eint_handlers *handlers = d->eint_handlers;
+
+	if (WARN_ON_ONCE(handlers->count >= d->nr_pins))
+		return;
+
+	handlers->irqs[handlers->count++] = irq;
+	irq_set_chained_handler_and_data(irq, handler, data);
+}
+
+static void samsung_eint_release(struct device *dev, void *res)
+{
+	struct samsung_eint_handlers *handlers = res;
+	unsigned int i;
+
+	for (i = 0; i < handlers->count; i++)
+		irq_set_chained_handler(handlers->irqs[i], NULL);
+
+	/* Chained handlers run in hard IRQ context without IRQD_IRQ_INPROGRESS. */
+	synchronize_rcu();
+	for (i = 0; i < handlers->count; i++)
+		irq_set_handler_data(handlers->irqs[i], NULL);
+}
+
 static int samsung_pinctrl_probe(struct platform_device *pdev)
 {
 	struct samsung_pinctrl_drv_data *drvdata;
@@ -1296,10 +1329,31 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_put_banks;
 
-	if (ctrl->eint_gpio_init)
-		ctrl->eint_gpio_init(drvdata);
-	if (ctrl->eint_wkup_init)
-		ctrl->eint_wkup_init(drvdata);
+	if (ctrl->eint_gpio_init || ctrl->eint_wkup_init) {
+		struct samsung_eint_handlers *handlers;
+
+		/* Each parent handles one or more pins. */
+		handlers = devres_alloc(samsung_eint_release,
+					struct_size(handlers, irqs, drvdata->nr_pins),
+					GFP_KERNEL);
+		if (!handlers) {
+			ret = -ENOMEM;
+			goto err_put_banks;
+		}
+		drvdata->eint_handlers = handlers;
+
+		if (ctrl->eint_gpio_init)
+			ctrl->eint_gpio_init(drvdata);
+		if (ctrl->eint_wkup_init)
+			ctrl->eint_wkup_init(drvdata);
+
+		/* Detach the handlers before releasing any of their data. */
+		if (handlers->count)
+			devres_add(dev, handlers);
+		else
+			devres_free(handlers);
+		drvdata->eint_handlers = NULL;
+	}
 
 	if (ctrl->pud_value_init)
 		ctrl->pud_value_init(drvdata);
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index bb02fb49b2af..eda5f8a00a4a 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -302,6 +302,7 @@ struct samsung_pin_ctrl {
  *             through samsung_pinctrl_drv_data, not samsung_pin_bank).
  * @dev: device instance representing the controller.
  * @irq: interrpt number used by the controller to notify gpio interrupts.
+ * @eint_handlers: chained interrupt handlers installed during EINT setup.
  * @pclk: optional bus clock if required for accessing registers
  * @ctrl: pin controller instance managed by the driver.
  * @pctl: pin controller descriptor registered with the pinctrl subsystem.
@@ -322,6 +323,7 @@ struct samsung_pinctrl_drv_data {
 	void __iomem			*virt_base;
 	struct device			*dev;
 	int				irq;
+	struct samsung_eint_handlers	*eint_handlers;
 	struct clk			*pclk;
 
 	struct pinctrl_desc		pctl;
@@ -380,6 +382,9 @@ struct samsung_pmx_func {
 	u32			val;
 };
 
+void samsung_eint_set_handler(struct samsung_pinctrl_drv_data *d, unsigned int irq,
+			      irq_flow_handler_t handler, void *data);
+
 /* list of all exported SoC specific data */
 extern const struct samsung_pinctrl_of_match_data artpec8_of_data;
 extern const struct samsung_pinctrl_of_match_data artpec9_of_data;

