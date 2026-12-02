Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2DE606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bg5+JwjZ;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hKuBLsBW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qUfpgeUZRpVCeCH/pUEG6pDlSxYm5CIbKPUtqSmr/HU=; b=Bg5+JwjZz1pmpSnCNylZPFbOBn
	SFyZCCZxpx4l+gduPCZESC/dlQ37iqrL929JxQ8cWpaCFHJHQXRj5MS6YmyICTQxJxmFAckccSXMV
	fElXzILWmpnVXIOf8yVY7Dlcldu62hEheaT2IXeI/xpSmz1NH2Wwpr5BOhIFLi3t2Qm7cRzgTbcEB
	q8AEtGK6IfKNjG3G68XwSSi2PVpiieLv09dYM/HH0GvAZXyziJBntQ/92Eir9uNzALyeEVaCnNoWY
	PKW+7/DULd+CiNz2SY+94il7hqVgvdw3GPQapxJHldBcdhqSxRB/u3E0ZecTx9sWQMIVX0DUFuYeM
	+Uob45rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjpV-0000000BWZH-0Oq8;
	Wed, 02 Dec 2026 12:53:01 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjpR-0000000BWYd-248M
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:52:59 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d68c4aa;
	Wed, 2 Dec 2026 20:52:49 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ludovic.desroches@microchip.com,
	linusw@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: at91-pio4: Fix potential stale IRQ data on probe failure
Date: Wed,  2 Dec 2026 20:52:48 +0800
Message-Id: <20261202125248.183009-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa236d096b203a2kunm758975a64c675f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThhPVkNLTBpKSx1PGkMaTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=hKuBLsBWCHFOQ2tq1RO6IfwPEsjxWWYiDcfXx23+ctY8k78TzU9SDXOUbabojT+XCi8LenLh85NJUKrTT1YDVsRZ49Gbg6J5V2zwUKzMpORXeW6uTw9lMl/GU5cJyFbTdx2KuG9Jytj+P/alPc2H7j8D0fRNrUj4znRnfw7CX+A=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=qUfpgeUZRpVCeCH/pUEG6pDlSxYm5CIbKPUtqSmr/HU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_045258_268669_78EABDCD 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Probe installs chained handlers and IRQ mappings before GPIO and pinctrl
registration can fail. Error cleanup releases the controller while
leaving those handlers and per-IRQ chip data referencing it.

Install the handlers only after successful initialization, and dispose
of created mappings before removing the domain on failure.

Fixes: 776180848b57 ("pinctrl: introduce driver for Atmel PIO4 controller")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pinctrl/pinctrl-at91-pio4.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-at91-pio4.c b/drivers/pinctrl/pinctrl-at91-pio4.c
index ccddbe4646c8..ec6d973d93a2 100644
--- a/drivers/pinctrl/pinctrl-at91-pio4.c
+++ b/drivers/pinctrl/pinctrl-at91-pio4.c
@@ -1208,7 +1208,6 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 			return ret;
 		}
 		atmel_pioctrl->irqs[i] = ret;
-		irq_set_chained_handler_and_data(ret, atmel_gpio_irq_handler, atmel_pioctrl);
 		dev_dbg(dev, "bank %i: irq=%d\n", i, ret);
 	}
 
@@ -1221,6 +1220,11 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 	for (i = 0; i < atmel_pioctrl->npins; i++) {
 		int irq = irq_create_mapping(atmel_pioctrl->irq_domain, i);
 
+		if (!irq) {
+			ret = -ENOMEM;
+			goto irq_domain_remove_error;
+		}
+
 		irq_set_chip_and_handler(irq, &atmel_gpio_irq_chip,
 					 handle_simple_irq);
 		irq_set_chip_data(irq, atmel_pioctrl);
@@ -1252,6 +1256,10 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 		goto gpiochip_add_pin_range_error;
 	}
 
+	for (i = 0; i < atmel_pioctrl->nbanks; i++)
+		irq_set_chained_handler_and_data(atmel_pioctrl->irqs[i],
+						 atmel_gpio_irq_handler, atmel_pioctrl);
+
 	dev_info(&pdev->dev, "atmel pinctrl initialized\n");
 
 	return 0;
@@ -1260,6 +1268,8 @@ static int atmel_pinctrl_probe(struct platform_device *pdev)
 	gpiochip_remove(atmel_pioctrl->gpio_chip);
 
 irq_domain_remove_error:
+	for (i = 0; i < atmel_pioctrl->npins; i++)
+		irq_dispose_mapping(irq_find_mapping(atmel_pioctrl->irq_domain, i));
 	irq_domain_remove(atmel_pioctrl->irq_domain);
 
 	return ret;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

