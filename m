Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F106606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZwnpM3ox;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWebONS2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=; b=ZwnpM3oxxVup0rr1q5y1nKNEHj
	gFlHy1v077tPTJrOHxx6VovrxmT08oPMnmA7i2WsWI86KftfXJrSMDOnWNyA9W2O2s6TkfSableK6
	s++NpwVMiaMoNmt1X8n1M4LUgOs4dUOu7UVq8WssQAn12+ntaBKKmsc4QqOuT8Smur/G72lzbmSEW
	BcMcYnMX6ZhXMZgHUNM8V7KaQY/ABVM2ulojF6kM6xv/O2CkweKYOFgyktE7sdh+rq4y+mO2pkrS/
	wvitKsKFTCwrzQFKXr7i6XMqAOcl0eLb64Zm6CqHwGkIxGz8S0mQprlYTwyu+mep5VgJLh4T7DNNF
	DavlINTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfvG-00000004Qr4-29RP;
	Sun, 13 Dec 2026 09:31:14 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfvD-00000004Qqd-3Uu2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:31:13 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f02f04a426so19943625ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 01:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154271; x=1797759071; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=kWebONS2upb9Qi2Kz187QgTt9r2xjHx7hu1VHHAZ2c2085rhshI4aNkF5MvclPXgHR
         48ajeZg8J5q/Vny9LJwciAihe3yHs7u6GadDP7K13B6LVqVAiQdkVhCRMh6BCYEn+eIM
         THfWN9Wui3Cgy5gs6j+4Z8GXVb8T3PeSqWZGf/r0qU20LZ25E0WDWBEJ9AvfsVrFW5aV
         3q0qHyNgBnpCPXKBVjpPJL+CcKd8bNGiiDu9C9VxLEusvR86x3V41tHW8mgI6G2OFh5I
         MQMwk1puOXxtRPfITGAfhbPZLg3g2RV0c7db4DDAbxuouR+fLclqtuih3n8A+8op2ptX
         mAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154271; x=1797759071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=EO78WvRznOKkaKU2PQL/sa4v11pvdtq6hltx5bOqCc5EL665fPs9jk0ferWOAfSBoC
         D1PS4bGYyfTsVf4VoUCJ1D+bsESnMQeIUlXeNrtvKymkJV/kGbGIk9RcJDl8ftjwslyL
         +Ju5a/aR6tAU339wE/5gFOguwcbW62+OhiKupCYn5Oaf53zM8aS2k6bv24cKKYxcAg70
         6vz0XoVq4HR3uErQqUB5Mjg3bB5CUVFh8Auh08GMh7Qf49p+HkEV86sE75lHxh6tqech
         zTcQCYFPrZiwC+yYD9FC2OU444c0dNHaceKgKB3LMWYQDZMGHteyZGdjWHX/SVyr0dAz
         qcvw==
X-Forwarded-Encrypted: i=1; AL+hErGkc8tC7qSBG/4TFbfgylhxLM4T0x0h6La5yPzzMqwGmQ1PmSHLKHiJg2Otd/qVCEIQMKuiCnZxZ5tTPK0jvgAc@lists.infradead.org
X-Gm-Message-State: AB4q+uHirrLviK0Fyq0S8Asb3/+vbNY71BaVtv/4s9HfmjhPs6JVt+SS
	nprRZDJ0OyT5t90zF6T02k3VXG0R8Wl0rDXccZuKPHC9kpVemO+YjuoG
X-Gm-Gg: AZFdTZe27j7TDZDc/bHZitQBE7QgVKZnjroCYC8nADk3Tq9Kj5j7zdlGCcHWmdZLVVD
	5Hn6rCIcnb6nzJlR0uCMtFTLUYFZH7GmIzA9IKTTbyxn4fEtKh3Ne0uYUEJOYv339R8tRDmjvOD
	thNnEhW82gGtpUqZYodwDNwsbPeR5jgU+SkfQ69EuqESbI4VZrtd24AySG3K+wmzG8KRVCDEitf
	6DUqgCPTQPh6wbho65LebvheY8BL9MzJFt/9ucFkH2yryFBpGH/Mzcox9t4bP5r0xn6fZBOL1/n
	nwcMcSHJjnO2+woeWe1zETL6KN/XzaQb753k/VDHZuEsduJ+zw59BETq1ZB8TivKQH7lfI7/tWt
	rsp9YViafmVpGtNLGD4xR9dckWMpZlMvVt+i5ZmKcyaYmtH11fA+FKnxZi63GAIoxgZUuUdF5Yw
	h/vsJsaOeFxuakAz2ZSGKxdSOMhlXFHiBnruZNK2hId935WJavTJUxdbnrmt/9pbCml7RnTux3f
	mGUFw8DyDJK9nqzll25pPJzMA24+vhd3aFpRLXtDq13KTN/nGuemgUX2ob1slf2ECse1iveExP2
	4ogzW94KCc9eop4xE7MhekQkeFd1KtQYU4dY2i9cxfzYpXW8zeTheKmXXJXCBMAGoEHV04IWVIa
	6txMgzZYTxFUgguj6B3c=
X-Received: by 2002:a17:903:3888:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f49f388df0mr28249505ad.1.1797154270949;
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm15794825ad.64.2026.12.13.01.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org,
	brgl@kernel.org
Cc: hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	yamada.masahiro@socionext.com,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com
Subject: [PATCH] gpio: uniphier: Use raw spinlock for register updates
Date: Sun, 13 Dec 2026 17:31:03 +0800
Message-ID: <20261213093103.176418-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_013111_877653_A1310C0B 
X-CRM114-Status: GOOD (  11.74  )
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
context.

Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")

Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpio/gpio-uniphier.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index cafbd5f957d6..7a55b7acfe7f 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -29,7 +29,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -62,12 +62,12 @@ static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	raw_spin_lock_irqsave(&priv->lock, flags);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
+	raw_spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -374,7 +374,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
-- 
2.43.0


