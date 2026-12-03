Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6EF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1NKgK11p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwQfBccA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=; b=1NKgK11pmYRUxxNqTtsO47VNeq
	6DAV5E0/ZqrJDw3FAjy0P4BO8Go9yp2TGZoggJBHREIimJTCSLQid9e3O3Ku6Frb063ZoLo9XJx4j
	Z2FAxuByKCQiQZvrGNPMda2xBsIYR6PdPlFynQM47M27FYfOyrzSgjZzcaxc3n301krwxa+ApoFZR
	Q8Snq5ARGQavKvIaneftpUoMT7blpLzZEFMGk8rfhAqMERS9s9X3gewAqKMkKPyF3ktEEpr0ILLuT
	NRqcPgNET0LBpZ+GM116Cxc6QyxSM/ZlKBRPQqATRZ2znBxvVzoRqzsLZ62gTK5rIk+QQldfHKUvk
	gJxY87RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBNM-0000000FYu8-3ZMt;
	Thu, 03 Dec 2026 18:17:50 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBNJ-0000000FYtZ-09Uc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:17:47 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c511c0e2826so20762666b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:17:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321863; cv=none;
        d=google.com; s=arc-20260327;
        b=gJT9CKHTTCAZpLupjcSVR3800ojRpVa/+RzSeQbb0sr4zfW/wN/K8E0MnVFCckPia+
         DBXLUBIfZJ7sop8/RQSZAoFk5I7V4R4WULVbo+50IAv+nvgWzlIZrRyWsB8lxstq7Z23
         0jBcJClR5b3SQ2Tz4GQzw5jtotURJ6FJUybN/rp2a6ZE5JNkmsxGfYQRkzUKGQNgIce1
         I+9yxLd8btquCDAaZtaOtYqvl/QlnAAUFmU2l7EUYzwsBM79u0SXvDLwN5XXxTrXq92V
         ncC/VhUbXdwNBOHVcfAY00aNvG+ef6/oZLO9fZ0jWScW8XIHFI58IsVp2vXFAagN9zsG
         u4kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        fh=xY3gmfdXPoup0x6wCXgbVt/rC0S12jPV8lwG7kRV42o=;
        b=c3HUjHrxdTh4IgZcRX2FR8BjxWEASp0hHunOsnpBhz78PtWTXmwSSORN38H2ME2hb0
         Z5ABabfCdR+TiWYn4rXZ2beuKJO4pqIc0J2QC0xQTUTp0+DlosYy4A+zKgaaZd2Piwa/
         o/3imBkifEPWHbOxlFFiARQAbImgWqaY9gndwSStaLxMLkBVCGvVR1qEyzWQ8GbmpLNr
         CmOfcpitfDj/2nwwFpqRPabteqz4sJsOhggKEeILaRSp9dMRSCQq7t3AdmpXCdGouwhk
         BfKOoN/NlTyHEmnN40AxyqVyb3Y+NvRmofT835Q4wguSo+XrxD51jnwJZLlR6JS44vVG
         sM/g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321863; x=1796926663; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        b=VwQfBccA8eXEUheqDOJbLUyU6Gb/Jz8pHW9mmfGOPFaH/2zBZiz1FAZzS1V8nx6gK9
         7+3GfnEq6Fmv6UHdVjQL3ctUf6M060f/Ctd+nVcV0ImZHiPM6m86LeFU2GaiuP9R7gER
         A/SToi2cS0xHhZQt021GsThQWgWeEWwUhDAN4IphF7bE/SP0EvjHN9duBy8yrIifacXP
         rSZ+DWZschJbU79e07QSwy4rJlqgutt4GogooW6R7adGTlTKzqLre0vbpPjy9g4svtQc
         Em2i/qKvD7/4zRlJeicCAOt5YbhGAFCTboHnheem51Hp+0y3IOk7Q72MD9si+ojlyNYw
         3UZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321863; x=1796926663;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KD0bR8F05Sy5rUZpxe2eCR86JS1O0/STzVAiKDuJmJc=;
        b=qEzsqVTAl9wR2wpl3RdrI4FkkXhZVQIsl1S6ObnCwzf1nVMQiAzhFJux8u3p2PcsPB
         G62OHb/+25ZE/jmWnrc6xzo7Z5dH+d+TNXLCdR1e9WxK9MCbmw7kBFg6tiMFbD65HQAj
         TPRLGkkEcWZUuDums6LE5+IxifATmJ67/zm4swrvk+j2x6cNXC/dkE2NxXz9sI6jw4hS
         EPba2KY0C+PA+4+0clRklGsKBFM0+0T4eDsABnPcWBN4lIN1kN6mNDPh2YkXRh413dTG
         daLaihPW1+OZjwvWHCGd6q0Vl6nGL5fhoSjnmk4UAWKyk83tyWXhR71X3rpZ0sliehDU
         OEtw==
