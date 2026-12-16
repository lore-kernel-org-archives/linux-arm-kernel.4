Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FF0606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NWfLNXLV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ps8GkIG3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZQLI6ZIq99Erzu4rlNqAfZLBfrdOaFrt6fWfmR4DEyo=; b=NWfLNXLVgOUXFj
	KKPDqhHW9WxXchFbcsc3bD4UYVHsj5oKceX1KlrqRgnCWyf9oPFIpiWGCAp1BPHf2Jz6+eqrwr9Fs
	X1PlZvuNk9eE80jBZ5NyK7hJ1aN5E6JpNVyQQ8IkYQAY/EK8Bpvq+kq+e00S06oT2G/JWtqaWhMCw
	IaqJJ8SrhK1GfXRsShVoUGoiBpuFGbpjeOLvqU06r5S9LAUE9AkjNHvg0MmB12kI0Fu4cr4EnxfH0
	VygFe5+lSAw4M+IZejI7BjIzqofwO+YWsx6B+bRw458dieRzm7zRj0jrpwNzZI190rXgJ6Hx5SHS2
	rV+hi0c5Qx88UmBVqYLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdilN-0000000CkIz-0emH;
	Wed, 16 Dec 2026 06:45:21 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdilK-0000000CkIc-2ky7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:45:20 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso845828a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403517; x=1798008317; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQLI6ZIq99Erzu4rlNqAfZLBfrdOaFrt6fWfmR4DEyo=;
        b=Ps8GkIG3QsC5jdnkQX+Z5cubX86IV18azGkHs+qhsLzAnPOfVNe40g/5mhPUFBt7fW
         xdInTsJnzms9UbJkddh+BhfAGu5wXPoiYIOxvjZVJQYpuaDJ36+JSZ5aNcw2m7eqk63E
         C5Cbj7p6z8KoKD82dMCL7kS4KqVSx4yvJN9FigLK5LQgrkqajkHzGm+U63MxNgaQFGoJ
         hw7O/g+JOlPKqWJ++bdRGb8KeA4u+1IJqBhaPAiQ56J9/kcvsaG5VMh+/xozeWGdyKUE
         OrVIiRUxQuqAnLpi8YKZ007hchgupWSkElO3+RqakL9f4GSR4JdBAfxs3SBG2RlRwp65
         DPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403517; x=1798008317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQLI6ZIq99Erzu4rlNqAfZLBfrdOaFrt6fWfmR4DEyo=;
        b=pfc0KXapQU/mVjUJ1KUoxyBJVBI6EUyrKnph/WOUfRtlN+DDd0m6aA9NXiyDTocEo/
         5IKPWwxAhdYd0cHKuYpmExLyySP+MoCYH5zLXRu1xHkALzNwsohlPLBZymRxEkNKGSZb
         FaQIrF+p9aLqfg+LiahWZxDKiz7mthCvfakYo/6wwzCnugCl6glI9J62+U9241vxJ92F
         XgwFYcnHfiHUCGnlzFAdNhAlDG+zywC2bQjycD+RycTLUoCnOswTHKIR6pQsDcgxIyS7
         3in5gh7tP9ApzyVAgn/MiS0goqJtcdvv7P/n8eka529KNPLk1yQjYhzWebjZ4zPlQLj2
         jtYQ==
X-Forwarded-Encrypted: i=1; AL+hErHpBj+FbX5dWgJ2EZI81HI3mPqVc5MKNyRA1a8tcP1iTyounAAkuPxbj4+POffPYUm4+4eRaU0+Of7mEgj4+mbt@lists.infradead.org
X-Gm-Message-State: AB4q+uFDnb1JyQOjt7Ny3rk1um1lvPI4T7e0VM70MJNsvESONikaBE2d
	1x40QN/IcrJbB/ImpxPtK+3UWfOuYiVmcPwTIlXK4rBUJWTDRzN0PDhG
X-Gm-Gg: AZFdTZegmSSXkeVy4FR3jXLWPAv55VL/lxJg1rXq/vQNtORbmG0SPL0PoibRbr6GTDF
	248XwD+8+D81LH+Mhy5jNWS0p12pFfmb+g2EoaC+Ul/6Q1ee5G7Xg6BGKhQWuZN2HpL17+uoREH
	tu2MZwclYlm4kdHNfl9aiBfmhNpTwu2aG7Y2XjEf+JwnnzEkwSuDr8xhJM4Zo5kdYXrdJ5CkKKZ
	bA9aQfDb5ezkf8yiPv4N0YXnq+HETQIlR6z/AWaHYJTGyHoclk7MyhkM8nMwv8r+8olxBYBd18w
	sJT+8joNaw8lh9Ax/Yk9gb0jbL/1V6vDfMJtGzxbVjd5UcGpTIFTy+ii2Fzuj5IQ9iO5JwCe0CW
	MQmd6UcAmJpjk2wfO4T8YCnrYvMbB505ShSk1chwj/hzVgKFEiNaassk+W0SHnzp94/f93Jxqcx
	lhJpFyXwQRAtN/bz+sc1mbkbdEEXkBz6YzJ+SIldxHXQpB8rzNbHSUQKmKIysMasU1QuvYtVVPz
	sTOegtRYb9rAJQ+BSsBW/kxa/SbqwaNEFSAJtYl/mtMqDIrGhx7n5BWz64GALEKng6t0uiy5yDP
	N0S3aMirMcVYPkcTzNNNfH9gQoiAndDQXByLtYHLfISbgY9u8Xyj+zxjhz6Zrg==
X-Received: by 2002:a17:90b:5410:b0:3b4:12a9:2d8 with SMTP id 98e67ed59e1d1-3b945e6133emr1778798a91.2.1797403517216;
        Tue, 15 Dec 2026 22:45:17 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm8007422a91.15.2026.12.15.22.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:45:16 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
Date: Wed, 16 Dec 2026 14:44:57 +0800
Message-ID: <20261216064457.101474-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_224518_701774_AD1C12C1 
X-CRM114-Status: GOOD (  15.50  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
.irq_set_type(). These callbacks run with the IRQ descriptor raw spin
lock held. uniphier_gpio_reg_update() then takes priv->lock with
spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
an invalid wait context.

Protect register updates with a raw spinlock. The lock only protects
short MMIO read-modify-write operations, so it is safe in atomic
context. Use the scoped guard helper to keep the lock and unlock paired.

This was found by static analysis; no runtime trace is available.

Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Use guard(raw_spinlock_irqsave)(&priv->lock) instead of manual
  raw_spin_lock_irqsave()/raw_spin_unlock_irqrestore(), as suggested by
  Linus Walleij.
- Remove the stray blank line between Fixes: and Signed-off-by:.

Link: https://lore.kernel.org/all/20261213093103.176418-1-shanshanzhang711@gmail.com/
---
 drivers/gpio/gpio-uniphier.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index cafbd5f957d6..7535a2836c72 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -4,6 +4,7 @@
 //   Author: Masahiro Yamada <yamada.masahiro@socionext.com>
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/gpio/driver.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
@@ -29,7 +30,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -59,15 +60,13 @@ static void uniphier_gpio_get_bank_and_mask(unsigned int offset,
 static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 				     unsigned int reg, u32 mask, u32 val)
 {
-	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	guard(raw_spinlock_irqsave)(&priv->lock);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -374,7 +373,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
-- 
2.43.0


