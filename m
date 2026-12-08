Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659DB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZQWPxhMS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzoEcbHI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q7yxy1g8e7MahWf5vIRpO9QYc+Y7z+b5R5M+/hXgT5M=; b=ZQWPxhMS9Lfqhq
	LEKFX1/BswglMrzxQyt3bfpp9eo7eUxovZcPNCrgsQkQhvxG5/95JclSp4NYCWgNGuo6XbgCtXc0X
	a6uD5IEYsWy4oPNbeHVZjwCwZZC3yEcK54jkbQdJDtevHycmhqgcxVmRdMwOq13yDQsltcq+nTz5M
	lrsWWQtguDnkL1xIRPr00eAEdbB1rectf/AljiorI2VbUkepkDfBXcVLSjXHFIMrWVrFDjP8HKc5i
	yvBpbaWPH/VclDvETWp2+hKQvVvCKOJzVT824E0J7vTW2PqFgdhNOLjejFzxsu4oUy87xGL60rER9
	wW9oFNtGtnX3LQNhmCpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxCC-00000009Qkq-3fFH;
	Tue, 08 Dec 2026 15:33:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxC7-00000009Qh9-42dl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:33:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B602540508;
	Tue,  8 Dec 2026 15:33:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF751F00A06;
	Tue,  8 Dec 2026 15:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744011;
	bh=q7yxy1g8e7MahWf5vIRpO9QYc+Y7z+b5R5M+/hXgT5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UzoEcbHITKOo1VaxfSCGyjhcQZRuSYWo/QWDdT0qUxia0C0bbhtcxcmnVmtR4IvK/
	 qiHikpbhZLJgoxbaeLxKTQJ9OeyPBz0vd1uGRy3XFtcXcwWEZLnQfw3vcDMWM5RiIF
	 /WCUMLrQaZgbgBPU20pNEusyDOeVFmeiSZwbDZyXUt5kreatHzSg+VVHK/2XFLGJI7
	 sdBX4WwBhEV0/oQAtYy6M8uL4f7tcqvVF5f7jQ+y5l+BlGDm0JEoDvSLLcDmDL+Ogv
	 jgnxXVzvySSZ6YWZpamgIm798RkhasxI+z2/RWBX3Lw+LO422+DJi17bVnOP090h0w
	 U6P/lspxVH4TA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Ju Nan <junan76@163.com>
Subject: [PATCH v2 10/11] pinctrl: stm32: Protect irqmux restore with irqmux_lock and hwspinlock during resume
Date: Tue,  8 Dec 2026 15:30:24 +0000
Message-ID: <20261208153145.1241156-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stm32_pinctrl_restore_gpio_regs() writes the shared EXTI irqmux
register via regmap_field_write(pctl->irqmux[offset], ...) without
holding pctl->irqmux_lock or pctl->hwlock.  Because the SYSCFG/EXTI
irqmux register is shared with a remote coprocessor and updated by
stm32_gpio_domain_alloc() under pctl->irqmux_lock and
hwspin_lock_timeout_in_atomic(), an unlocked read-modify-write during
resume can race with the coprocessor (or a concurrent IRQ domain
allocation) and corrupt unrelated mux entries.

Take pctl->irqmux_lock and pctl->hwlock with
hwspin_lock_timeout_in_atomic() around the irqmux regmap_field_write(),
matching stm32_gpio_domain_alloc().  Taking pctl->irqmux_lock together
with hwspin_lock_timeout_in_atomic() is necessary because
stm32_gpio_domain_alloc() bypasses hwlock->lock while sharing the same
STM32_MUTEX_COREID across Linux CPUs, and avoids premature jiffies
timeouts with a 1 ms deadline.

Fixes: e2f3cf18c3e2 ("pinctrl: stm32: add suspend/resume management")
Closes: https://sashiko.dev/#/bug/linux-c12c09d6-52b8-43f1-a6e1-2d235bf42d4c
Cc: stable@vger.kernel.org
Reviewed-by: Antonio Borneo <antonio.borneo@foss.st.com>
Reviewed-by: Ju Nan <junan76@163.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Retain pctl->irqmux_lock with hwspin_lock_timeout_in_atomic() and document why it is required (stm32_gpio_domain_alloc() uses _in_atomic() with shared STM32_MUTEX_COREID and avoids 1 ms jiffies-deadline timeouts)
 - Collect Reviewed-by tags from Antonio Borneo and Ju Nan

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
2.56.1.987.g2ec0ab4260-goog


