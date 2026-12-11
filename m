Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8AC606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m31mq96p;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dAsfuEtI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UPeJ7NTb3CZOfuHDL1O2VrTqbbT+7pmzp2pfw4Lv964=; b=m31mq96p/6l0GrepaLjdUbKNGE
	nk9N9vrGUEjgLMp8iek5qDWS/1miMuUz5dtZvuDVKo4Zw1OHdSGHaU4P8zqwjhJ4rczJsppadNd1F
	FncF7AEvKMbl9vd+aW7OIJGYcKL0Yf/vKdZapTvC04j5RfGPTPHztnARwC/UuOLV0UoBher+3Se81
	c+GkCEiXhPM9kM/8c5znJZSQnnBEcNkmszKO7cv9Ovo+4a3gPKqdlVo+K2nOV3NWJwMIPzsl6DIeo
	PQAnayRJWgA/W7Sny+jUndSEI1CcOhBRBFjnGIpcvDV5SIVxu7eL33sOTpBWKNYKIE1t1+IOuq9jV
	1hv38/xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pV-00000000p2F-1FKQ;
	Fri, 11 Dec 2026 13:38:33 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pN-00000000ozu-1SgO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:38:32 +0000
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d348b2;
	Fri, 11 Dec 2026 21:38:20 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: linusw@kernel.org
Cc: antonio.borneo@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pinctrl: stm32: Unregister GPIO banks before releasing them
Date: Fri, 11 Dec 2026 21:38:19 +0800
Message-ID: <20261211133819.20263-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa265537db703a1kunme743399fdf72c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUpOVktDSxpLHhoaQh4ZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NCSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=dAsfuEtIEOfjPjENQEiptdpoLKcxcgwRkYrjmo1SppSx7tjS1a8yVwOcJApo8Zb1mEB9TH3AcbxdmRneN3UY+I5H83T1IQha5CqOfF7pcEIK3Qgex3KSbN2zIfVJk2aW5ar5a7+981xSnAQO+FNiYL0YFZ3kUwZ2w4oGqqDgnkY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=UPeJ7NTb3CZOfuHDL1O2VrTqbbT+7pmzp2pfw4Lv964=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053826_378945_6DE37925 
X-CRM114-Status: GOOD (  11.81  )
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

GPIO banks registered at probe remain accessible after unbind, when
devres releases the banks and their register mappings. Unregister the
banks while their IRQ domains and legacy pin ranges are still usable.
Dispose of both after removing each GPIO chip, including during probe
failure.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: aceb16dc2da5 ("pinctrl: Add STM32 MCUs support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pinctrl/stm32/pinctrl-stm32.c | 68 +++++++++++++++++++--------
 1 file changed, 49 insertions(+), 19 deletions(-)

diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm32/pinctrl-stm32.c
index 405ebb22c9ea..9c1561485b1f 100644
--- a/drivers/pinctrl/stm32/pinctrl-stm32.c
+++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
@@ -1625,6 +1625,34 @@ static struct stm32_desc_pin *stm32_pctrl_get_desc_pin_from_gpio(struct stm32_pi
 	return NULL;
 }
 
+static void stm32_gpiolib_release_bank(struct stm32_pinctrl *pctl,
+				       struct stm32_gpio_bank *bank)
+{
+	unsigned int i;
+
+	if (bank->range.gc)
+		pinctrl_remove_gpio_range(pctl->pctl_dev, &bank->range);
+
+	if (bank->domain) {
+		for (i = 0; i < STM32_GPIO_IRQ_LINE; i++)
+			irq_dispose_mapping(irq_find_mapping(bank->domain, i));
+		irq_domain_remove(bank->domain);
+	}
+}
+
+static void stm32_gpiolib_unregister_banks(void *data)
+{
+	struct stm32_pinctrl *pctl = data;
+	unsigned int i = pctl->nbanks;
+
+	while (i--) {
+		struct stm32_gpio_bank *bank = &pctl->banks[i];
+
+		gpiochip_remove(&bank->gpio_chip);
+		stm32_gpiolib_release_bank(pctl, bank);
+	}
+}
+
 static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode_handle *fwnode)
 {
 	struct stm32_gpio_bank *bank = &pctl->banks[pctl->nbanks];
@@ -1673,8 +1701,6 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 		range->base = range->id * STM32_GPIO_PINS_PER_BANK;
 		range->npins = npins;
 		range->gc = &bank->gpio_chip;
-		pinctrl_add_gpio_range(pctl->pctl_dev,
-				       &pctl->banks[bank_nr].range);
 	}
 
 	if (fwnode_property_read_u32(fwnode, "st,bank-ioport", &bank_ioport_nr))
@@ -1692,18 +1718,6 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 	bank->rif_control = pctl->match_data->rif_control;
 	spin_lock_init(&bank->lock);
 
-	if (pctl->domain) {
-		/* create irq hierarchical domain */
-		bank->fwnode = fwnode;
-
-		bank->domain = irq_domain_create_hierarchy(pctl->domain, 0, STM32_GPIO_IRQ_LINE,
-							   bank->fwnode, &stm32_gpio_domain_ops,
-							   bank);
-
-		if (!bank->domain)
-			return -ENODEV;
-	}
-
 	names = devm_kcalloc(dev, npins, sizeof(char *), GFP_KERNEL);
 	if (!names)
 		return -ENOMEM;
@@ -1721,8 +1735,24 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 
 	bank->gpio_chip.names = (const char * const *)names;
 
+	if (pctl->domain) {
+		/* create irq hierarchical domain */
+		bank->fwnode = fwnode;
+
+		bank->domain = irq_domain_create_hierarchy(pctl->domain, 0, STM32_GPIO_IRQ_LINE,
+							   bank->fwnode, &stm32_gpio_domain_ops,
+							   bank);
+
+		if (!bank->domain)
+			return -ENODEV;
+	}
+
+	if (range->gc)
+		pinctrl_add_gpio_range(pctl->pctl_dev, range);
+
 	err = gpiochip_add_data(&bank->gpio_chip, bank);
 	if (err) {
+		stm32_gpiolib_release_bank(pctl, bank);
 		dev_err(dev, "Failed to add gpiochip(%d)!\n", bank_nr);
 		return err;
 	}
@@ -1994,15 +2024,15 @@ int stm32_pctl_probe(struct platform_device *pdev)
 		pctl->nbanks++;
 	}
 
+	ret = devm_add_action(dev, stm32_gpiolib_unregister_banks, pctl);
+	if (ret)
+		goto err_register;
+
 	dev_info(dev, "Pinctrl STM32 initialized\n");
 
 	return 0;
 err_register:
-	for (i = 0; i < pctl->nbanks; i++) {
-		struct stm32_gpio_bank *bank = &pctl->banks[i];
-
-		gpiochip_remove(&bank->gpio_chip);
-	}
+	stm32_gpiolib_unregister_banks(pctl);
 
 	clk_bulk_disable_unprepare(banks, pctl->clks);
 	clk_bulk_put(banks, pctl->clks);

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

