Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF18A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fU5AfxME;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UkzyA1OV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1XToIcWJYJo/lWdisgbh8tNjzvY9E9InggcwiQTgEF0=; b=fU5AfxME8wRKNF
	IhKq8BBSR0KdMTyVdr1o9CUccOK8vkNhFKhMBCTBHDxCL5BVyLAlIbNl/zaWOjguxozqvZpUIsSWC
	Dr8ODVZ48NnHui7gKbt3y9o5yoLNije9KSSbFw2jepoMrukwdmI65/xOASls9RwMxawlsa7G2rgui
	AWuS4bNz8l0WjQuCAxm8LuhhTh35fhYDT8j3mCJVlM9IwRSr8iGAuJy37929/fStCXIrYTesiCdut
	t5GDWdnlcCNllxQy+LQvZvgdCwUHPiDzP2+Ws/TV1M4RIpTGiufpkJlwEZiK72ujN048lNdwabUH8
	FTVlEcn3/Po+ihyq+HTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ38G-0000000Dzri-0VvR;
	Thu, 03 Dec 2026 09:29:40 +0000
Received: from out-158.mta1.migadu.com ([2001:41d0:203:375::9e] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ38D-0000000DzqC-2PN4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:29:39 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=OBhG3rKSYkfDJ62r960/cDnDYiasyBVzjU+vcAgwL8k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290175; v=1; x=1796894975;
 b=UkzyA1OVSJcuvETeemCx4JudHZf+BNBsVj3qhB0cdGE2odDF7G1P5uU6C7Ztsrx1xQ9JYa4K
 X1+zUze1hf5Kw4CQQmJQHpC417LDOzAKXHl+2lJDAlhvU3H57l4LE7sZR+SnfxrVaHPhoX8AZrG
 d4OBmA/9VaqMc6HkKRQ1HbRs=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e1203e1a8a8ae6a2;
	Thu, 03 Dec 2026 09:29:35 +0000
X-Mizu-Trace-ID: e1203e1a8a8ae6a2
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:13 +0800
Subject: [PATCH v2 1/8] irqchip/imx-intmux: Don't create parent mappings
 while counting channels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-imx-intmux-v2-1-a6db1eed3b5f@nxp.com>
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
X-CRM114-CacheID: sfid-20261203_012937_765941_47068529 
X-CRM114-Status: GOOD (  11.99  )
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

platform_irq_count() resolves every parent interrupt while counting the
channels. Resolving an interrupt creates a Linux IRQ mapping as a side
effect, so a probe failure before or during channel setup leaves
mappings behind for channels that were counted but never reached.

Count the interrupt entries with of_irq_count(), which does not create
mappings, and resolve each parent lazily with of_irq_get() in the channel
loop. of_irq_count() cannot return -EPROBE_DEFER, but of_irq_get() still
does when the parent interrupt domain is unavailable, so probe deferral
is preserved.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 73926dec52ab..7552a3d0c369 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -204,10 +204,8 @@ static int imx_intmux_probe(struct platform_device *pdev)
 	int channum;
 	int i, ret;
 
-	channum = platform_irq_count(pdev);
-	if (channum == -EPROBE_DEFER) {
-		return -EPROBE_DEFER;
-	} else if (channum > CHAN_MAX_NUM) {
+	channum = of_irq_count(np);
+	if (channum > CHAN_MAX_NUM) {
 		dev_err(&pdev->dev, "supports up to %d multiplex channels\n",
 			CHAN_MAX_NUM);
 		return -EINVAL;
@@ -244,10 +242,12 @@ static int imx_intmux_probe(struct platform_device *pdev)
 	for (i = 0; i < channum; i++) {
 		data->irqchip_data[i].chanidx = i;
 
-		data->irqchip_data[i].irq = irq_of_parse_and_map(np, i);
+		data->irqchip_data[i].irq = of_irq_get(np, i);
 		if (data->irqchip_data[i].irq <= 0) {
-			ret = -EINVAL;
-			dev_err(&pdev->dev, "failed to get irq\n");
+			ret = data->irqchip_data[i].irq;
+			if (!ret)
+				ret = -EINVAL;
+			dev_err_probe(&pdev->dev, ret, "failed to get irq\n");
 			goto out;
 		}
 

-- 
2.56.0


