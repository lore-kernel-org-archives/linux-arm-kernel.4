Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1875B606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qVYptTDY;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=exOH1ahc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=34CgjJQ/xAxFq/LvGpLSJSSMQV08xUlJFhUPXlOPjqg=; b=qVYptTDYNS72eD
	c0pziAZAQIqUGcePQ9e77ZvR6tIs8jvciaqqajZfdlmDieY/ac0adcvNCRHV7JBg/0dystlw/7lst
	9MT2R1l22gOxKiaHDISXZodb613ZGoy9og3Ldar2md02FzbSNGfcUx0j9zO7iATAPyiZPpx4Ojus6
	dcZvsvvV3c+1S5b2GZ+LbwHAs3sXz53EXEESat+Lr37TKRDQpUF517G3IzasjuXM6LLJDfasp9W1k
	uEJ+jFwPeDh+xsIgwLjE2WYN8rMnvQ6u44fdThRs18dbPW3xJDwT10iAfoSK0R5xg06Re6ZeI9uLZ
	B12LEXMNHCAFhuhXKToQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1S-000000047K5-3LYb;
	Sun, 06 Dec 2026 21:43:54 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1P-000000047IR-0X1E
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:43:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593429;
	bh=lDgLU14oOY7Y+5ltN0juYDrUO6yJTUqHALU4qTrdMxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=exOH1ahc3fMxg7R5LWhU4kH0zyQVtsTmzoOLp9CbdZgKOijTRU11zf4EjEfY3gCp0
	 t93M5bQATN+g6X3vOTFXh8gY3WLwiKxIp8NmbSp8F4ZJmBKOQqrxvlaB+NEybeU6NN
	 Is78DcgvWzoUQuOl7RIdXahveHs85721S8Q8ZkLS3LV5TgeDRW/jsUKSM/u67SDbqY
	 Au8sH+67Ap3NouNgqv+Mk2YRfPEgXux6FpvsAs+OvZkeoK/30nmcbGyyn7MKA/BMPu
	 R7kxAi2W8mY1+dL9yeAByrIe1UWekut9I5fnpUtwi8xyy02HIJjxBiLRJfwiaHdByE
	 APMb93ljD0TJw==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 450F81C0626;
	Sun, 06 Dec 2026 23:43:47 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:04 -0500
Subject: [PATCH 2/5] irqchip/imx-irqsteer: Use the implicit irq mapping
 disposal on remove
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-irq-rm-mappings-v1-2-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
In-Reply-To: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
To: Thomas Gleixner <tglx@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Zhipeng Wang <zhipeng.wang_1@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_134351_342711_0B8A0CD4 
X-CRM114-Status: GOOD (  10.24  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

irq_domain_remove() can dispose of the active irq mappings automatically
if a specific domain flag is set; use that instead of open-coding the
irq mapping disposal.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 drivers/irqchip/irq-imx-irqsteer.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/irqchip/irq-imx-irqsteer.c b/drivers/irqchip/irq-imx-irqsteer.c
index d005edf1d80e7f640db475e50b75e4f1af780007..09800267dbce215862b7a71f97699e78ad5e2bec 100644
--- a/drivers/irqchip/irq-imx-irqsteer.c
+++ b/drivers/irqchip/irq-imx-irqsteer.c
@@ -252,6 +252,7 @@ static int imx_irqsteer_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "failed to create IRQ domain\n");
 		return -ENOMEM;
 	}
+	data->domain->flags |= IRQ_DOMAIN_FLAG_RM_MAPPINGS;
 	irq_domain_set_pm_device(data->domain, &pdev->dev);
 
 	for (i = 0; i < data->irq_count; i++) {
@@ -290,9 +291,6 @@ static void imx_irqsteer_remove(struct platform_device *pdev)
 		irq_dispose_mapping(irqsteer_data->irq[i]);
 	}
 
-	for (unsigned int hwirq = 0; hwirq < irqsteer_data->reg_num * 32; hwirq++)
-		irq_dispose_mapping(irq_find_mapping(irqsteer_data->domain, hwirq));
-
 	if (ret >= 0)
 		pm_runtime_put_noidle(&pdev->dev);
 }

-- 
2.47.3


