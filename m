Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F06606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ukjY2LXs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3FChAMP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hRNI5TY4rLFTSlTGKv6WdII9IBkcEEq8v7PoGRZ2sWU=; b=ukjY2LXsYbIcEoePgitbvE/+9z
	SKuR8zE2t7ui6HIQsupuBGScQaci7liIuB5nocQDvk2fXCdBlIWImB3LudN52Tkaiz6h1PoFTnkG7
	24w+nMqs/YuW98epgIln17U6+Gwbr/9FBePapWt7EvbkM6bcK6ftGv/dLcCZU7uSas9E9IkF0Gl0h
	0xZVrEJIkzX6plcCI6Y5FPSrzLSj5xY6nanV6g6RMi0vXk2CAWLjsQTys2k73+NiIU4syQLvSgk5o
	3Nj+qisvFbPkXC8PuTZ5rDvcZR+KI8XvU7nCtg9do8htjWa0OmTiSbdQt/nK/JE9URKHrYd5yyPcO
	z3HhWJ0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZREA-000000006kv-1qj8;
	Fri, 04 Dec 2026 11:13:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRE7-000000006iv-44Gs
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:13:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18CC862F05;
	Fri,  4 Dec 2026 11:13:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C071F0092C;
	Fri,  4 Dec 2026 11:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382798;
	bh=hRNI5TY4rLFTSlTGKv6WdII9IBkcEEq8v7PoGRZ2sWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T3FChAMPk4npbVSWmg8sro/UsUgCuvgy8ddI/HdEEvKhXFC4aL2xa9VW2U64K/alW
	 QclPrjRPITX2zhLprKQbpYqUzmpjIOSHm38pzSSJtfL07mheUwb3krgZ7tOZDH95Nb
	 2KgoYhoVNE90ztftF4eDC/QEM/Xe0TekIUOOxrLR7V/chCX5g3TDIE6/BAdoPAg76l
	 o+qzrELorV/3uxVXFzmESWLET+e6Dnu6zira1fgtMkgJ8XoFyCa4s5AfNBDBiJmOO3
	 Nnde33rt5DgWRfeHPO3/xRp4lvfqBA7ILe1AB3XtMxDvaJHK3R+Hhq3KdtwrUXk7pJ
	 2sZZ3acOxjwBQ==
Date: Fri, 4 Dec 2026 12:13:14 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	radu@rendec.net, tglx@kernel.org, maz@kernel.org
Subject: Re: [PATCH v2] irqchip/gic-v5: Rename gicv5_hwirq_init() to
 gicv5_hwirq_set_priority()
Message-ID: <axKgSgoXJzUYvn7_@red-moon>
References: <20261203134319.126071-1-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203134319.126071-1-vladimir.murzin@arm.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:43:19PM +0000, Vladimir Murzin wrote:
> Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
> IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
> priority. Rename it to reflect its actual functionality.
> 
> Once here add compile time check to prevent accidental misuse.
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> Acked-by: Marc Zyngier <maz@kernel.org>

Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

> ---
> 
> Changelog:
> 
>  v1 -> v2
>     - Turned runtime check into compile time check (Lorenzo)
>     - Added tags, yet please shout if I should have not done that (Marc)
>     - Updated commit message about added check.
> 
>  drivers/irqchip/irq-gic-v5.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
> index 8c0303af71e7..f51e94f041ae 100644
> --- a/drivers/irqchip/irq-gic-v5.c
> +++ b/drivers/irqchip/irq-gic-v5.c
> @@ -85,16 +85,17 @@ static void gicv5_ppi_priority_init(void)
>  	isb();
>  }
>  
> -static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
> +static __always_inline void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
>  {
>  	u64 cdpri;
>  
> -	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
> -		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
> -			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
> -			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
> -		gic_insn(cdpri, CDPRI);
> -	}
> +	BUILD_BUG_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI);
> +
> +	cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
> +		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
> +		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
> +
> +	gic_insn(cdpri, CDPRI);
>  }
>  
>  static void gicv5_ppi_irq_mask(struct irq_data *d)
> @@ -733,7 +734,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
>  	irq_set_probe(virq);
>  	irqd_set_single_target(irqd);
>  
> -	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
> +	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
>  
>  	return 0;
>  }
> @@ -824,7 +825,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *domain, unsigned int vi
>  				    NULL, handle_fasteoi_irq, NULL, NULL);
>  		irqd_set_single_target(irqd);
>  
> -		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
> +		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
>  		gicv5_lpi_config_reset(irqd);
>  	}
>  
> -- 
> 2.34.1
> 

