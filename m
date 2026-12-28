Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98D5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 04:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uRN99gxL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHsWoUq3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vPgIn4xm8Dx5hRTbZaybXz49/PjX0Qoi+sM4vT0AwF0=; b=uRN99gxLVmsBgNhTkX3NY5TP3I
	MTmFWty8Ay7gDFpD9WXcN3uXxpIVaso+TTT1rjLXQ1Ppwwabp3arwT/TA4+eHhlsgW48qp6KeOLh4
	gC4WADDIV50ahcVJRHnf+g0DTyb4Z4KzE++viqY44RUO3wj9tMyl/LE+qd8VNugfATI2xAdIdrS6c
	Jh/RKW/RfugOjCPsr73h17WAxi9p8DlkPLJ0OgtnWPTYEtQY02fum0gbU6Jf9gXiUU45WXhwx8e56
	EiTrwTAO/J41cR8qUve+kjEHpWx7vlPJ4rIZwd8oMW+x7n+K6UyngWV/YWTTZwTf4uysShYjA2yw0
	YLOHSgrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2Vd-00000001ZR6-3Xiy;
	Mon, 28 Dec 2026 04:38:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2VO-00000001ZNN-2M2Z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 04:38:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D87E441D0;
	Mon, 28 Dec 2026 04:38:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432722;
	b=FznjVMfutCSc8BOC6E6yHn8iS8hC/w2semQhsLSvL3Wqy3V5JtaP/LRBRZl5/vV45Nrz
	 zraBsAEpAee1F5O7OaevyujwA1lIVuA7PztZhy6B/ZcmYdZuS95JBJAkITldxhPx2Oc9c
	 WBbcK8PG2zecifDAVc3XVOHfRwGeHjdf+UGuTvDuZJnjUbiwHmVO4eaV+vTrnPiCAWr6t
	 j6ec0+qaLTTOMYo11Nv2jrGMNzj4dG6hyBOUOq/CBNLQ262msHeTRpsxHKo3T2XTOZBML
	 Ra0XaVJ3NTdcSlda0oKhgnfh2Uyc67927QkdvqZtflxdSlmRtU5J7dNI0Xhb5YoM8hA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432722;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vPgIn4xm8Dx5hRTbZaybXz49/PjX0Qoi+sM4vT0AwF0=;
	b=cdqMBVPoyv5QR04nZQPGy7iSU0CyF/bRaMj412cZgssy0Mf74XMVh8fL4qypgUZLJ2id
	 h3UVhvJ9qZ8SG7cgpNhDiJyvOveFYXrt+ri4Ms8XqchDWQ2JZXjnJwcsD1JUFv4D2+e9o
	 vkgC/oj2+2Nu5CWDTwyXiVFqxTk4Jq0poqFLXvR/S+TwY8jg7YXKMk8qJOfdnVt+/x26j
	 TNVK6RtAADzOWtKas493zfHY4v1jytxY64qp20kRlS1wo23q5GTEPZRSvgvp3Dsl3UlPZ
	 55nQ+8B50bxsq5sB19fNhY23XX1yv5Nos2UF7e8twIl+uUHSfalvaID+qHEXcpHKTgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67B851F008B5;
	Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432722;
	bh=vPgIn4xm8Dx5hRTbZaybXz49/PjX0Qoi+sM4vT0AwF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oHsWoUq3lhXGw2/H1MezE46IWQ7PiWXMLBKXtbzT1zwty9X1iajgE0qb4BAcnmOr+
	 7PiU71nXLIupuTXkyq0LMYeVSsugGGoMerHtq2LaDHT9/WWOwSs1T2FBXubNljcytu
	 zFgbnstwXBFHsn/8gXctvh78L7vmJfT3Ay9MCPglevns6hPIamy7F7vqa50Jcj09pa
	 4yrGhTvL3wVtFkqK93yNHwHbtljCV6QXODLD6sY+noomBWoRoh/E/0KZl3SCmEN3Hh
	 UxoTmOyoWkazq7GCVJ7Jg1NTqMBUoLq1oRUBXc0wecAOvWnUyD4bOY8qkTm6rnmpva
	 tjizxihK4uHaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7606582A1;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:44 -0500
Subject: [PATCH 6/6] ARM: pxa27x: enable PCFR_PI2CEN when power I2C is
 enabled in DT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-6-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=1729;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=gMFEAoDzg67WmgHSDjGApHA8LVj61OwPAQbG2al8yUg=;
 b=AGrmhCHnJy1D4uHR4H+qi5AcYtY5Pj8DtlbhOxA13i1vksYeOzR39WzxSd2qRUNrtiYSv4Tj0
 xhGs4Yz661hAQAiPJhU699xkhxk2lXyO75ZsDriwR5D7wt3cRA83Wz4
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xingjian.du97@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xingjian Du <xingjian.du97@gmail.com>

On PXA27x SoCs, the Power Manager I2C (PI2C) controller at 0x40f00180
(used to talk to the core voltage PMIC) only drives its pins when
PCFR[PI2CEN] is set. Previously, legacy board files called
pxa27x_set_i2c_power_info(), which set PCFR_PI2CEN before registering
the controller.

With legacy board files removed and boards booting from Device Tree,
nothing sets PCFR_PI2CEN if the bootloader left it clear, so transfers
on the power I2C bus fail.

In pxa27x_init() (which runs at postcore_initcall, before i2c-pxa
probes), check whether /pxabus/i2c@40f00180 is enabled in the Device
Tree and set PCFR_PI2CEN if so.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 arch/arm/mach-pxa/pxa27x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/mach-pxa/pxa27x.c b/arch/arm/mach-pxa/pxa27x.c
index 617af2256..06bc4ef39 100644
--- a/arch/arm/mach-pxa/pxa27x.c
+++ b/arch/arm/mach-pxa/pxa27x.c
@@ -16,6 +16,7 @@
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/irqchip.h>
+#include <linux/of.h>
 #include <linux/suspend.h>
 #include <linux/platform_device.h>
 #include <linux/syscore_ops.h>
@@ -273,12 +274,24 @@ static int __init pxa27x_init(void)
 	int ret = 0;
 
 	if (cpu_is_pxa27x()) {
+		struct device_node *np;
+
 		pxa_register_wdt(RCSR);
 
 		pxa27x_init_pm();
 
 		register_syscore(&pxa_irq_syscore);
 		register_syscore(&pxa2xx_mfp_syscore);
+
+		np = of_find_node_by_path("/pxabus/i2c@40f00180");
+		if (np && of_device_is_available(np)) {
+			unsigned long flags;
+
+			local_irq_save(flags);
+			PCFR |= PCFR_PI2CEN;
+			local_irq_restore(flags);
+		}
+		of_node_put(np);
 	}
 
 	return ret;

-- 
2.98.0



