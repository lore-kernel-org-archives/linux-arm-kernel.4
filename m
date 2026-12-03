Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15160606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 04:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C46NWNZ8;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=We/9zlKD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wtGpkpQt1GvB7SAzc8QawyfruKY53w/tUzZutTbcJHQ=; b=C46NWNZ8wNiWp+HQMrOX+8KOm2
	MgzQNhUhjLz14EQR4y76A2bprk+uf2Ml8bi46TBst39tsmaoVU4j6Wi/DD7BVO0V+P4MZfcQQbg7i
	errEUM/ZO+gLuXHWnKK08BEnoCpztbbV55h6RntvisZa3FnJ3LIhtf9Rdfh6nbDDQJx8SMBqXchlO
	RcyjWc0hVH46PFH1vHnCn8WB1x68W9F37NziZ7rIts1aUr83skcFoQPRH/4u8J/bL2mkuBn0fnDXz
	1835jeqU1H9sDjL7Gup3N/6wjyuC+h0fBjKd4gzoUUot3dztrm8ld9jVzmP8QC+w1YMTBdmcqvZMX
	dn8YFnhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyCF-0000000DUQk-0Htg;
	Thu, 03 Dec 2026 04:13:27 +0000
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyCB-0000000DUQB-3lNc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 04:13:25 +0000
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-4932b13c4ccso7830954fac.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 20:13:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796271203; cv=none;
        d=google.com; s=arc-20260327;
        b=oU84VGVp9+2vq3wXQcQ6MlUARJMWeVOKns4yuXHxOthUue9KCN7IAicyHNgfzO7nyl
         iTt0G4pZi2aJTBwNuKWxHJallxXG/DzI2Rmuf4qFqywELp3tSJiWIYLJWEV8AUimLgXb
         dpnMsW4RyY4P/LmSXwW/uGyl9H6kC2UKsDVhTslTjC4YgGRaVbHFZIz0Q4tXgQYnCnvE
         saHnOtFV/nUvjY1XHjME0vv7EjPIz0vjAj3zio6JJxUpnVIlcsKK4rjSgJGHAVuR/OXq
         7tG9vzwi2o2Qn6OTM2MS2jgN00BjyhGWh6/zzdN+ghj2/+sczTLois3awTCyTth493vK
         U0TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wtGpkpQt1GvB7SAzc8QawyfruKY53w/tUzZutTbcJHQ=;
        fh=ruLimnDtAJvWboeo0LjkvqaAm5K0IZxQxyMZUg+Pekw=;
        b=fGjCqiD5HbeNGkqgmhbdUeO+dIoy0e1eHKlurRIQbjkInfPhRXRQ+aKt6eftgUdIV8
         yO7TXfB8HCX0ULa8I5LqDOWT9RLSpxiJE1gTNuOEAAIwE8ya9DQ+BD878ghVpiL0uoae
         bNRCiDPYHYu8is6KBheYM0Vyvhm7sATCpj7R9pHZ/bw+zHj2p5XzJpkKVNtuasG09I8r
         XWAz3IP4X+JzTW6YA4H7xb6cPBAI85fPQ5Y2MvcVZB7OlOCtx/BXWEMEFtDiDChG8k/1
         pl5AOXEY8NxV6xm/ZqL+iWzvaKVG4YE2WZv+loss0/sirLNtvuI9Wms1wyXczajLrBnP
         HIwA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796271203; x=1796876003; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wtGpkpQt1GvB7SAzc8QawyfruKY53w/tUzZutTbcJHQ=;
        b=We/9zlKDzYv0cU4jkG0jfLdUNAnD02uCdSEqoFHBPxPJXZwjBUScQqShtCkwB6WF5S
         DPHk8k15JKZO5k0qknKVPv12tyr71ODL5s4prOx/GIefbQq2/EbImzCscBK15V9Z13yb
         pfLb8J7OCR5w0jo+EJ8FfaGnJdjGDTqntRbFYbbxvLP7i4wCHXqI/Z2/lfatAqZkqFiX
         GKkii0xBAE7i13s8jwncdPkbieTfu6V+7sRaEyx9c6xGRCiMGW615KxYaoqluPcrTreP
         Qr2Octc229qppQ3El2yBKgCdkijJoPAda6CDaFK4GyBzK2lo1irVjBOZYToBGdV1GJp+
         6hAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271203; x=1796876003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wtGpkpQt1GvB7SAzc8QawyfruKY53w/tUzZutTbcJHQ=;
        b=CIIBWdWPwgUbvy5YAlPC2c5W+nCXaGh0b/EIBovxwub0du6EZ8wWnt77O9dHJ5GfpQ
         Jo4f9grkGB+BYcddU+pr263Wzpm0TltdlBewW4vtna5igPGhoe5CcOMImBpfBib+nlDr
         yMYARJ29rvTrcIxVVab/X2wr3PdGS7M9zdYVOrFR6QBE4V90h/+UgeM4rCMv0sS4LcxN
         Rq6G1y+u7ApOZwzHu2SZg9zA8em3a7IxoNv14eUXMUFTJjbFYqtgtAfuoHKWDqFKQQzJ
         WYbZzN5OJIgOvH1N5/lqrIm6MMYIpa3y3w7BXN74xJtu26YNECiv08GwXOwFQqMIs7yK
         /9zQ==
