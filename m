Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A223606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z8u5z0Zm;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z/jOFKgZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u01mad8d15sMJDvR2HNvAEdrExMxX1jqOOHlq/2N6UE=; b=z8u5z0ZmaUNkt3IDIr24kIw+l9
	HBNs2x81TCZLa1yfEra8v5FBkYMCQcATKDjYn53FGpkz5GdwlfOohXH6dnKyqxDcL11YLUMTQgoso
	/SObe4my/QGyxIGbokahwo0CDCklMb9n5bZlDvAbK8ouOt9yf5p2CbysiJJgkBBzwDHDVMIvI7BOu
	1pVrG5aY9I/8JIcRCUpmbPv836r00e8azezpqhgI0UmnQ/VW/PlTxQodEMX5sqrQZSXMxaePc9z64
	mK5LNTgnESD2CDAFVexzJQVMMVpaqo7NkUsBpISSF2h58GQSMp/x7XAAcGIvP1ZwffHDPs+aOYX6C
	h3mS9oVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZX7P-000000014FU-2ws3;
	Fri, 04 Dec 2026 17:30:47 +0000
Received: from mail-pf1-x462.google.com ([2607:f8b0:4864:20::462])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZX6j-0000000148S-3CxA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:30:22 +0000
Received: by mail-pf1-x462.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so585128b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:29:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405382; x=1797010182;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u01mad8d15sMJDvR2HNvAEdrExMxX1jqOOHlq/2N6UE=;
        b=ccL94dttI0HLdcTxq70YjtvjP1FSv9pIe3IVkZEdL/1GIHEzHrAXm0uemR5EqkU9QT
         fMJrGWjL/fAgnp0iXWBNpALAJ3YJZnho/+7To5/QYqpkI2jOnrHw9oNOJr0WzV94Cr2O
         WUL7LZ+mlujyI2xZrlxo0RtB0QWSjlXKmscsFryUrW6HFNA1vZ4AecqdVaGlf3kCQIDF
         VOzr3q4E8Eim+bNVb3BERWE++zR4Bt3WOEBmld+Atc4Jghub4dJ1qD5exhJheds5Nsll
         5qn3RMLXd4Fv17JIiTLY84et2EIam/KbcGzfbAvTFERKlwhtzsFb/ateQLkrRHhKhSH9
         uAVQ==
X-Gm-Message-State: AB4q+uFYlIfvHHzeDfoxYWc0g2/w0etMByAUW4hVOfuqJYtUBRepylSC
	qYnwZj4cK4v35Jqd4BSSuQKqVpO5GqFNqX2O16ZzN+Lyygz9pvUyXRWR5383SodzILDe98peg1P
	+AA3iZjJPQVXhiGcxx3CHhGAc4oweMGz25vY9U16p3UO3cPFroHi/zihQs8dmZYVIhX3sLuTOLE
	8w/MewUlp/UyBFcwYTiWy+gBBZekoRsitQ/PlRbWGLPK2uJwZLqJbAQ1vThJZ11PpnopU9ZmnTQ
	5cUIyB3IWM98K79I8sUG/dgPeqBcw0=
X-Gm-Gg: AZFdTZdn8YA78DFnJTKxW23Xx5PmV2imHWPY7gd6QByXBg5wPNcZErmbMRYl/Ad8iNV
	jIFHLRybUmjYlDMDA/2ikM047zflQNH3T6YigAA2DhSWTebEM39kw/fNrq1x2p3GhFEOwRemkDy
	s8TY7bQxhK7+Xonpu5LXcw8fYdRfxoy8ylicPPOjXH7W2eSu4jzu083YQtlJQAmflb4ju9jrqLF
	88fVSrpi79TS2Qnn4Qrkgo1UuhOOTRTZHkp6bcN0sUi6Odw3rqr6MpJE5iSoJpj5XTi7VF383JQ
	ryg2MthuFtUihltc8wksqankfkbjyzm8txTzUGyoftYsOi5E+VJ1W5YGedPBcWGBIvxZxY+I9Dr
	IlDSkt5/B+mKr3sHyND0X6ncWSjAPbE+R67DcMIGfjtSQjzTmBUzgSjLEGV+ZisnFsuldm82P/R
	kjj/Sm2IOp6BlqkucwJpuvL/yC2hm6a2SmEaI9uDk=
