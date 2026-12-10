Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D911606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uMoaiGBG;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dopx+T/K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JNpckd7KUA2wNDXEHQhsRmGs6pD67TVXLNpUxh55Puc=; b=uMoaiGBGuvfrKn
	J8SGrQkbPj34+b2DEGnrIuDcHY2dkqMUn9DetpJ3UFu0QKiuz+r9814Q4S/i+046X4oW93kPb4DUK
	xMTvbTGb2ohKXMbOANLs/hXPOmoNNg6zJhYGtAenyHXfiVcgh839OoFK5zu/2U1Z01P5FdEmZGObF
	63KXhcVzpEYoAFhsiQzMg4Us+ZLOv43xqC9XwY+0gpFk5i3nKm3wXBerai8J0V9cOtL1gi9A8p3OX
	MUREaMHhcuFY3alK3AgmbNV5IW8/2PsSdWqv4keJ9hWhFKyYNxjC7/Qa/7uIasnsA3kFCF61cP4Gg
	xUm/qThUVc95tRNkGALw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcTy-0000000Eoul-3DBn;
	Thu, 10 Dec 2026 11:38:42 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcTw-0000000Eot6-2tML
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:38:42 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70751fc32;
	Thu, 10 Dec 2026 19:38:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: krzk@kernel.org
Cc: s.nawrocki@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/2] pinctrl: s3c64xx: Remove EINT0 domains on probe failure
Date: Thu, 10 Dec 2026 19:38:33 +0800
Message-ID: <20261210113833.117434-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fbf888203a1kunmea708dff8fb7e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0tJVk1JS0sdTktDTR1ITFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=dopx+T/K4MLvvw/uK3lYG2ST7D0/dGEqcmT6ow+k9/BUBWfron30RHH9a9MV6tvYannVkVrmjLoRpffcY7krQfB3FSiiuSga0IIa/I5uJ/3oZElXl3szUy14kztvtQ/aTD6vgB1aVKYr7mLBqvS/AF1rRQlLGB3AjAd60wqMGVM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=JNpckd7KUA2wNDXEHQhsRmGs6pD67TVXLNpUxh55Puc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033840_946714_6EAFC8E4 
X-CRM114-Status: GOOD (  11.61  )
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

If GPIO registration or pinctrl_enable() fails, the EINT0 domains
remain registered with freed per-bank data.

Tie each domain to its host data and dispose of the IRQ mappings
before removing the domain.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 152a81a0b120 ("pinctrl: samsung: Finish initializing the gpios before registering them")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pinctrl/samsung/pinctrl-s3c64xx.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
index eb2d3e9bf9fc..687e51d91dda 100644
--- a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
+++ b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
@@ -684,6 +684,18 @@ static const struct irq_domain_ops s3c64xx_eint0_irqd_ops = {
 	.xlate	= irq_domain_xlate_twocell,
 };
 
+static void s3c64xx_eint0_domain_release(struct device *dev, void *res)
+{
+	struct s3c64xx_eint0_domain_data *ddata = res;
+	struct samsung_pin_bank *bank = ddata->bank;
+	unsigned int i;
+
+	for (i = 0; i < fls(bank->eint_mask); i++)
+		irq_dispose_mapping(irq_find_mapping(bank->irq_domain, i));
+
+	irq_domain_remove(bank->irq_domain);
+}
+
 /* list of external wakeup controllers supported */
 static const struct of_device_id s3c64xx_eint0_irq_ids[] = {
 	{ .compatible = "samsung,s3c64xx-wakeup-eint", },
@@ -744,8 +756,8 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 		mask = bank->eint_mask;
 		nr_eints = fls(mask);
 
-		ddata = devm_kzalloc(dev,
-				sizeof(*ddata) + nr_eints, GFP_KERNEL);
+		ddata = devres_alloc(s3c64xx_eint0_domain_release,
+				     struct_size(ddata, eints, nr_eints), GFP_KERNEL);
 		if (!ddata)
 			return -ENOMEM;
 		ddata->bank = bank;
@@ -753,9 +765,11 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 		bank->irq_domain = irq_domain_create_linear(bank->fwnode,
 				nr_eints, &s3c64xx_eint0_irqd_ops, ddata);
 		if (!bank->irq_domain) {
+			devres_free(ddata);
 			dev_err(dev, "wkup irq domain add failed\n");
 			return -ENXIO;
 		}
+		devres_add(dev, ddata);
 
 		irq = bank->eint_offset;
 		mask = bank->eint_mask;

