Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E493606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0GEb21qB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PfRADejE/L1mmzJa/QBar5Rh3f8+vwl9HyyLVPZWvTI=; b=0GEb21qBpW85XW
	3DYJl7M+GierDd+9Lldhft8Sb1JcYmaG/pIH9uBTlHKewDMTJ5u7+47WT8VSBWF5DOcvmah8Z86Xt
	5UwgCrVL6FNfXel8djpxVodnYg7at+0rk1F/WF4ub1U+j96n09+TUGYaEzhyi6ch41PhTnDdRePrO
	zE0LjA2xJmlJSHomJp//epObt0A2qO7Ep4V9FlXpR1CCqedFzqXkCAQunDt9sKJG0OIqDMJZRhbLZ
	0nn6SiUPu7E77s4fl/Rl5h2MAVWduB9vcEqFZguPDhbkwTNY86wVMNUpyz+0oGUMGrTKTGSJNNKlw
	8w2viWA6RfNFSsSi0SaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdISl-00000009SqI-17Jn;
	Tue, 15 Dec 2026 02:40:24 +0000
Received: from mx.socionext.com ([202.248.49.38])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdISR-00000009ShQ-23sr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 02:40:16 +0000
X-CSE-ConnectionGUID: Y3LzNG+VRlS28P7vUkfQog==
X-CSE-MsgGUID: 21nCrz+WRfygMBFBM8xYdg==
Received: from unknown (HELO kinkan3-ex.css.socionext.com) ([172.31.9.52])
  by mx.socionext.com with ESMTP; 15 Dec 2026 11:39:50 +0900
Received: from mail.mfilter.local (mail-arc02.css.socionext.com [10.213.46.40])
	by kinkan3-ex.css.socionext.com (Postfix) with ESMTP id 221E42069E4E;
	Tue, 15 Dec 2026 11:39:50 +0900 (JST)
Received: from iyokan3.css.socionext.com ([172.31.9.53]) by m-FILTER with ESMTP; Tue, 15 Dec 2026 11:39:50 +0900
Received: from [10.212.247.167] (unknown [10.212.247.167])
	by iyokan3.css.socionext.com (Postfix) with ESMTP id 575ED10A09A;
	Tue, 15 Dec 2026 11:39:49 +0900 (JST)
Message-ID: <a709d882-e6bf-4d05-be68-f9bef3f3365f@socionext.com>
Date: Tue, 15 Dec 2026 11:39:52 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/uniphier-aidet: Use raw spinlock for register
 update
To: ShanShanZhang <shanshanzhang711@gmail.com>,
 Thomas Gleixner <tglx@kernel.org>, Marc Zyngier <maz@kernel.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Cc: Radu Rendec <radu@rendec.net>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Rob Herring <robh@kernel.org>, linux-rt-devel@lists.linux.dev,
 baijiaju1990@gmail.com
References: <20261213090520.163639-1-shanshanzhang711@gmail.com>
Content-Language: en-US
From: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
In-Reply-To: <20261213090520.163639-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_184003_750128_C75AE856 
X-CRM114-Status: GOOD (  22.44  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the patch.

On 2026/12/13 18:05, ShanShanZhang wrote:
> The AIDET interrupt chip implements .irq_set_type(). The callback is
> reached from irq_set_irq_type() via __irq_set_trigger(), or from
> __setup_irq() while configuring IRQF_TRIGGER_* flags. In both cases the
> IRQ core holds the raw desc->lock while calling the chip callback.
> 
> uniphier_aidet_irq_set_type() -> uniphier_aidet_detconf_update() ->
> uniphier_aidet_reg_update() then acquires priv->lock with
> spin_lock_irqsave(). On PREEMPT_RT, spinlock_t is a sleeping lock, so
> this is an invalid wait context.
> 
> Protect the DETCONF register update with a raw spinlock. The critical
> section only performs relaxed MMIO accesses, so it is safe to keep it
> in atomic context.

The change looks reasonable to me.
The lock only protects MMIO register updates, so using a raw spinlock should be safe.

Acked-by: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>

> 
> Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")
> 
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Weird blank line will be fixed.

> ---
>   drivers/irqchip/irq-uniphier-aidet.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-uniphier-aidet.c
> b/drivers/irqchip/irq-uniphier-aidet.c
> index dca3c6003539..a96221a0f23b 100644
> --- a/drivers/irqchip/irq-uniphier-aidet.c
> +++ b/drivers/irqchip/irq-uniphier-aidet.c
> @@ -23,7 +23,7 @@
>   struct uniphier_aidet_priv {
>   	struct irq_domain *domain;
>   	void __iomem *reg_base;
> -	spinlock_t lock;
> +	raw_spinlock_t lock;
>   	u32 saved_vals[UNIPHIER_AIDET_NR_IRQS / 32];
>   };
>   
> @@ -33,12 +33,12 @@ static void uniphier_aidet_reg_update(struct
> uniphier_aidet_priv *priv,
>   	unsigned long flags;
>   	u32 tmp;
>   
> -	spin_lock_irqsave(&priv->lock, flags);
> +	raw_spin_lock_irqsave(&priv->lock, flags);
>   	tmp = readl_relaxed(priv->reg_base + reg);
>   	tmp &= ~mask;
>   	tmp |= mask & val;
>   	writel_relaxed(tmp, priv->reg_base + reg);
> -	spin_unlock_irqrestore(&priv->lock, flags);
> +	raw_spin_unlock_irqrestore(&priv->lock, flags);
>   }
>   
>   static void uniphier_aidet_detconf_update(struct uniphier_aidet_priv
> *priv,
> @@ -183,7 +183,7 @@ static int uniphier_aidet_probe(struct platform_device
> *pdev)
>   	if (IS_ERR(priv->reg_base))
>   		return PTR_ERR(priv->reg_base);
>   
> -	spin_lock_init(&priv->lock);
> +	raw_spin_lock_init(&priv->lock);
>   
>   	priv->domain = irq_domain_create_hierarchy(
>   					parent_domain, 0,

Thank you,

---
Best Regards
Kunihiko Hayashi