X-Received: by 2002:a17:90a:d607:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b5e0652b3emr1970926a91.31.1796405381818;
        Fri, 04 Dec 2026 09:29:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c72ff2b4sm4086758a91.0.2026.12.04.09.29.41
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:29:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836caf085e0so17727397b3.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796405380; x=1797010180; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u01mad8d15sMJDvR2HNvAEdrExMxX1jqOOHlq/2N6UE=;
        b=Z/jOFKgZWZ9G69r9cR2KCdZ4FFMNkezrWcUcafAXGhqECCIAAkiu+sMxCD+u9nfFSV
         qB6bcaN3R+jpw9nfePIqhYJbXzYJV9ThZiCUOfTdP0/uZ7Fik/KE0YUszJk8KTNfR1/z
         +6Uekayj6M6JxDHzBhyS98Ay7PBpNaLLzspwM=
X-Received: by 2002:a05:690c:58d:b0:8ac:46ff:d376 with SMTP id 00721157ae682-8b660d4a8edmr15161417b3.28.1796405380343;
        Fri, 04 Dec 2026 09:29:40 -0800 (PST)
X-Received: by 2002:a05:690c:58d:b0:8ac:46ff:d376 with SMTP id
 00721157ae682-8b660d4a8edmr15161227b3.28.1796405379953; Fri, 04 Dec 2026
 09:29:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com>
In-Reply-To: <20261204151052.393800-3-wafgo01@gmail.com>
From: William Zhang <william.zhang@broadcom.com>
Date: Fri, 4 Dec 2026 09:29:27 -0800
X-Gm-Features: Aa3M54rzjlDeRv1n0FLQSZEkQSUgxhlfIB0FTDqv_WTSsQhso7HANt7jjgGrJD4
Message-ID: <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Jie Feng Ho <hjf3108@gmail.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000099045e0661d238ee"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_093008_821629_BE285205 
X-CRM114-Status: GOOD (  28.07  )
X-Spam-Score: -2.2 (--)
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

--00000000000099045e0661d238ee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wadim,

This smp enable method was already added by Linus recently:
https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103d=
f2588d3@kernel.org/

Thanks,
William

