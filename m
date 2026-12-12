Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B979C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 05:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h3pbIJrk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRcJ/5Pc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=; b=h3pbIJrkqNmnO29lC4Qwy27bPb
	/dfMSjisahPEIsQsW+0PNJupgqRrEQFcp+d/M9v1N3F1oAPzgEG+aCEpsfN6GhyVusjg3eC2Pn1VB
	8DjGxOGU4/plOhq5BFzdE6/z95qgfTpO94nMFV4fIBgIzzdc2IWRjAclnQO7fV/x/UGtMp5X8mKrV
	cLn6Xfu4qVT77qZMR+JEB3FV72OA5c4eBXd7c5KXtZr4TuxfQSrFdWE8w87g2qVKnRoE9NyZTBZ2A
	sUO5Iq0fbJ2nf9J6LeCOfxh2ejtVdtmvH8Y2mOzZDdM4GgPsCMwt/bFDVeqA/VuvxYQelxKCmyah3
	G0Z4avsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcFwJ-00000002Z3m-27Hs;
	Sat, 12 Dec 2026 05:46:35 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcFwG-00000002Z3P-214i
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 05:46:33 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1206253a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 21:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797054391; x=1797659191; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
        b=oRcJ/5Pc8mP3VlDX3l2G81OLsiqq4pYEKIef0+vBZvrCEmtNgGx0KHWYMTrSaVlkZr
         YzgA0yXSQyqM3GSleyMgGJqh21xKYt9065ToT5ONlEBt0Q6pgDI0NASvfTK/b8wVxy0z
         EqFEMACJIT4YPX0QAFn6NPcM7cvvlcGk4J2hRGHX0izfBXp/vYU42iqLdwKDT7kJ71hI
         iwTLhCNv+//d0ZBOic+/qpyhstliPKepHNW3/W9JjKAEDUEtrpSrOr5+FX59QeWpnmPX
         4A3qQZUFtR05LTMPlw5yxMRF0+0d9LaJQ1ElSw37HiOSr+xuyJR6ZxX/ZHI3CRfmQNg+
         SOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797054391; x=1797659191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
        b=A/y2gYfvtKWPP+ysyK8ivCGkzLjjTrJ0RXyI9kaVRcZyZa7gVhKOGyLxR8xfpR8jl9
         a8mhhV6Hrq2zzxvnKm+Gw9mfJnaEWkRzwgYR1Jov1uLMsyRLTaQLCLdWMc0gWLjKu8Rg
         TVJJ10kRMclilAvaGUTHFu+WkpALGDW77OmKyKFuxIabFqeIsCBCb1GcZbt5TQEwGVpH
         ttrdq/aHAVJVz71hGI3H2YKJB0F9fhZAwHSZl7ybSZhAh6cbe+L9NWklgiU0iLILmn60
         Ts2lj5OBeYeUjCuJnAVtII2w7FtDuFYBclI/b4BENzP5M8S6QUU2LfXSm2KkHpKnBGP2
         2JaQ==
X-Forwarded-Encrypted: i=1; AL+hErFZQNcATDLKurYodCdbRsMDnIpzJpYLuH4e5RcsWdosZGbJLQHMYFuR+VSGeC054nLp4SqeWw3WNI8TB2wUFwOb@lists.infradead.org
X-Gm-Message-State: AB4q+uHXBIqicSxf/3CQwC84Whbelfg6kXYDCsBc4+bXeioxPEznymDF
	ZpRNl73dOBvOXROFvJMB6BghVOAXIAPr6emuELhDju1IcRQDOWfxYZ3E
X-Gm-Gg: AZFdTZft1HiWhl81V+DPBMxdP5dgbTozBrffAWjjEJ52r31R2ezQ/wzPx4tqSpIk3mx
	ZUF3cf2f1dg8nsuvEKLoxxziHHCDJWAhpz+Q93CNFRzY58xELIs3HqGtdjBxzfdqbp8lWKybm7b
	3IVOlbyjGEE2tvrKFMk5HKDzy2reitbKI8szwg9LqC/ehAygRd1r4gFrF62mOygcq/NZAIgVibO
	1RrZkPkSSJdFldS5e5zAM0n4zFWhBg8tkzff/hKZ2ZxB7ST27jU/ALA2PAijzzICGkgNTN3NyKI
	ijHOd2tzULpqR42qmVDA1qlz3RVwge7AJ/v2TJe/wsY3tQOe1QMxRSoLzM2m+fU+1otRLnBjmMR
	/LVo8e3DDNWVMnzAe85bdMkhannYh6SNVji/gUQc70k5yjTtsg/tfRCJ0irOc4S078hCPNnCgEJ
	prpUelvQGN+NWJ1rputi3UjInVVTd5qHv/6sqDuVBzSrpP4vOaFlVVB+KVnUwCBMMnci4EU3IV1
	0QJTxLOxk57iMX9Z62d0kbINzjO6FFNNMQucHkxI2hyX4yUj3xSbfmqdX3DR4xXUhF0PQ4g4heE
	A9frUHL0gAca7ouiUULGeTrwN2to/9L/k7v5h0aYgsQ9Wxel8YYFNwZJUNonHJCvtVtWk/AezRW
	ZD01l5NF7Bnay4/fQ6kCBeg==
