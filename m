Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAAC606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cZ0PuVz1;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H+6gFBYp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Xbxp11rrTbpwAszChyyM6WhiSeh+468dev3Wuk9t6q4=; b=cZ0PuVz1FlaX8YAJIR/n//Dy6G
	04yynNsDXc4Y35M+JUJYVYaSCcWz8eDNrhpIL5KVWfuihxEZBEz+QkDKS54XuyPUtChcovNbwrUjs
	jWft7cQdBa1+i9pVmWQf1uA4efXfmkYzZLo+plAYoyh1TKTFQgpUR756Y5su92SzgQELX5cIEuD1x
	SBz6clr3aMVIJY5oqDGk1GOqL/KfXBdtErXDmqUA/ANyCDU0VIvYGaTfXhvTr6xzH8rNoNiDEikcI
	3KHoYVuFTws7f/ZXllHGieSdOOVKnwjJiMya1LeXHKy+fJTmmpk0Z7pvQ22Wwjlkw2Z9nybQB4Nl6
	2GhTRQIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Qz-00000006geD-3OVO;
	Mon, 14 Dec 2026 08:29:25 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Qw-00000006gbh-1GV8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:29:23 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d3853b1;
	Mon, 14 Dec 2026 16:29:19 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: st: install the irq mux handler after the GPIO banks
Date: Mon, 14 Dec 2026 16:29:19 +0800
Message-ID: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273abaa3003a1kunm430e8cfc190262
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaShlIVktLS05NTEhLGUtJGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=H+6gFBYpH7J/wv1u6S85tWbuoMBxMMHAfj3jmgBcmo84IcyebvlXgvd2FgFY+oXYrM57k2ILuWlPkxMhMuSAEyl1n9on5gBJZ3/rd3H+VCWNz9OzGUvKayXMtDMWuRuI0PmxDjCi9xXc/JT3FG3Qo1U71ewXho95FJB8vsn8RWI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Xbxp11rrTbpwAszChyyM6WhiSeh+468dev3Wuk9t6q4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002922_529794_8B000D4C 
X-CRM114-Status: GOOD (  11.29  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

st_pctl_probe_dt() installs st_gpio_irqmux_handler() for the shared
GPIO interrupt before the loop that maps each bank and initializes its
lock, and irq_set_chained_handler_and_data() activates the parent
interrupt before returning.  A bank interrupt left pending by the
firmware then runs __gpio_irq_handler() with a NULL bank base and a
zeroed lock, and the fault in hard IRQ context panics the kernel.

Install the handler after all GPIO banks have been registered.

Fixes: 727b0f71a56d ("pinctrl: st: Add Interrupt support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested (default and W=1) with the patch on v7.3
(c03c1a14507d); the patched object builds without new warnings.  The
patch applies to v7.4-rc6 (292ac9b693fa) and to the master snapshot
b3b75d4f18c4.  No runtime test was possible: the driver is built-in
only and needs an STiH407 device tree, which the x86 test kernels do
not have.  checkpatch --strict is clean.

 drivers/pinctrl/pinctrl-st.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-st.c b/drivers/pinctrl/pinctrl-st.c
index 8ce88e591f47..f82acf54e309 100644
--- a/drivers/pinctrl/pinctrl-st.c
+++ b/drivers/pinctrl/pinctrl-st.c
@@ -1621,9 +1621,6 @@ static int st_pctl_probe_dt(struct platform_device *pdev,
 		info->irqmux_base = devm_platform_ioremap_resource_byname(pdev, "irqmux");
 		if (IS_ERR(info->irqmux_base))
 			return PTR_ERR(info->irqmux_base);
-
-		irq_set_chained_handler_and_data(irq, st_gpio_irqmux_handler,
-						 info);
 	}
 
 	pctl_desc->npins = info->nbanks * ST_GPIO_PINS_PER_BANK;
@@ -1667,6 +1664,10 @@ static int st_pctl_probe_dt(struct platform_device *pdev,
 		}
 	}
 
+	if (irq > 0)
+		irq_set_chained_handler_and_data(irq, st_gpio_irqmux_handler,
+						 info);
+
 	return 0;
 }
 
-- 
2.43.0