On Fri, Dec 4, 2026 at 7:11=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> wr=
ote:
>
> CFE without secure firmware does not provide PSCI. It keeps the
> secondary cores in WFI and on wakeup they jump to the address in the
> GPIO GeneralPurpose register (0xff800568).
>
> All cores wake up together, so use a holding pen like mach-versatile.
>
> Tested on BCM6755 (ASUS RT-AX56U).
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  arch/arm/mach-bcm/Makefile         |  1 +
>  arch/arm/mach-bcm/headsmp-bcmbca.S | 36 ++++++++++++++
>  arch/arm/mach-bcm/platsmp-bcmbca.c | 79 ++++++++++++++++++++++++++++++
>  3 files changed, 116 insertions(+)
>  create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
>  create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c
>
> diff --git a/arch/arm/mach-bcm/Makefile b/arch/arm/mach-bcm/Makefile
> index 6baedf4c6..d13011a8d 100644
> --- a/arch/arm/mach-bcm/Makefile
> +++ b/arch/arm/mach-bcm/Makefile
> @@ -60,4 +60,5 @@ endif
>  ifeq ($(CONFIG_ARCH_BCMBCA),y)
>  obj-$(CONFIG_DEBUG_BCMBCA)     +=3D board_bcmbca.o
>  obj-$(CONFIG_SMP)              +=3D bcm63xx_smp.o bcm63xx_pmb.o
> +obj-$(CONFIG_ARCH_BCMBCA_CORTEXA7)     +=3D platsmp-bcmbca.o headsmp-bcm=
bca.o
>  endif
> diff --git a/arch/arm/mach-bcm/headsmp-bcmbca.S b/arch/arm/mach-bcm/heads=
mp-bcmbca.S
> new file mode 100644
> index 000000000..9e7d462e8
> --- /dev/null
> +++ b/arch/arm/mach-bcm/headsmp-bcmbca.S
> @@ -0,0 +1,36 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + *  Copyright (c) 2003 ARM Limited (holding pen from mach-versatile)
> + *  All Rights Reserved
> + */
> +#include <linux/linkage.h>
> +#include <linux/init.h>
> +#include <asm/assembler.h>
> +
> +/*
> + * Entry point for secondary CPUs on BCMBCA (CFE, no PSCI).
> + * This provides a "holding pen" into which all secondary cores are held
> + * until we're ready for them to initialise.
> + */
> +ENTRY(bca_secondary_startup)
> + ARM_BE8(setend        be)
> +       mrc     p15, 0, r0, c0, c0, 5
> +       bic     r0, #0xff000000
> +       adr     r4, 1f
> +       ldmia   r4, {r5, r6}
> +       sub     r4, r4, r5
> +       add     r6, r6, r4
> +pen:   ldr     r7, [r6]
> +       cmp     r7, r0
> +       bne     pen
> +
> +       /*
> +        * we've been released from the holding pen: secondary_stack
> +        * should now contain the SVC stack for this core
> +        */
> +       b       secondary_startup
> +
> +       .align
> +1:     .long   .
> +       .long   bca_cpu_release
> +ENDPROC(bca_secondary_startup)
> diff --git a/arch/arm/mach-bcm/platsmp-bcmbca.c b/arch/arm/mach-bcm/plats=
mp-bcmbca.c
> new file mode 100644
> index 000000000..e888a2a37
> --- /dev/null
> +++ b/arch/arm/mach-bcm/platsmp-bcmbca.c
> @@ -0,0 +1,79 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SMP for BCMBCA Cortex-A7 SoCs booted by CFE without PSCI.
> + *
> + * CFE keeps the secondary cores in WFI. On wakeup all of them jump to t=
he
> + * address in GPIO GeneralPurpose register, so we hold them in a pen.
> + */
> +
> +#include <linux/cacheflush.h>
> +#include <linux/delay.h>
> +#include <linux/init.h>
> +#include <linux/io.h>
> +#include <linux/jiffies.h>
> +#include <linux/smp.h>
> +
> +#include <asm/smp_plat.h>
> +
> +#define BCA_SMP_BOOT_ADDR      0xff800568      /* GPIO->GeneralPurpose *=
/
> +
> +asmlinkage void bca_secondary_startup(void);
> +int bca_cpu_release =3D -1;
> +static DEFINE_RAW_SPINLOCK(bca_lock);
> +
> +/* pen runs with caches off */
> +static void bca_write_cpu_release(int val)
> +{
> +       WRITE_ONCE(bca_cpu_release, val);
> +       smp_wmb();      /* before cache clean */
> +       sync_cache_w(&bca_cpu_release);
> +}
> +
> +static void bca_secondary_init(unsigned int cpu)
> +{
> +       bca_write_cpu_release(-1);
> +
> +       raw_spin_lock(&bca_lock);
> +       raw_spin_unlock(&bca_lock);
> +}
> +
> +static int bca_boot_secondary(unsigned int cpu, struct task_struct *idle=
)
> +{
> +       unsigned long timeout;
> +       int released;
> +
> +       raw_spin_lock(&bca_lock);
> +
> +       bca_write_cpu_release(cpu_logical_map(cpu));
> +       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> +
> +       timeout =3D jiffies + HZ;
> +       do {
> +               smp_rmb();      /* pairs with bca_write_cpu_release() */
> +               released =3D READ_ONCE(bca_cpu_release) =3D=3D -1;
> +               if (released)
> +                       break;
> +               udelay(10);
> +       } while (time_before(jiffies, timeout));
> +
> +       raw_spin_unlock(&bca_lock);
> +
> +       return released ? 0 : -ETIMEDOUT;
> +}
> +
> +static void __init bca_smp_prepare_cpus(unsigned int max_cpus)
> +{
> +       void __iomem *reg =3D ioremap(BCA_SMP_BOOT_ADDR, 4);
> +
> +       if (WARN_ON(!reg))
> +               return;
> +       writel(__pa_symbol(bca_secondary_startup), reg);
> +       iounmap(reg);
> +}
> +
> +static const struct smp_operations bca_smp_ops __initconst =3D {
> +       .smp_prepare_cpus       =3D bca_smp_prepare_cpus,
> +       .smp_secondary_init     =3D bca_secondary_init,
> +       .smp_boot_secondary     =3D bca_boot_secondary,
> +};
> +CPU_METHOD_OF_DECLARE(bca_smp, "brcm,bca-smp", &bca_smp_ops);
> --
> 2.56.1
>