X-Received: by 2002:a17:90b:4a06:b0:3b8:bab0:86da with SMTP id 98e67ed59e1d1-3b8e03ed7bdmr705055a91.8.1797054391125;
        Fri, 11 Dec 2026 21:46:31 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm4488843a91.1.2026.12.11.21.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:46:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Colin Foster <colin.foster@in-advantage.com>,
	Michael Walle <michael@walle.cc>,
	baijiaju1990@gmail.com
Subject: [PATCH] pinctrl: microchip-sgpio: Use raw locking for IRQ context
Date: Sat, 12 Dec 2026 13:46:21 +0800
Message-ID: <20261212054622.22107-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_214632_555077_B36A022F 
X-CRM114-Status: GOOD (  12.38  )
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

The SGPIO IRQ chip callbacks run in genirq atomic context, and the
chained parent handler runs in hardirq context.  sgpio_readl(),
sgpio_writel() and sgpio_clrsetbits() access the MMIO regmap from those
paths.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so set
.use_raw_spinlock to use a raw spinlock instead.  The MMIO bus uses
fast I/O and the protected sections only perform short register
accesses.

Also convert priv->lock to a raw spinlock; microchip_sgpio_irq_settype()
holds it across the IRQ register updates in atomic context.

Fixes: 2afbbab45c26 ("pinctrl: microchip-sgpio: update to support regmap")
Fixes: 7996c5f5ec7a ("pinctrl: microchip-sgpio: lock RMW access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/pinctrl/pinctrl-microchip-sgpio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-microchip-sgpio.c b/drivers/pinctrl/pinctrl-microchip-sgpio.c
index 7ffc34240dc5..9ef409ecb3a1 100644
--- a/drivers/pinctrl/pinctrl-microchip-sgpio.c
+++ b/drivers/pinctrl/pinctrl-microchip-sgpio.c
@@ -121,7 +121,7 @@ struct sgpio_priv {
 	u32 clock;
 	struct regmap *regs;
 	const struct sgpio_properties *properties;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	/* protects the config register and single shot mode */
 	struct mutex poll_lock;
 };
@@ -647,7 +647,7 @@ static void microchip_sgpio_irq_settype(struct irq_data *data,
 
 	sgpio_pin_to_addr(bank->priv, gpio, &addr);
 
-	spin_lock_irqsave(&bank->priv->lock, flags);
+	raw_spin_lock_irqsave(&bank->priv->lock, flags);
 
 	/* Disable interrupt while changing type */
 	ena = sgpio_readl(bank->priv, REG_INT_ENABLE, addr.bit);
@@ -666,7 +666,7 @@ static void microchip_sgpio_irq_settype(struct irq_data *data,
 	/* Possibly re-enable interrupts */
 	sgpio_writel(bank->priv, ena, REG_INT_ENABLE, addr.bit);
 
-	spin_unlock_irqrestore(&bank->priv->lock, flags);
+	raw_spin_unlock_irqrestore(&bank->priv->lock, flags);
 }
 
 static void microchip_sgpio_irq_setreg(struct irq_data *data,
@@ -910,6 +910,7 @@ static int microchip_sgpio_probe(struct platform_device *pdev)
 		.reg_bits = 32,
 		.val_bits = 32,
 		.reg_stride = 4,
+		.use_raw_spinlock = true,
 	};
 
 	priv = devm_kzalloc_obj(dev, *priv);
@@ -917,7 +918,7 @@ static int microchip_sgpio_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv->dev = dev;
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 	mutex_init(&priv->poll_lock);
 
 	reset = devm_reset_control_get_optional_shared(&pdev->dev, "switch");
-- 
2.43.0