X-Forwarded-Encrypted: i=1; AL+hErHk9aGVttxwjYWolvD+zJ754Z+jcTFillzcOTUC5GtReGQlI5XCiHm/wzIo48m70sXys/354oP0mo+7VQ8BlUmB@lists.infradead.org
X-Gm-Message-State: APuU4Z9fZEiGoNhhbYSCknzbbLdUZzhQcNiAdBHD/De+mJrsZzpTiieV
	Em4pzMSPeTA55vTFm9cezyAcxR6XmxiUAhXkJ1hLJQvvUTfILooOF0OhvmBtwhDHJwMZh2EzP4q
	g/oEOXTkQamOEX1j1wWzVVv5Zr8YfPUU=
X-Gm-Gg: AZFdTZdxw8Uj1piQwVg7rvFVPxs5Ixt0qZV9Ne7eO0RbXWNf3C3WmFiUgNquy/O4e/Z
	jA+8jIce6DfCgys1aQmj3h2rTRNrmTrgyAeIwmJoWRJzxi4ekxkrcx1p2ByLzRVUOF4YmQgVBYq
	fe3K6yK8pJgEw7ugR5drbSOpfIFzJbJhPC5O8JKCsF2Z/62ZDyw2HdLISxfL7CB2J0IMY/0kk85
	HR92vKuLhvtfaa7Ac3bfIOc5NvemgdqMvvEH6QtMdpzZUToGZpgYKM15vNYhIggnrGvsP0uycYM
	v7t6JsTG8ByFvBTfqsEMZbMCHE7rGx1aDgJR2tyXBvutCJF7jh0qhizce2X6KSoCoudO5Pi+dRy
	9aP/GOGvJA+R05/QWcdCoNUPyvi9wr7gKHH93NyWCDK0CkB6LmlX8XmYfSoICGA3BDyLxCQgXla
	kep+INknQU5T/BTwuTfvKKwGK4rrpJCIo=
X-Received: by 2002:a05:6870:9f88:b0:475:e235:907 with SMTP id
 586e51a60fabf-4bc83f4cf0emr40858019fac.37.1796271202810; Wed, 02 Dec 2026
 20:13:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