--00000000000099045e0661d238ee
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
PRi27wH/XHTDMdyL0Org+kxniXue6MSNJvcQwaLO/UQrmgTygBlVGa+Qg9ZFfS00xvuqeYH7tImO
48WiXeu9rgn5KTH0IWP1+R74KIgxJQ+65la+caZvxwC9V3ik5p/LOGA2qS4GEjGuaYF8QKhRTR4h
/QBSktqZLbzVxpjJXrqFTA2BLlYRp9hPhqNxbn46WuLufpMWhFtjUoQi/8fRRWRsMAY0o1J0f+kB
6EI8FoxPTOpvuLRonqHIWMHk5YRnDdqJ3G5Oc8zmV+UCAwEAAaOCAd4wggHaMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJQYD
VR0RBB4wHIEad2lsbGlhbS56aGFuZ0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQw
HwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFHjI7pbQZurVKsSRE/a9
7gUEyVCkMA0GCSqGSIb3DQEBCwUAA4ICAQCFA4fU1GnG8sY7kyUXp5tle+VeWveoWb272jPauU5R
w+udkhVXmnR0Kg7RgkCD00PLTKHNRyegXXDMArs3N9NhO3s9eSp9KjDh+h3WuQWCJH3QBHLGW0qE
fyV87wUtBIy/QsHwO4S8OlOZiXECR7V1EGIF6t3s0W+3UzgYeHL+Ttuhda+2wIVY0EbS0eNH9Vob
4YG17VTBBe7hyobXFpd9d1JGENFzIWncPUshOE0Wv7KlkrRc6aBOpL4p5xO1pHi9h9w8utyHkMoV
nefXixkn5YVHnuV/jbSF/IM4Mlqt0E+n/TRp2c0eR+1AauZKENV2syNBo4aMa0BkmikBjLSnDjt/
TYQdwHNWdV495n71idvueWwTFUhUsnudYcnh42eZENopBOYjVu2WhsffyrNz0hsuR85LriqSuBbf
drd9DMo3DgtfJ7hh4sEAhSw/x/Br86rfLBftZMU02htlnkOI9Tp1QuDsr9+MsqY6AjKeXAy67m7H
TVAZ9uyO9N20yU0p7igESOWKR1ccL1TPA1jrSHK18Y75ot5199FNWeE/UKoDKSML39iPZho9XPh/
/RlsfRFiVOPrI5Gwi4YfIfi0jjEWf310/CYEmA5jrp5gUQSdo/+FgfXLKDFiEHCf5b3B1l70r6bR
WkDCNNacYJWZtSp87i6jmw+l5xx7OkEJ9DGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAX
BgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1F
IENBIDIwMjMCDD2ooFIye/WiO3KgZTANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg
CwUVGz5DhCdcE/e7wjwgThQ8nR+xMFJVRDVyqfKZ+T0wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEH
ATAcBgkqhkiG9w0BCQUxDxcNMjYxMjA0MTcyOTQwWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFl
AwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzAL
BglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAgJhjb0HI77LnG0mAdn1CvOhEkq2kJBK4c+d8
0iWnsMxhWu0GDddwX1QfCgsacLz6EYHswW7mFJjFobF3+v4V7U7q8ohnoHqy+qJd9FHQ122LHjkp
DA5dJ14VDMyvLscxteoTU/JZY7n7HTPX799vZ5hdTcSAB0qWZnkzh3z7Kf6pMJwqdRnFvqJGQHPT
Jz2USg+3uk5x70Xscvq5aNw1O+o+Y1V1+moFr5Oi2T520GR7Ski458v2e7sYKPAJoe1EBeq4JNHm
3XViu2sb/N5oXKa8vXGrpymNRpXsRiaL5h7fcLU3OCsxosoUbMgwOI+/jEqw73i9wgeVGXoZEIN1
/g==
--00000000000099045e0661d238ee--

