Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0706C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lqfWxijt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaqT1RXj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NfZuQZiXXW99jV6z1DcCLn/Xa4ZgPKCAtnkzx3kv2Wk=; b=lqfWxijt+48CYzj/YPG15mNgLf
	N/xqnIM1H3vIyJYYIfBxIpykIfVXptTxmOMzJ/BrTefSyaZbh46rtS+ZASbGgQbEpfs4xIUiWU1gU
	H7MFvZTrD/4esgtLsLaePneRQtSJMczBiWz8mcOmP6aQ8tKtGeXEx3HCUfHMrXDC13/JkGF5zPnHZ
	tLQR9cOe/Qb0Q7MyX+XCSxIHIj+DM/1jWEw3bB+eHWL/5/XPepvHC4PopWSVjFiaDGKYVvkMbZ624
	s2VNLk3QF6XE47GCHKiFp/gvmM4FKlBJ8vG3YzWeqpo4jDyDXF8vOw8ktgu+ijUembxEkbsKtvGsI
	AU7mys7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnXB-0000000CHHc-2LV5;
	Wed, 02 Dec 2026 16:50:21 +0000
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnX7-0000000CHG5-2tef
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 16:50:19 +0000
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-48ed0b68895so7635228fac.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 08:50:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230216; cv=none;
        d=google.com; s=arc-20260327;
        b=Q1AVq3CHRnaL2P1pn03fNvwh+1g5McNWLKZeoYmWjXvg+iCyM+tZQCAJKqBXyHjjec
         lMWyRU7h9NiZUaPn6yfyfUkuGbD8cbqlmw7yMCjoCaf5jXG0JihR2yObQPNveSWODf0P
         IN3mez3WY8Mo0pYnbRGh6q4U84jtqnZjbpEOK61ixSnfG24NTFUs1WRlnqpvjvcfrnul
         SPq39h28jb+cz6EQ7mc77Bf/RfwUwkW1kolQqb173ZXpwt6fowWnvK7yrf+XD0iq2XvC
         7HweFbMGKeu0LgHNb+WMTFPt8GVWrJPMUNDpjd/1ZI0tw9kYp6wIWOU3m3TXHfen0PQI
         IpYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NfZuQZiXXW99jV6z1DcCLn/Xa4ZgPKCAtnkzx3kv2Wk=;
        fh=gbFksbR0/JpF2mr22WLbtCuya9uCgIe8d3CnAdqDIOk=;
        b=sOcUe4euIdSsrAdK810G8fufpkZydR0AL+d0yL908yj31IOExMgQWq9w5uI9XmTHbk
         bTF84wu8h/HwYJbzoIgHTmiw443T1sIQoxfPRgyPjiRRXkOSI76vkt7d3cLZI9WeW4RN
         M6aAE68m/wfd3zRYLJShUHQAZKBdgC+hE+KIGf1zaGbfaeU1GVNJCvyTQ22YwgjgM4/k
         llOxJ0ugzuQq/f9lMObnupepe2gDplprn25wPCkffP7LXgD54Q7cfo8dOD/K7mVpBxT/
         SeCAZxlN8MfAL9anO/mGt2+gMUsy0jxAoAkSanx4uJCllnuZ1iXXd4APh+yfsjEVc8Kn
         ntsw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230216; x=1796835016; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfZuQZiXXW99jV6z1DcCLn/Xa4ZgPKCAtnkzx3kv2Wk=;
        b=TaqT1RXj1Pvls+FTAP9SVAOd9fklPswHbNj06gBVf3el8/SEN2xcX3iKG5ORkeuE6n
         9tULNPehkaAW872tAQkXgzzicm2/98M9FQx+zr5vJaKAvl/CpAb8gmQBKB0jQ1uxuy/5
         S2wT1NcgxDF1W0yjyv5kbbswaOQ1BInBl0bPuZonKPtONJ/AdZ8b50tWIwdl5K9RkUpU
         wdmpSsvplTd0trEynQx9cpxzjxL6MD9uboWPU0lVI8WeZmTdgHjURp/yZSKebfhhg4+k
         cvftUGZfZKfKVoGK53Niv1G0CJf5x2OGP1jzuA3hpFLC5joIlY6BznXy7Owns0QdXbNC
         QuDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230216; x=1796835016;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NfZuQZiXXW99jV6z1DcCLn/Xa4ZgPKCAtnkzx3kv2Wk=;
        b=zSDpksBH+rm7w8iJr5ttACaubVJA/xf9lCF54HgUzv7a8kl5V6iu14hTHdz5wcxYno
         JYf+yRcJXN68Q1Y4auGr/4GecTKcGI42aaINMoBpo2SHtBwqoIoWD+2Sk+zaBivEhzf8
         Fkd4jLc7YciCtOqRt57rdSmmtyrN+1HE+WgwyLRW1JuxtNiY0T3TxTODusvpH8d0RuAg
         vY8KIa+RHSwcfz1YIflCGu7xOwBuBoby6624+B1ETDpgh2EPmfBnd8N9TGewYbSs0h+0
         YzpjNeGsTLe08Me02sDOb/x78JdWJxX9umVis34uSoqGGtEo4lsjVMI/v0YauCWhSBOK
         /K7g==