X-Forwarded-Encrypted: i=1; AL+hErFcSufQHFHD+Rl2X5CiijhjhRk4SmXSnpES/HmpMclgYm/92n/W/nElkii5SBGvRNL0e0xlZtRwg/IBH0LbfsgQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/Du6OptFRyHnRA30dWgUZUxppTPCsZxLlrnoeTZ/VpXp/0fFLH
	MfaaPXZh9muqmBIhrK4xazO6AGqYMD1cB76vOrlNp4xUptP5P4YOY/1l5TGdrWjEE8q6WS4yZ1K
	I2Vvk/GLLbEIgCB5feclvV12WRb1xqKA=
X-Gm-Gg: AZFdTZd+Nv8p8aJY1StCivwCSDtMVJO5MzRrOAsLBK2b7pF+c3O3t2RIP8DfTAbNhsH
	vvfpoHtOuhXZDhZZdp8OpMNKcb6Yr7HyvLlz47aGaw9jmTLw5chMF8AglqbAXX/KOI23EzZW2U8
	WtUlDPVbo7YXTWavJMVzsWM3+I7JzCYqIVoP3NzMT6RxCeunWJjeAKbUWPT/764YA+mKEpDiqn3
	UU2Y2489I5s4iqUfKnrAhwfNx0jlROaNWes2K6k6OwxuKASHEoI1LlVsIHtX8FeSUPvxtmGkhnc
	ZORc+5aAs3hVmCVxIriFXhegBZRFsLvrkSPXEX/OLqlqXuweazlWtxE9eA9FiD9xcK2yGgDmHiN
	IJXjrhDx2F4JkCwDYL+WfQ/XKIj0CqHqH/bSpSg==
X-Received: by 2002:a17:907:9348:b0:c52:5c23:4840 with SMTP id
 a640c23a62f3a-c525c23487bmr18475666b.49.1796321862483; Thu, 03 Dec 2026
 10:17:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128095254.358131-1-william@wkennington.com>
