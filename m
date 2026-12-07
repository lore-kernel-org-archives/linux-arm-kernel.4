Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D4F606A688
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UFiH6nx8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDt4wQk5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aMkI3ksdmstNRNxkVVdMZsOOasnHICYOrFoZ4i73syw=; b=UFiH6nx84gnH2xqGINPO+4FFps
	LZUFSKanO7B5FDS5NsPKS8rrEBNwpEBg+hYloytgTYHWr2YXHJOZqR/b3E9e8gC1ocogHb+fFzfb6
	HUZy8Fs9k2QAtOGrxRW6SNoL4Mzqcd2MHKL0mI6dr/5/pH+agvSXQba/RQefdBuOhnq3oDJAaUOix
	7UpH2FfQpJZK9nKWf5xQ03a85cYIxokLtXuGQwgcCLZRznutNcqRfjVxVYk5MWfK9R8XcOEBZa5/J
	EcsZJzE5btJFATMYOEikjNXVNxTdD4W7WlTBm68H0XJgoFCsES7XmW4Fj8quLvZvhDDQ/1pRinFGE
	+LpmfNKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagqB-00000007arr-0TzM;
	Mon, 07 Dec 2026 22:05:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagqA-00000007arR-1Cwk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:05:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC4994006C;
	Mon,  7 Dec 2026 22:05:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43101F00936;
	Mon,  7 Dec 2026 22:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681144;
	bh=aMkI3ksdmstNRNxkVVdMZsOOasnHICYOrFoZ4i73syw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PDt4wQk5kXgBPbYtmElvuhMxI3T2ZL5wktzs8M8GvfGLz7G1W7gTqugVuvDHXMgJm
	 WP5/zkK72KvXXYh7ecCsuRrLoaqK4/LLqdQ+8MJbYNZO1g61435oNVXcmhHWtMPBkX
	 LLdCa0uk0paQPmZvHx/obyoy6BDB0judvzZA48d5BkaawRPz1dg3xB0oSCnQkEJnj3
	 RjFgy6OUC0TVTT0YeI3xB/UcjCOlVuoqTmbuYvQypHRJ26blxtS2Ry7zkqMVNJyhRG
	 hl0am1NOA/vZUormaB84/ooN/2OqiNm6HK/5Yt0Q741gl3mJP6rfIlyGW01yWpxrac
	 t3v2FacrfBLbw==
From: Thomas Gleixner <tglx@kernel.org>
To: Ashok Raj <ashok.raj@oss.qualcomm.com>, Linux ARM Kernel
 <linux-arm-kernel@lists.infradead.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Vladimir
 Murzin <vladimir.murzin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Jinjie
 Ruan <ruanjinjie@huawei.com>, Liaochang <liaochang1@huawei.com>, Marc
 Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>, Jonathan Cameron
 <jonathan.cameron@oss.qualcomm.com>, Ashok Raj
 <ashok.raj@oss.qualcomm.com>, Sathvika Vasireddy
 <sathvika.vasireddy@oss.qualcomm.com>
Subject: Re: [RFC PATCH v1 1/2] genirq: Add migratable NMI registration mode
In-Reply-To: <20261114234946.818072-2-ashok.raj@oss.qualcomm.com>
References: <20261114234946.818072-1-ashok.raj@oss.qualcomm.com>
 <20261114234946.818072-2-ashok.raj@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:05:41 +0100
Message-ID: <87fqw8kaq2.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14 2026 at 15:49, Ashok Raj wrote:
> diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
> index ee2dd5349697..58c917ce7655 100644
> --- a/include/linux/interrupt.h
> +++ b/include/linux/interrupt.h
> @@ -46,6 +46,7 @@
>   * IRQF_TIMER - Flag to mark this interrupt as timer interrupt
>   * IRQF_PERCPU - Interrupt is per cpu
>   * IRQF_NOBALANCING - Flag to exclude this interrupt from irq balancing
> + * IRQF_NMI_MIGRATABLE - NMI source can be migrated during CPU hotplug

What has this to do with CPU hotplug. If affinity can be set for an NMI,
then obviously hotplug can migrate it. So restricting this to hotplug
migration makes no sense at all. All of this is a big misnomer.

>   * IRQF_IRQPOLL - Interrupt is used for polling (only the interrupt that is
>   *                registered first in a shared interrupt is considered for
>   *                performance reasons)
> @@ -86,6 +87,7 @@
>  #define IRQF_NO_AUTOEN		0x00080000
>  #define IRQF_NO_DEBUG		0x00100000
>  #define IRQF_COND_ONESHOT	0x00200000
> +#define IRQF_NMI_MIGRATABLE	0x00400000
>  
>  #define IRQF_TIMER		(__IRQF_TIMER | IRQF_NO_SUSPEND | IRQF_NO_THREAD)
>  
> diff --git a/kernel/irq/irq_test.c b/kernel/irq/irq_test.c

Please don't mix functional code changes and tests. They need to be seperate.

> +#ifdef CONFIG_SMP
> +static bool irq_is_migratable_nmi(struct irq_desc *desc)
> +{
> +	return irq_is_nmi(desc) && desc->action &&
> +	       (desc->action->flags & IRQF_NMI_MIGRATABLE) &&
> +	       desc->irq_data.chip->irq_set_affinity;
> +}
> +#endif

Just distinguishing this via the existance of the set_affinity() callback is
as wrong as it gets. The underlying chip has to indicate that it can
support affinity changes of NMIs. The chip can have the SUPPORTS_NMI
flag set and provide a set_affinity() callback but relies on the core code
to prevent invoking it. You cannot assume that this just works because
it did not explode in your face right away.

> @@ -2299,7 +2312,9 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
>  	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
>  		return -EINVAL;
>  
> -	if (!(irqflags & IRQF_PERCPU))
> +	/* Exactly one NMI topology must be specified. */
> +	if (!!(irqflags & IRQF_PERCPU) ==
> +	    !!(irqflags & IRQF_NMI_MIGRATABLE))
>  		return -EINVAL;
>  	if (!handler)
> @@ -2311,7 +2326,11 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
>  	    !(irqflags & IRQF_NO_AUTOEN)) ||
>  	    !irq_settings_can_request(desc) ||
>  	    WARN_ON(irq_settings_is_per_cpu_devid(desc)) ||
> -	    !irq_supports_nmi(desc))
> +	    !irq_supports_nmi(desc) ||
> +	    ((irqflags & IRQF_NMI_MIGRATABLE) &&
> +	     (irqd_is_per_cpu(&desc->irq_data) ||
> +	      irq_settings_is_per_cpu(desc) ||
> +	      !desc->irq_data.chip->irq_set_affinity)))
>  		return -EINVAL;

Bah. This really needs to be seperated so that it's entirely clear what
this is about.

request_nmi() want's to be renamed to request_percpu_nmi() and then
request_nmi() can be used for these magic mushroom NMIs.

That also requires to have a dedicated flow handler function. Just
because the GIC happens to work for you does not mean it's actually
bullet proof given the amount of broken GIC implementations out
there. Aside of that this just opens a door for other architectures to
provide "NMI" support that way.

The flow handler must provide some basic re-entrancy protection which
prevents that the thing is executed on two CPUs in parallel. If that's
detected it needs to warn and ignore the NMI. That might result in the
originating device becoming stale due to a non-handled NMI, but that's
better than dying from silent data corruption in a non-debuggable way.

Thanks,

        tglx