X-Forwarded-Encrypted: i=1; AL+hErEh/XezQ+PVjz2yP8gju/RVG2RSBS5oObVfheQw4ZRx8cMVyZJYO98rWroYw0WtkYHqEQ2EXHc4uxbpSmMqQC9o@lists.infradead.org
X-Gm-Message-State: APuU4Z9M+XfjoIdbrakLWwSQc8LG+lh5G1z2VeVTWidutybNXRmUqddZ
	mGTAD29ZB9xL0uWu6a7wE6TQhkW1EKOrTgYDe55AHliENSQcYJaGN5yLeUnToOn310ALDryASJs
	sl+7YgpUrtQi144Nk8kJxWg892EaI0Gk=
X-Gm-Gg: AZFdTZcycwbFDTkay7kJT5y7JkFJiCzz1GtDlLdEqy0uM4mAnDHil4jLNTksCtMJ4Zn
	nxd7iYMSr+XuMeyO4xOblu13PRDDzKu6S7fag1T+gz1LpD/Noi10qbCSw3Ft4h2ukjAdl7FCh4L
	WwNhoveQrDlW1ljn+LuVvZFx0uxdK+brfHoAiI3GuYwRu5hoKCGHl6SCEwGySG4YK/dkbvcTSa4
	Sy88zxfsvW9mvsjHf/fMY+xgNHYxZcisKPNi2cy7HbSmpxEwvQBH99gr8swRyrPVySyDR0Gf7P1
	lGBRhlz77qGqbYao8rsn4T8xB5ELKhgU25n9JXGV4Nfr4yhH9sDcXO+c6MskZ+7dTtIaYup+MJk
	DGbkjnnSyW6cPVJBXtZbG25BIZDvqBNYZ9TwymRJVwMWsUbPMZGDOsYDq9t9LjIHi9leAgg5upr
	h/+iV83O7kaxAZxOzYPjk/CWgLinBQTKQO
X-Received: by 2002:a05:6871:8781:b0:4ad:e546:4995 with SMTP id
 586e51a60fabf-4bc84d1b85emr33820945fac.48.1796230216427; Wed, 02 Dec 2026
 08:50:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-bcmbca-smp-gicv2-v1-1-782c02982a7c@kernel.org>
In-Reply-To: <20261202-bcmbca-smp-gicv2-v1-1-782c02982a7c@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 3 Dec 2026 00:49:39 +0800
X-Gm-Features: Aa3M54qo4i4fcMG2usASAaPLdyGfZSCCEcZcv-gJq3KCPUiAHjvJHmS2fvuRuN4
Message-ID: <CABOQOSW_HWxfOYxc+cY2kwZX7f+QHOtVLETXGype5-fUxfHpYQ@mail.gmail.com>
Subject: Re: [PATCH] ARM: bcm: Send the BCMBCA CFE wakeup SGI directly
To: Linus Walleij <linusw@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_085018_135596_C6778EA9 
X-CRM114-Status: GOOD (  33.11  )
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

