Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BBB606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w0EBf099;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=oKtqGzit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TxEPgJFI9mx1uk6oL8uL6Lq6ytGitlJeTkkklcU6oXc=; b=w0EBf099L2nRvw
	7GMR/7SGq7ftkNbCJIjTgutveM0xx+lGxvBLzELoNva1nxt74K6BXAgO1alNcOeu/Ul69M4ZdJaqH
	YXwJx2cUWU8+3snjD7tRNJoCaEiVomPuXEtEvhK7Llq4Gva9UNqicBmg3PVp7BsJI/O543sCApgu8
	2eqrG439fgwS6EOVK4SOxEIhEL72uB7EPC4pVRX818IWsC8XZ6ArKsdP6XvrAybmqBOXWY9LPlxfw
	i0nR1km4FDCJhaXQmFIVmW4Y7dhiCfA0ZSY4cJrnE9ZEEloCZBCGIjRLU4uCGnMI1Lw6NdtHQaiXM
	EIS29vPlj9mgdumlkn9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1Y-000000047NY-0Jsg;
	Sun, 06 Dec 2026 21:44:00 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1R-000000047J2-2M6I
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:43:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593431;
	bh=8opAHv6j17wCxoKI0sO1feeYF+Db4IaHSerIMZvKJhA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oKtqGzitl4tGZYg2deNTccZxVwAEwMMNHP6IRvITQPuRPJ+rWCpXuMR38pMGlISCC
	 c3ycb8NQcnJPHrjydx5s+f5d/qh8izak0GeXLR/h7w1cULV4TFnbcKHQGXeaLcSvQw
	 3icuOgIpTp3C7QxD716JDMexKewdw9aO2v6PV+mfAgfS6nB2BhcW/S4mr0BbX+ioHR
	 mpL2wVf2tgSm2R6i0tVuy69liaDPbM56l241Fi64juf75tcUMgchxu5JiXBNL71W80
	 DdWI6B4W3b2x5G7YrzcwK5jRTabWJb+PlnfX6xF0nEZupmcuG9jlVkkNETy+zvj2tn
	 9xkFY7f/F4ysQ==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id A7D361C0638;
	Sun, 06 Dec 2026 23:43:49 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:05 -0500
Subject: [PATCH 3/5] irqchip/ts4800: Use the implicit irq mapping disposal
 on remove
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-irq-rm-mappings-v1-3-47f61a6ef487@rendec.net>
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
X-CRM114-CacheID: sfid-20261206_134353_788420_05054FD1 
X-CRM114-Status: UNSURE (   9.78  )
X-CRM114-Notice: Please train this message.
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
 drivers/irqchip/irq-ts4800.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/irqchip/irq-ts4800.c b/drivers/irqchip/irq-ts4800.c
index af4b40feb5e6cbc4d3a76a9d236ab3ed7b1f8807..630487849d5411af369099b8e671712e56b491f4 100644
--- a/drivers/irqchip/irq-ts4800.c
+++ b/drivers/irqchip/irq-ts4800.c
@@ -129,6 +129,8 @@ static int ts4800_ic_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	data->domain->flags |= IRQ_DOMAIN_FLAG_RM_MAPPINGS;
+
 	irq_set_chained_handler_and_data(parent_irq,
 					 ts4800_ic_chained_handle_irq, data);
 
@@ -141,13 +143,8 @@ static int ts4800_ic_probe(struct platform_device *pdev)
 static void ts4800_ic_remove(struct platform_device *pdev)
 {
 	struct ts4800_irq_data *data = platform_get_drvdata(pdev);
-	unsigned int hwirq;
 
 	irq_set_chained_handler_and_data(data->parent_irq, NULL, NULL);
-
-	for (hwirq = 0; hwirq < 8; hwirq++)
-		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
-
 	irq_dispose_mapping(data->parent_irq);
 
 	irq_domain_remove(data->domain);

-- 
2.47.3


