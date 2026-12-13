Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD24606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=molxtuho;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VM6k02U7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=; b=molxtuhoLFnFXkwkFBOeTQBTLD
	Fz2ix4n74J+GlMJwMUmfC4uVmF0aN/LS+iJUUobZLa5xPAZ8uCMgxVYa0S8zF02DdBlOHlfLUlZlI
	4WdrKBndII1ZcP8RRJIWaXr2tqnoMCrPxtMS9yIfsZ674qL6kyzjj4jfSkqfZvV/n2OR1dALRhjQm
	ni/V08dR/A2leLZU5sZEC3XzmERSmQy9zkMcuLTawdj4CPn7kLFMVJwnf5pyx2O9q9C6T9Ebdh3hH
	iKabUvzp1pnViMknB/Uc1wfxdzP04mo6h6X/Gz1tHFo6/c1bYqOg1q+S8ooFTo0slRIq4Z9LKC7vw
	KElMpzLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfWZ-00000004O68-3yfK;
	Sun, 13 Dec 2026 09:05:44 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfWX-00000004O5d-1ATb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:05:42 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f0464dd6b6so12029885ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 01:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797152740; x=1797757540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
        b=VM6k02U7VyxYyo1XPYiyc4Az7cVaA3q8RzZ/G06VAA/MbW0lesfCGFHAG7btUYEOyR
         FOf7TWoXt8+V8XFEaiwQtKeY5Xke43vJLsG2n0rnvVT70FdeUIpYfIqQ3UyoKLIc2x/n
         S+cpvU+IlgrlKMsCMR1+ZDl3RtzO2kg3l69hF313HFjh663yXwViisJ5D+vB/J46uN31
         tQ4nXwZHdbKPlJ9HBensWZyRg3j31Wtz7vmAJMLpIMgMjuC216HNX0r1jMtQQ9rHmMgN
         bBGxCQ9H52BKDc8+lnWsxsUl/6C9k6pY43Eyt3kHbZv4deQb9eZynOb/01Ayqn6D0jGj
         U3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152740; x=1797757540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
        b=PSsi3HPor6KnA/Btpr3GPe3auk/fq5zWMVTujikzE5ZQcevVIcPVK3GrjV/3snFrve
         6IiL3WqmNkzx7CuCcEj3Sve2sjjx1dJUsufH3cU9/QMjI+Ss/Jkc+e1hoOMr+Jvziq+v
         VAepzOaXdZPn15kbegzmL0mbEl351Ddws10IpawFnuSHOSSN/dBCuLwXBrRjkgY6lKNa
         5066jTfCATVNEtptBWtlB8cDGhobiLhO/0fSnrddw5g9DczAj+EMiFqUt4ZcxYuazDQC
         +z4VmE9K6LWnhf0g4D5y2d00/9StpyFXwbSMdIBOpNy8ca4qvjNA3eJ0r9TLoaTOQHJI
         vxsA==
X-Forwarded-Encrypted: i=1; AL+hErF4EyU7fIpz5rsA8IPTkvGEP7qpJWqIKOeEGa3gB7aRpbSnesib3LbIZZ13V1WL7rKdr8Q9pLmcc+HsMEhY38kS@lists.infradead.org
X-Gm-Message-State: AB4q+uFCcypEnqzg8o0DBs7vnHu+VdP6go48edSYPUzDNNtYbueL9vM4
	dKhKhh2+IymETXhURqvsrQFexONmCkyOx9x+Lbc8JisTt+ImDcmRycVA
X-Gm-Gg: AZFdTZcr2JLMFul3E7J3xOQ6Uoj8MeDg9/MswzA5/bkSd1Wk8zDUko9IYNH4osxIKxG
	F/NNKs6bx35QhSQCSndD4tXwbURtFz9LlKUS0tF6qAu8ciONV7D7JojfEpaEyN6yZ4rVja+qBiK
	eWfC9oRZvfV+5nLh5efPkMKNhVBvUXUfSJIn5zRK3HBtxB+FuNebcs1XuHUkWtCY+tsCs1SSjME
	Jw/P+iVkAvp+CWTgpolLeEvgNpAJFFhAzKCSzGXqIwDoLyBSWxu4IOBrEN91KT6P/27ZeVRkT+B
	e/eqrmSa0pYtgK3fEgD77pL0Qs7PlkqMB/9mzspPRp/4n0bYjfj2wiD30r4o8Gz+LwMZd1e1lPD
	DHbCjeOgxaggdJus7BFxxXJ7j+PSuPu9TyFTOw618NAQT82BQ0YDXPw12cTIMK9KzsojncWlOl7
	3/3DK1Nwaj04o0cSUe1M1qp7dUX4ddXjvwJoax3zd+37ah9SZ/fOETEoDR3JVI/YhDAGBfIm2FX
	30l1wMQ7l2IS6/svFd7W3Y3UM5DkHzEkW7klH+n+WGYKzuyWngZfITNJgfit5DTG7Yu0WCKBMrQ
	mgwLiYpqszJWx5FclY3RIaLAfDE++UBmiU+wQkpY
X-Received: by 2002:a17:903:196d:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f4a92d6975mr24798765ad.39.1797152739997;
        Sun, 13 Dec 2026 01:05:39 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm15604385ad.24.2026.12.13.01.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:05:39 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rob Herring <robh@kernel.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] irqchip/uniphier-aidet: Use raw spinlock for register update
Date: Sun, 13 Dec 2026 17:05:20 +0800
Message-ID: <20261213090520.163639-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_010541_319678_F7C9BF94 
X-CRM114-Status: GOOD (  12.47  )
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

The AIDET interrupt chip implements .irq_set_type(). The callback is
reached from irq_set_irq_type() via __irq_set_trigger(), or from
__setup_irq() while configuring IRQF_TRIGGER_* flags. In both cases the
IRQ core holds the raw desc->lock while calling the chip callback.

uniphier_aidet_irq_set_type() -> uniphier_aidet_detconf_update() ->
uniphier_aidet_reg_update() then acquires priv->lock with
spin_lock_irqsave(). On PREEMPT_RT, spinlock_t is a sleeping lock, so
this is an invalid wait context.

Protect the DETCONF register update with a raw spinlock. The critical
section only performs relaxed MMIO accesses, so it is safe to keep it
in atomic context.

Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")

Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/irqchip/irq-uniphier-aidet.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-uniphier-aidet.c b/drivers/irqchip/irq-uniphier-aidet.c
index dca3c6003539..a96221a0f23b 100644
--- a/drivers/irqchip/irq-uniphier-aidet.c
+++ b/drivers/irqchip/irq-uniphier-aidet.c
@@ -23,7 +23,7 @@
 struct uniphier_aidet_priv {
 	struct irq_domain *domain;
 	void __iomem *reg_base;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[UNIPHIER_AIDET_NR_IRQS / 32];
 };
 
@@ -33,12 +33,12 @@ static void uniphier_aidet_reg_update(struct uniphier_aidet_priv *priv,
 	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	raw_spin_lock_irqsave(&priv->lock, flags);
 	tmp = readl_relaxed(priv->reg_base + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel_relaxed(tmp, priv->reg_base + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
+	raw_spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_aidet_detconf_update(struct uniphier_aidet_priv *priv,
@@ -183,7 +183,7 @@ static int uniphier_aidet_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reg_base))
 		return PTR_ERR(priv->reg_base);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	priv->domain = irq_domain_create_hierarchy(
 					parent_domain, 0,
-- 
2.43.0