In-Reply-To: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 3 Dec 2026 12:12:46 +0800
X-Gm-Features: Aa3M54pgeE4mCpmmtM_1gXYh2wJDMxa8rPSNAv3KGx50PIttYK2bTUcBiYOjBGY
Message-ID: <CABOQOSVU-aUcV-6VBi8Pq8QBiBbeK7MWLEc_NUjFACSax_oyQw@mail.gmail.com>
Subject: Re: [PATCH v2] ARM: bcm: Send the BCMBCA CFE wakeup SGI directly
To: Linus Walleij <linusw@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_201323_960059_E14815DD 
X-CRM114-Status: GOOD (  32.39  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 05:23, Linus Walleij <linusw@kernel.org> wrote:
>
> The GICv2 driver learns a CPU's target bit when that CPU starts.
> Before then, its provisional target mask can address multiple CPU
> interfaces. CFE wakes the secondary when an interrupt arrives, so
> use an explicit target for this first SGI.
>
> Map the Cortex-A7 GIC distributor using the CPU node's interrupt
> parent in DeviceTree. Use the core ID from MPIDR affinity level 0 as
> the target bit in the integrated Cortex-A7 GIC. Keep the barrier that
> completes the CFE mailbox write before sending SGI 0 to that target.
>
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Link: https://lore.kernel.org/linux-arm-kernel/20261123142203.3860616-3-hjf3108@gmail.com/
> Fixes: db4d1458f203 ("ARM: bcm: Add CFE SMP support for BCMBCA")
> Tested-by: Ho Jie Feng <hjf3108@gmail.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> An LLM assisted in authoring the patch.
> ---
> Changes in v2:
> - Remove the CPU1-only wakeup restriction.
> - Collect Jie's Tested-by.
"Jie Feng" :)
> - Derive the SGI target from MPIDR affinity level 0. Should mean not
>   difference since BCMBCA doesn't use the cluster bits, but better
>   safe than sorry.
> - Link to v1: https://patch.msgid.link/20261202-bcmbca-smp-gicv2-v1-1-782c02982a7c@kernel.org
> ---
>  arch/arm/mach-bcm/board_bcmbca.c | 46 ++++++++++++++++++++++++++++++++++------
>  1 file changed, 39 insertions(+), 7 deletions(-)
>
> diff --git a/arch/arm/mach-bcm/board_bcmbca.c b/arch/arm/mach-bcm/board_bcmbca.c
> index 248b8bd77645..e85dd48f3cca 100644
> --- a/arch/arm/mach-bcm/board_bcmbca.c
> +++ b/arch/arm/mach-bcm/board_bcmbca.c
> @@ -1,10 +1,15 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  // Copyright (C) 2024 Linus Walleij <linus.walleij@linaro.org>
>
> +#include <linux/bits.h>
>  #include <linux/io.h>
> +#include <linux/irqchip/arm-gic.h>
>  #include <linux/of.h>
> +#include <linux/of_address.h>
> +#include <linux/of_irq.h>
>  #include <linux/smp.h>
>
> +#include <asm/cputype.h>
>  #include <asm/mach/arch.h>
>  #include <asm/mach/map.h>
>  #include <asm/smp_plat.h>
> @@ -29,15 +34,19 @@ static void __init bcmbca_map_io(void)
>  }
>
>  #ifdef CONFIG_SMP
> +#define BCMBCA_GIC_CPU_IFS     8
> +#define BCMBCA_SGIR_TARGET_SHIFT       16
> +#define BCMBCA_WAKEUP_SGI      0
> +
>  static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
>  {
> -       struct device_node *np;
> -       void __iomem *mailbox;
> +       unsigned int gic_cpu = MPIDR_AFFINITY_LEVEL(cpu_logical_map(cpu), 0);
> +       struct device_node *np, *gic_node;
> +       void __iomem *mailbox, *gic_dist;
>         u32 release_addr;
>         int ret;
>
> -       /* CFE has already powered up CPU1 and left it waiting in WFI. */
> -       if (cpu_logical_map(cpu) != 1)
> +       if (gic_cpu >= BCMBCA_GIC_CPU_IFS)
>                 return -EINVAL;
>
>         np = of_get_cpu_node(cpu, NULL);
> @@ -45,15 +54,30 @@ static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
>                 return -ENODEV;
>
>         ret = of_property_read_u32(np, "cpu-release-addr", &release_addr);
> -       of_node_put(np);
>         if (ret) {
> +               of_node_put(np);
>                 pr_err("CPU%u: missing or invalid cpu-release-addr property\n", cpu);
>                 return ret;
>         }
>
> +       gic_node = of_irq_find_parent(np);
> +       of_node_put(np);
> +       if (!of_device_is_compatible(gic_node, "arm,cortex-a7-gic") ||
> +           !of_device_is_available(gic_node)) {
> +               of_node_put(gic_node);
> +               return -ENODEV;
> +       }
> +
> +       gic_dist = of_iomap(gic_node, 0);
> +       of_node_put(gic_node);
> +       if (!gic_dist)
> +               return -ENOMEM;
> +
>         mailbox = ioremap(release_addr, sizeof(u32));
> -       if (!mailbox)
> +       if (!mailbox) {
> +               iounmap(gic_dist);
>                 return -ENOMEM;
> +       }
>
>         /*
>          * The CFE stub reads GPIO GeneralPurpose after an interrupt and
> @@ -62,8 +86,16 @@ static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
>          */
>         writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
>         dsb(sy);
> -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> +
> +       /*
> +        * The integrated Cortex-A7 GIC uses the hardware core ID as its
> +        * target bit. Linux has yet to discover the secondary's GIC target.
> +        * Use SGI 0, the same interrupt as the ARM GICv2 wakeup IPI.
> +        */
> +       writel_relaxed(BIT(BCMBCA_SGIR_TARGET_SHIFT + gic_cpu) | BCMBCA_WAKEUP_SGI,
> +                      gic_dist + GIC_DIST_SOFTINT);
>         iounmap(mailbox);
> +       iounmap(gic_dist);
>
>         return 0;
>  }
>
> ---
> base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
> change-id: 20261202-bcmbca-smp-gicv2-535b6d4c72cf
>
> Best regards,
> --
> Linus Walleij <linusw@kernel.org>
>

Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>