In-Reply-To: <20261128095254.358131-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Thu, 3 Dec 2026 20:17:31 +0200
X-Gm-Features: Aa3M54rLo2BUUgIUcJ9seSnotvrdG6rXyFTxxCyrBiKQGH5S_ctVLu8u3RNe8yQ
Message-ID: <CAP6Zq1hd+6c+Nvn6jO25G+oarp=b0PFApcJi+fT3iLzWUVTiUg@mail.gmail.com>
Subject: Re: [PATCH v3] ARM: npcm: Add CPU hotplug callbacks for kexec support
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_101745_131739_85CCBFE9 
X-CRM114-Status: GOOD (  41.29  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

Sorry for the late reply, and thanks for updating the patch.
What workflow are you looking to enable with kexec on NPCM7xx? It
would help to understand where a normal reboot isn't sufficient.
Have you tested repeated CPU1 offline/online cycles and a kexec into a
second kernel that successfully brings CPU1 online?

Thanks,

Tomer

On Sat, 28 Nov 2026 at 11:52, William A. Kennington III
<william@wkennington.com> wrote:
>
> kexec_load() fails with -EINVAL on NPCM7xx because the platform does not
> provide the CPU hotplug callbacks that machine_kexec_prepare() requires
> on SMP systems. Add them.
>
> The NPCM7xx cannot reset or power down a single core, so hand an offlined
> core back to the boot ROM instead of leaving it in a WFI loop in kernel
> text. The dying core switches to a static stack, takes the identity
> mapping, disables caches and branch prediction, flushes L1, leaves
> coherency, turns the MMU off and jumps to the reset vector in the ROM.
> The ROM then parks it as it does after a real reset, overwriting SCRPAD
> and waiting in WFE for npcm7xx_smp_boot_secondary(). The core can
> therefore be brought back online, and it no longer executes from RAM that
> a kexec'd kernel is free to overwrite.
>
> cpu_kill() waits for the ROM to overwrite the kernel entry point left in
> SCRPAD before reporting the core dead.
>
> Map the GCR once in smp_prepare_cpus() since it is now also needed after
> init.
>
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
> Changes in v3:
> - Park offlined secondary cores back in the boot ROM reset vector instead of a
>   WFI loop in kernel text so cores can be re-onlined and do not execute from
>   RAM across kexec.
> - Poll GCR SCRPAD in cpu_kill() until the ROM overwrites the kernel entry
>   point, and map GCR once in smp_prepare_cpus().
> - Drop Tomer's Reviewed-by due to the implementation rewrite.
> - Link to v2: https://lore.kernel.org/r/20231102101009.15104-1-william@wkennington.com
>
> Changes in v2:
> - Fix NPCM7xx/NPCN8xx typo in the commit message.
>
>  arch/arm/mach-npcm/headsmp.S |  38 ++++++++++++
>  arch/arm/mach-npcm/platsmp.c | 109 ++++++++++++++++++++++++++++-------
>  2 files changed, 127 insertions(+), 20 deletions(-)
>
> diff --git a/arch/arm/mach-npcm/headsmp.S b/arch/arm/mach-npcm/headsmp.S
> index 84d2b6daaf0b..1718b70b7e1d 100644
> --- a/arch/arm/mach-npcm/headsmp.S
> +++ b/arch/arm/mach-npcm/headsmp.S
> @@ -5,6 +5,7 @@
>  #include <linux/linkage.h>
>  #include <linux/init.h>
>  #include <asm/assembler.h>
> +#include <asm/cp15.h>
>
>  .arch armv7-a
>
> @@ -17,3 +18,40 @@ ENTRY(npcm7xx_secondary_startup)
>
>         b       secondary_startup
>  ENDPROC(npcm7xx_secondary_startup)
> +
> +#ifdef CONFIG_HOTPLUG_CPU
> +/*
> + * void npcm7xx_cpu_park(unsigned long phys_reset, unsigned long rom_addr)
> + *
> + * Exit cache coherency and jump back to the boot ROM reset vector via
> + * cpu_reset() in the identity mapping.  Must be called after
> + * setup_mm_for_reboot() with IRQs and FIQs disabled, and must not access
> + * memory or the stack once SCTLR.C is cleared.
> + */
> +ENTRY(npcm7xx_cpu_park)
> +       mov     r7, r0
> +       mov     r8, r1
> +
> +       mrc     p15, 0, r0, c1, c0, 0
> +       bic     r0, r0, #(CR_I | CR_Z)
> +       bic     r0, r0, #(CR_C | CR_A)
> +       mcr     p15, 0, r0, c1, c0, 0
> +       isb
> +
> +       bl      v7_flush_dcache_louis
> +
> +       mrc     p15, 0, r0, c1, c0, 1
> +       bic     r0, r0, #(1 << 6)               @ clear ACTLR.SMP
> +       mcr     p15, 0, r0, c1, c0, 1
> +
> +       mov     r0, #0
> +       mcr     p15, 0, r0, c7, c5, 0           @ ICIALLU
> +       mcr     p15, 0, r0, c7, c5, 6           @ BPIALL
> +       dsb
> +       isb
> +
> +       mov     r0, r8
> +       mov     r1, #0
> +       bx      r7
> +ENDPROC(npcm7xx_cpu_park)
> +#endif
> diff --git a/arch/arm/mach-npcm/platsmp.c b/arch/arm/mach-npcm/platsmp.c
> index 4c1fc9983746..6055d44075ac 100644
> --- a/arch/arm/mach-npcm/platsmp.c
> +++ b/arch/arm/mach-npcm/platsmp.c
> @@ -7,37 +7,35 @@
>  #include <linux/delay.h>
>  #include <linux/smp.h>
>  #include <linux/io.h>
> +#include <linux/iopoll.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <asm/cacheflush.h>
> +#include <asm/idmap.h>
> +#include <asm/irqflags.h>
> +#include <asm/proc-fns.h>
>  #include <asm/smp.h>
>  #include <asm/smp_plat.h>
>  #include <asm/smp_scu.h>
>
>  #define NPCM7XX_SCRPAD_REG 0x13c
>
> +/* The boot ROM is mapped at the high vectors and holds the reset vector. */
> +#define NPCM7XX_ROM_RESET_VECTOR 0xffff0000
> +
>  extern void npcm7xx_secondary_startup(void);
> +#ifdef CONFIG_HOTPLUG_CPU
> +extern void __noreturn npcm7xx_cpu_park(unsigned long phys_reset,
> +                                       unsigned long rom_addr);
> +#endif
> +
> +static void __iomem *gcr_base;
>
>  static int npcm7xx_smp_boot_secondary(unsigned int cpu,
>                                       struct task_struct *idle)
>  {
> -       struct device_node *gcr_np;
> -       void __iomem *gcr_base;
> -       int ret = 0;
> -
> -       gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
> -       if (!gcr_np) {
> -               pr_err("no gcr device node\n");
> -               ret = -ENODEV;
> -               goto out;
> -       }
> -       gcr_base = of_iomap(gcr_np, 0);
> -       of_node_put(gcr_np);
> -       if (!gcr_base) {
> -               pr_err("could not iomap gcr");
> -               ret = -ENOMEM;
> -               goto out;
> -       }
> +       if (!gcr_base)
> +               return -ENODEV;
>
>         /* give boot ROM kernel start address. */
>         iowrite32(__pa_symbol(npcm7xx_secondary_startup), gcr_base +
> @@ -45,13 +43,12 @@ static int npcm7xx_smp_boot_secondary(unsigned int cpu,
>         /* make sure the previous write is seen by all observers. */
>         dsb_sev();
>
> -       iounmap(gcr_base);
> -out:
> -       return ret;
> +       return 0;
>  }
>
>  static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
>  {
> +       struct device_node *gcr_np;
>         struct device_node *scu_np;
>         void __iomem *scu_base;
>
> @@ -70,11 +67,83 @@ static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
>         scu_enable(scu_base);
>
>         iounmap(scu_base);
> +
> +       gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
> +       if (!gcr_np) {
> +               pr_err("no gcr device node\n");
> +               return;
> +       }
> +       gcr_base = of_iomap(gcr_np, 0);
> +       of_node_put(gcr_np);
> +       if (!gcr_base)
> +               pr_err("could not iomap gcr\n");
> +}
> +
> +#ifdef CONFIG_HOTPLUG_CPU
> +/*
> + * The dying CPU moves to this stack before it takes the identity mapping,
> + * because its vmapped idle stack is not guaranteed to be mapped there. One
> + * stack is enough: CPU hotplug is serialised and npcm7xx_cpu_kill() waits
> + * for the CPU to leave the kernel.
> + */
> +static u64 npcm7xx_cpu_die_stack[64];
> +
> +/*
> + * The SoC cannot reset or power down a single core, so hand the core back
> + * to the boot ROM instead. Entered through the reset vector with the MMU
> + * and caches off, the ROM parks a secondary core the same way it does
> + * after a real reset: it overwrites SCRPAD and waits in WFE for
> + * npcm7xx_smp_boot_secondary(). The core no longer executes from RAM.
> + */
> +static void __noreturn npcm7xx_cpu_reset(void)
> +{
> +       unsigned long phys_reset = virt_to_idmap(cpu_reset);
> +
> +       setup_mm_for_reboot();
> +       npcm7xx_cpu_park(phys_reset, NPCM7XX_ROM_RESET_VECTOR);
> +}
> +
> +static void npcm7xx_cpu_die(unsigned int cpu)
> +{
> +       u64 *stack = npcm7xx_cpu_die_stack +
> +                    ARRAY_SIZE(npcm7xx_cpu_die_stack);
> +
> +       local_fiq_disable();
> +
> +       asm volatile("mov\tsp, %0\n\t"
> +                    "mov\tfp, #0\n\t"
> +                    "bx\t%1"
> +                    :
> +                    : "r" (stack), "r" (npcm7xx_cpu_reset)
> +                    : "memory");
> +
> +       unreachable();
> +}
> +
> +static int npcm7xx_cpu_kill(unsigned int cpu)
> +{
> +       u32 val;
> +
> +       if (!gcr_base)
> +               return 0;
> +
> +       /*
> +        * The boot ROM overwrites the kernel entry point left in SCRPAD once
> +        * the core is parked, so wait for that before declaring it dead.
> +        */
> +       return !readl_poll_timeout(gcr_base + NPCM7XX_SCRPAD_REG, val,
> +                                  val != __pa_symbol(npcm7xx_secondary_startup),
> +                                  100, 100 * USEC_PER_MSEC);
>  }
> +#endif
>
>  static struct smp_operations npcm7xx_smp_ops __initdata = {
>         .smp_prepare_cpus = npcm7xx_smp_prepare_cpus,
>         .smp_boot_secondary = npcm7xx_smp_boot_secondary,
> +#ifdef CONFIG_HOTPLUG_CPU
> +       .cpu_die = npcm7xx_cpu_die,
> +       .cpu_kill = npcm7xx_cpu_kill,
> +#endif
>  };
>
>  CPU_METHOD_OF_DECLARE(npcm7xx_smp, "nuvoton,npcm750-smp", &npcm7xx_smp_ops);