On Wed, 2 Dec 2026 at 21:22, Linus Walleij <linusw@kernel.org> wrote:
>
> The GICv2 driver learns a CPU's target bit when that CPU starts.
> Before then, its provisional target mask can address multiple CPU
> interfaces. CFE wakes the secondary when an interrupt arrives, so
> use an explicit target for this first SGI.
>
> Map the Cortex-A7 GIC distributor using the CPU node's interrupt
> parent in DeviceTree. On BCM6846, CPU1's hardware ID selects target
> bit 1. Keep the barrier that completes the CFE mailbox write before
> sending SGI 0 directly to that target.
>
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Link: https://lore.kernel.org/linux-arm-kernel/20261123142203.3860616-3-hjf3108@gmail.com/
> Fixes: db4d1458f203 ("ARM: bcm: Add CFE SMP support for BCMBCA")
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> An LLM assisted in authoring the patch.
>
> Jie can you test this on your hardware?
> ---
>  arch/arm/mach-bcm/board_bcmbca.c | 43 ++++++++++++++++++++++++++++++++++------
>  1 file changed, 37 insertions(+), 6 deletions(-)
>
> diff --git a/arch/arm/mach-bcm/board_bcmbca.c b/arch/arm/mach-bcm/board_bcmbca.c
> index 248b8bd77645..5b21629446c6 100644
> --- a/arch/arm/mach-bcm/board_bcmbca.c
> +++ b/arch/arm/mach-bcm/board_bcmbca.c
> @@ -1,8 +1,12 @@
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
>  #include <asm/mach/arch.h>
> @@ -29,15 +33,19 @@ static void __init bcmbca_map_io(void)
>  }
>
>  #ifdef CONFIG_SMP
> +#define BCMBCA_SGIR_TARGET_SHIFT       16
> +#define BCMBCA_WAKEUP_SGI      0
> +
>  static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
>  {
> -       struct device_node *np;
> -       void __iomem *mailbox;
> +       unsigned int hwid = cpu_logical_map(cpu);
> +       struct device_node *np, *gic_node;
> +       void __iomem *mailbox, *gic_dist;
>         u32 release_addr;
>         int ret;
>
>         /* CFE has already powered up CPU1 and left it waiting in WFI. */
> -       if (cpu_logical_map(cpu) != 1)
> +       if (hwid != 1)
>                 return -EINVAL;
This still prevents CPU2 and CPU3 from booting up.
>         np = of_get_cpu_node(cpu, NULL);
> @@ -45,15 +53,30 @@ static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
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
> @@ -62,8 +85,16 @@ static int bcmbca_boot_secondary(unsigned int cpu, struct task_struct *idle)
>          */
>         writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
CFE parks the cores in WFI. Since WFI may return spuriously, there is
a small window between writing it and the IPI for the secondary core
being sent. Unlikely to happen in practice I think.
>         dsb(sy);
> -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> +
> +       /*
> +        * The integrated Cortex-A7 GIC uses CPU1's hardware ID as its
> +        * target bit. Linux has yet to discover that CPU's GIC target.
> +        * Use SGI 0, the same interrupt as the ARM GICv2 wakeup IPI.
> +        */
> +       writel_relaxed(BIT(BCMBCA_SGIR_TARGET_SHIFT + hwid) | BCMBCA_WAKEUP_SGI,
> +                      gic_dist + GIC_DIST_SOFTINT);
>         iounmap(mailbox);
> +       iounmap(gic_dist);
>
>         return 0;
>  }
>
Tested on BCM6755. All secondary cores are brought up without the hwid
!= 1 check.

You can put this after removing the if (hwid != 1) check:
Tested-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
> base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
> change-id: 20261202-bcmbca-smp-gicv2-535b6d4c72cf
>
> Best regards,
> --
> Linus Walleij <linusw@kernel.org>
>

Best regards,
Ho Jie Feng

