Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A28606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LVD2V+2e;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iuWgMpxB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jw9q5dFLY03hpPaGvaFbIpbQVXZdtMYVcciR+TGVdaQ=; b=LVD2V+2efhgOkI
	FqxpemQGXBLFVya5720kxO/BN1f4BvDRVeGKVaZ1YHgge1Z+AbRDXyPurJamuvb0tj65jyvuTfMao
	uLurGGRRMao0ij/IkV+bcHhlweFCRp6cpNK/2cezuEgALmxwMJp4NQjPNlQSiCYUZrWCS1e7d+qCV
	aEZR/Kgx+xyl7mXt7mHPkJaEoAF2NIssOUP2WF30pgN+Ev/aj3/JVwulO01QE/SM6cTVaSRUzM2kd
	JFcBz9Hp1xfgGZb31P+ifySlvC5nWx7cMaHnQdbhmna/9ht2osbFVcYv9gR5606WL5WlIQDwhtKa4
	MPfm32lIssVv5wd1RNmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ397-0000000E0Jm-1mO9;
	Thu, 03 Dec 2026 09:30:33 +0000
Received: from out-51.mta1.migadu.com ([2001:41d0:203:375::33] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ393-0000000E0Gc-1BkZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:30:32 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=e9qB7n18W40E2+IJ4moAQbZTOfYAPTijUfGmryShYDE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290227; v=1; x=1796895027;
 b=iuWgMpxBwNzrbDgXMC6rbIqoFfisQBnMw+rE33ymq7GSNwDZD65ItGhexR8rdDGMs0UGjhr1
 07zX1TQ27gjPSsYc2Z4DmnaWZaoYF9wZ7WS0gEsiKx0IxRuO1lMs/+yNkc3+1lZnWM9NRYRR+41
 3NupYB8JBi9MAG7uBtH2nn4o=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5b15bc5b97ad0ff5;
	Thu, 03 Dec 2026 09:30:26 +0000
X-Mizu-Trace-ID: 5b15bc5b97ad0ff5
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:20 +0800
Subject: [PATCH v2 8/8] irqchip/imx-intmux: Factor out
 imx_intmux_teardown_channel()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-imx-intmux-v2-8-a6db1eed3b5f@nxp.com>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
In-Reply-To: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_013029_819571_07C70819 
X-CRM114-Status: GOOD (  13.03  )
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

From: Peng Fan <peng.fan@nxp.com>

The per-channel teardown sequence (detach the chained handler, dispose
all child IRQ mappings, dispose the parent mapping) is open-coded in
both the probe error path and imx_intmux_remove(). Factor it out into
imx_intmux_teardown_channel() so the two paths cannot diverge.

The helper takes the driver data directly: probe only calls
platform_set_drvdata() after the channel loop, so re-fetching it via
platform_get_drvdata() would dereference NULL on the error path.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 44 ++++++++++++++++------------------------
 1 file changed, 18 insertions(+), 26 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index eeba45f312be..cce21ac8c21d 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -200,6 +200,21 @@ static void imx_intmux_irq_handler(struct irq_desc *desc)
 		generic_handle_domain_irq(irqchip_data->domain, pos);
 }
 
+static void imx_intmux_teardown_channel(struct intmux_data *data, int i)
+{
+	/*
+	 * Mask the parent interrupt and wait for a handler that is already
+	 * running to finish before its handler data, chip and mappings are
+	 * torn down. irq_dispose_mapping() installs no_irq_chip before its
+	 * own synchronize_irq(), which loses the GIC active-state check.
+	 */
+	disable_irq(data->irqchip_data[i].irq);
+	irq_set_chained_handler_and_data(data->irqchip_data[i].irq, NULL, NULL);
+	for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
+		irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain, hwirq));
+	irq_dispose_mapping(data->irqchip_data[i].irq);
+}
+
 static int imx_intmux_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
@@ -290,20 +305,8 @@ static int imx_intmux_probe(struct platform_device *pdev)
 
 	return 0;
 out:
-	while (i--) {
-		/*
-		 * Mask the parent interrupt and wait for a handler that is
-		 * already running to finish before its data and mappings are
-		 * torn down.
-		 */
-		disable_irq(data->irqchip_data[i].irq);
-		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
-						 NULL, NULL);
-		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
-			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
-							     hwirq));
-		irq_dispose_mapping(data->irqchip_data[i].irq);
-	}
+	while (i--)
+		imx_intmux_teardown_channel(data, i);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 err_disable_clk:
@@ -324,18 +327,7 @@ static void imx_intmux_remove(struct platform_device *pdev)
 		/* disable all interrupt sources of this channel */
 		if (ret >= 0)
 			writel_relaxed(0, data->regs + CHANIER(i));
-		/*
-		 * Mask the parent interrupt and wait for a handler that is
-		 * already running to finish before its data and mappings are
-		 * torn down.
-		 */
-		disable_irq(data->irqchip_data[i].irq);
-		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
-						 NULL, NULL);
-		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
-			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
-							     hwirq));
-		irq_dispose_mapping(data->irqchip_data[i].irq);
+		imx_intmux_teardown_channel(data, i);
 	}
 
 	pm_runtime_disable(&pdev->dev);

-- 
2.56.0


