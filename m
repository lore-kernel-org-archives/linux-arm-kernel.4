Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D3F606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R0gEjCrs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwxHjGsX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hAaEqwjNeBK+l10RixX5xRdSnQOJVDUn6SoAquzynLQ=; b=R0gEjCrsAKc7Mq
	1VG5an1Pk6xZtpokizN8aIHPuuQ/pCvjL9iKU7yHntWg3yFp90u2UboWypegAU6dNs5rHhCPrLtVX
	HY2in9DYEeAT2NUcUHRU/ntSdCPszXwl4FuF+NHXyPOae8KFIgI2hTeB4jnfaUb7a1Je9WJI7gg0X
	bZSrUE0v6Nq8ugRPKHOVy/dWZNSxngWHT5Ij+YZXWC9I25JYvn8p+Cmyz5ut1gbuNQfRvje+Licn6
	NP+mah7jlfcoACP7Eb9njr7rcGQ91tV2DYlQVMQyoUjggcRSwU5Dg80/vbfYv7d7C6Li76GfHJRdq
	Tounxhfs0TY3WoeohXXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgi6-0000000Aqrs-1GPW;
	Wed, 02 Dec 2026 09:33:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgi4-0000000AqrM-3TLq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:33:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 95AD740102;
	Wed,  2 Dec 2026 09:33:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407F71F00927;
	Wed,  2 Dec 2026 09:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203988;
	bh=hAaEqwjNeBK+l10RixX5xRdSnQOJVDUn6SoAquzynLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jwxHjGsX/Ck/7YTfRpVzzMMOxBj+DFg0Y3//bOc8c6WBsV96aB11kZ2A9pNF0Zd43
	 jssAAUzDGgpSCX6IdtrSXuKORnc0W0hAsuwgN7ARsc5K2XD5Mx+FWmVlOTgJTMbEIo
	 6nVT8r2fTptS7e8ANVOV4cLzTAvYV1Y2Wj06lCPHjo01vie7jry1GQSK9nrW8Xj+6v
	 3Azag9u5XokPurb9Ays2RZ3SpZExHJ3dvVnhEfgoQ7klSZ4IK2ZmdqbS2Z5Z7zYs6S
	 0URpK1uHJXlzf3gaT2MgAfPmUMm4lrlEE6AAzNk6gOwZG+9YtAFWqnd5o88r49pOQv
	 sf1Bmls2vukwQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Ju Nan <junan76@163.com>,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 11/12] pinctrl: stm32: Protect irqmux restore with hwspinlock during resume
Date: Wed,  2 Dec 2026 09:30:05 +0000
Message-ID: <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Four IRQ lines share each 32-bit EXTI mux register in SYSCFG, and on
heterogeneous multi-core SoCs (such as STM32MP1) those registers are
shared with a remote coprocessor.  While stm32_gpio_domain_alloc()
serialises regmap_field_write(pctl->irqmux[...]) with both
pctl->irqmux_lock and pctl->hwlock, stm32_pinctrl_restore_gpio_regs()
updates pctl->irqmux[offset] during resume without acquiring either
lock, risking a read-modify-write race with the coprocessor.

Acquire pctl->irqmux_lock and pctl->hwlock around the irqmux register
restore in stm32_pinctrl_restore_gpio_regs().

Fixes: e2f3cf18c3e2 ("pinctrl: stm32: add suspend/resume management")
Closes: https://sashiko.dev/#/bug/linux-f428a25e-342d-4e81-bdba-0948cff6c22d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/stm32/pinctrl-stm32.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm32/pinctrl-stm32.c
index 01c8a646d9a0..897da5fafaf4 100644
--- a/drivers/pinctrl/stm32/pinctrl-stm32.c
+++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
@@ -2094,9 +2094,27 @@ static int __maybe_unused stm32_pinctrl_restore_gpio_regs(
 			return ret;
 	}
 
-	if (pin_is_irq)
+	if (pin_is_irq) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&pctl->irqmux_lock, flags);
+		if (pctl->hwlock) {
+			ret = hwspin_lock_timeout_in_atomic(pctl->hwlock,
+							    HWSPNLCK_TIMEOUT_MS);
+			if (ret) {
+				dev_err(pctl->dev, "Can't get hwspinlock\n");
+				spin_unlock_irqrestore(&pctl->irqmux_lock, flags);
+				return ret;
+			}
+		}
+
 		regmap_field_write(pctl->irqmux[offset], bank->bank_ioport_nr);
 
+		if (pctl->hwlock)
+			hwspin_unlock_in_atomic(pctl->hwlock);
+		spin_unlock_irqrestore(&pctl->irqmux_lock, flags);
+	}
+
 	return 0;
 }
 
-- 
2.56.1.911.g883d8bcb20-goog


