Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72F0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MKKCp+tf;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=ingnJ4LX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1hEPIb8B/W0abrQvKDT0g8UcoydjepY4Epzjeo+6NSk=; b=MKKCp+tfQ308bJ
	cvNepXfamE/q/3TRTflnPh5O2/7UQoIiKwYuuQhZFliH92LAcFHy0hwS5017qXZAyhKFVe5hgtCkZ
	qNi0rjtNyFtMIwtrrIQxnmTRr9OShIPkOIOAdMKLpJSXQGWmT+Hycgzz6fFLpAyNxJJaeH4dv5HJC
	zuQ9wN4jlC3Jmam+MDi6lbxjoIr+F7PYnYvnn4DvU1KfBcJKF1NihCvlYLwmNZp/9TyFRo+m2gdfj
	6Jn2S8LXrls/eCDQw3DyE73hmmVQsIevqYMGdI578J8IiYIPDQdgmjABGwwjQSuLfJmu2SquL+uii
	VeCv+RWNwq9vBEhxjiYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1d-000000047Ro-38pM;
	Sun, 06 Dec 2026 21:44:05 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaK1W-000000047Lz-1bNO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:43:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593436;
	bh=owrhaiDE0BW7TaFhO2JO6Zqn3Hteefm3qViYfbxdHAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ingnJ4LXESH1/UHA0yK5SDLsBe4AGJMJ0t73cH/plmz7H6jKD1MyGHFnAvIKFAarv
	 X2KDodaDakYaUEcn4TilDAWb1kwcuotiSGrOiji5Reml8Cn8jvoP23310it9GUJUQT
	 +VXitymHu3jilWeJiiJISHUpPikHy9z5zU45f5qWIC5EyOArsBZwvJpOkOnKDBH3bD
	 Z9PZzJjGrI2Cvun2Or+QR48FhKp48A5HwY4M16/jL54F+mzZhdVJ9WCrbur3+TbhzV
	 3GwS8O00ybCD50DHUa5JCQK8fej0dGbc1ufk/nONRJ3BWWJEHQyhgAHsyX0wZmN8DJ
	 S2db3IOEnpi1w==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 6C4C21C03EC;
	Sun, 06 Dec 2026 23:43:54 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:07 -0500
Subject: [PATCH 5/5] irqchip/stm32mp-exti: Use
 devm_irq_domain_create_hierarchy()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-irq-rm-mappings-v1-5-47f61a6ef487@rendec.net>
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
X-CRM114-CacheID: sfid-20261206_134358_607980_41E4BABB 
X-CRM114-Status: GOOD (  10.19  )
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

Use the new devres-managed sibling of irq_domain_create_hierarchy() and
avoid calling devm_add_action_or_reset() and implementing a devres
action handler that just wraps irq_domain_remove().

While at it, pass a domain flag to have the irq mappings disposed of
automatically on domain removal. Failing to dispose of any active irq
mappings before removing the domain leaves behind dangling pointers to
the removed domain structure, as irq_domain_remove() makes no internal
checks (and this behavior is documented).

Signed-off-by: Radu Rendec <radu@rendec.net>
Fixes: cfbf9e497094 ("irqchip/stm32: Use a platform driver for stm32mp1-exti device")
---
 drivers/irqchip/irq-stm32mp-exti.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/irqchip/irq-stm32mp-exti.c b/drivers/irqchip/irq-stm32mp-exti.c
index a19e91fbd0100f8b230aaab0292f2bdaf497545a..9f50657780e649d51fbd623657eb482f0f30e1e5 100644
--- a/drivers/irqchip/irq-stm32mp-exti.c
+++ b/drivers/irqchip/irq-stm32mp-exti.c
@@ -611,13 +611,6 @@ static void stm32mp_exti_check_rif(struct stm32mp_exti_host_data *host_data)
 	}
 }
 
-static void stm32mp_exti_remove_irq(void *data)
-{
-	struct irq_domain *domain = data;
-
-	irq_domain_remove(domain);
-}
-
 static int stm32mp_exti_probe(struct platform_device *pdev)
 {
 	const struct stm32mp_exti_drv_data *drv_data;
@@ -681,17 +674,16 @@ static int stm32mp_exti_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	domain = irq_domain_create_hierarchy(parent_domain, 0, drv_data->bank_nr * IRQS_PER_BANK,
-					     dev_fwnode(dev), &stm32mp_exti_domain_ops, host_data);
+	domain = devm_irq_domain_create_hierarchy(dev, parent_domain,
+						  IRQ_DOMAIN_FLAG_RM_MAPPINGS,
+						  drv_data->bank_nr * IRQS_PER_BANK,
+						  dev_fwnode(dev), &stm32mp_exti_domain_ops,
+						  host_data);
 	if (!domain) {
 		dev_err(dev, "Could not register exti domain\n");
 		return -ENOMEM;
 	}
 
-	ret = devm_add_action_or_reset(dev, stm32mp_exti_remove_irq, domain);
-	if (ret)
-		return ret;
-
 	host_data->dt_has_irqs_desc = of_property_present(np, "interrupts-extended");
 
 	return 0;

-- 
2.47.3


