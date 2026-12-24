Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDBF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 06:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2L67dZHD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtZ7tMU9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=; b=2L67dZHDDlnlIub0p9DD/x4GNq
	o+L+N2idO2m5887Mkj4jJREbUcXuHZpICZ+QEAJdUnoBKifi27eBJ/bIsBwuyryaeu1/PvIiba70L
	oP0+PjClP96V2RICKpkQ/eaKX/6fUI87zZxuLB2RJBI/bIeLs07+4lAXHW0NZx5NzV848rAWGDX99
	XGx7YrbkimFbvcbR43Zd4FnfKWh2tfUGKpdxBIy2WxWbDMDG88ygWRnLh9mUFCsT4qCPv4HNxyQ2V
	wdUKo2IaP/cJ+qLk+YRpGMyEErw2z2eGbkUaSP4FlSKZNRAIGT6eXHv8YfYwmqGE5K2t3M2YLOQcg
	NlYWnTPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgc0F-0000000EYeC-1OJj;
	Thu, 24 Dec 2026 06:08:39 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgc0C-0000000EYdm-0eVd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 06:08:37 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-7321702c4f9so1456851eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 22:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092514; cv=none;
        d=google.com; s=arc-20260327;
        b=Vv0m12mBZDTfXtJmKs4N+KKzt6HE9Fx0JiMH/zx6faPcksLWzFZTWwZt5JIWVyap/N
         8OkIGkDVCYB8TEJm/CvuTSWmLNS9QqKT+MBGcXh3rCyrxUYykYvz+jsFB9RWMHlSd9es
         8nrkgVOf48/gQG5tKEs1B5TF+Pu3JALC6A1jd8qv02SsNtGUK/e3b89c9GG0qN8fQbXx
         56AvAGzrh7rk34PmusN3Joea88e2td4C9FYIEm4GLhrv+3ZPH8rVnbqV4ZASwiZ/CE83
         V1rZ5D1sGcmxw12nurkrElQ3SeqlO2gPFV49UyBmN6sA2s+fg/BlGJdnajn6EzT9GJrX
         SpBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        fh=ej961pNSuS+HIx5g8S5snOdxahoYwKzkPmLfY9Qj3RY=;
        b=LZ9piwyF7prCZeaoH2+hDMzQvLXWJHhLjNC9X284+FmQlas/V9QmsWHOiupKTmC+dQ
         djAegpmGVMyRiA8ly6tlZS7e5aQ96qXFDtTuAYF2j5kemhjBvQQq7orE1QlqbRWbylhR
         Adtr+B/w5pS2wrmLDFAzt64SUe6vXLNe/QzZSVGl9tz/ZNwaD0QahnzxrwjGZQ2B0CS6
         p3B0BWXHTqVThSwXzuOzTNLV49J8+/wZPD++eDZloYkQnDBlGeSqArHFWceqGRWpMoMV
         ySzx3bdwet5I26LcgiYSfUof6dAvAVzyVDyicj2zR5jlz8shylzmDYHxdtCfDz6y5CaF
         OBzg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092514; x=1798697314; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=JtZ7tMU9TGqQPkTClV0h4oqERHPwrySY1Hsm0cj4irGwKFvunBjA+8qT1t7/+laIoE
         a/8G48mbTGBMvnkdT3Om2TKA0losuM94c12jIah50mB723ENJx+aUAlokub7rwTCa2bg
         V+Qd2IBf08m7Znlr2nxq0zjSmzIzwqavMHDDP3g7hdQHHMr74/GeBCXCTqap3ca8Wk0Q
         fpzE3t7g9zbuxb7zBJTO9dCbusc+8hxntzTzyooXsVgOTTu/B3hugSd0+pOMi5vRtZQK
         5KXGJFsr/9J+oZstW/pzPG6tbw7xL0y9I5HqkoU1hhJNX/MkxAIgetROKxTsPSZx7B3o
         NOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092514; x=1798697314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=l7TDV8cXHjrhs2jmlnSL0gFQGcyiAAbhpEfPrgFWC06R53GRNpSkh/U+OuYhuQY9zh
         JFATeselGoJPzMyg3VvGSqAkyEyZjjkoKDHUVPDLmjjmb2evfUBFiDGPhkbAfyJ2kIUi
         E6zxgduGzytg+KpYcGQ0S+z5z2Q5hmFFwJLZ689+2lJH3ZqOlXm45edCRR2bDse+GUDo
         EgEFYG/8Bhub2coiKfentt++kcrIFhVJ1734IeZZpyimuTDZcGi27bCBH6zIrgqWGgWP
         EZtThnduL6lGoqRs5j0qU9TaCLxHZNesmXYXTHDm/pz9PKthi8ksEr4UUmzSNuBK4Tce
         9ezQ==
X-Forwarded-Encrypted: i=1; AL+hErHZgP7xx6c6nmIrKw/rKGr5wpIQQUQzBhDnSWjY1S6QVkIxmzqJCJAJmmoLmeRnh27gv9u7GIW/F+THaVkMaQgF@lists.infradead.org
X-Gm-Message-State: AB4q+uH26tsRhPPaJwBnwnH6Cvm0AyGx5NkZ/49SN4ZFbDOv9tTSw41q
	hrM0c6b2CgKKsQovAZx5q3A7iJXFYkXv7xY8rdNLVacAvLOUrgIkl4W/7h62jOm29X96jwYIB1d
	lJWrT6ooy/9ST61Ep8wuJwC9Yw3lLcmAalNi5
X-Gm-Gg: AZFdTZcpk72kBUfM2C6Xz26p2rsEDYHk6F2aRlhxQ0SxHx6kmvOA/2qVCb8cksRS9dM
	8+MDV74LO2agx6NZY7vNp01Bf15Pd43uvrtbBTcQiMP+gWtfdmm8NuAlYzvSH69QyvBkPIuacuo
	rmX9pESmWATUEzIaMVzXY/x0xRds3SoN10sxZ2GlAf/dUvPWiXAgZhOcUG9b3C0jFzQJa9jq8u1
	y4SYoNEDC+nmYXJs0+L1GXqzdCMDbLtYnDdqzmWZdQB/0vb0+30p+YSjTAg64TwoSqazFKj6H3g
	8sO8KXsKXy//86bRkr5mf/5GG46wJfQNuL+elElVLnV5JdkzYldO5HQ/oMGM0wJsP0qKgNdZa0Q
	TW3tr5jRZDUJ7lMU9C+Ewq5cZMHHmKfKVJve1L5KAgVYz9ziADhWZeXx5GzWMsAF9iUabg8S/HB
	gZ+HIdKQos7+Ca/YCs73h9isHJrKLCZTEUYi4ltl4A6vY282BiBbjC
X-Received: by 2002:a05:6820:f026:b0:71a:ee96:b2e6 with SMTP id
 006d021491bc7-7395af6b37emr5819433eaf.0.1798092514405; Wed, 23 Dec 2026
 22:08:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
 <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
 <20261214104148.2958113-1-wafgo01@gmail.com>
In-Reply-To: <20261214104148.2958113-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 24 Dec 2026 14:07:58 +0800
X-Gm-Features: Aa3M54qt0-_7QZx3lJsuVKQ8t69c64D5uHBhzQp4H1iX7zE-gnH0eyyrRIrUUMU
Message-ID: <CABOQOSWQR3zWzkQp6xrx4=jVuVA4zY8rf=KnC37P=B6xxRC=oQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Alessio Ferri <alessio.ferri@mythread.it>, anand.gore@broadcom.com, 
	arend.vanspriel@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
	brcm80211-dev-list.pdl@broadcom.com, brcm80211@lists.linux.dev, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, 
	florian.fainelli@broadcom.com, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kursad.oney@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-wireless@vger.kernel.org, robh@kernel.org, ulfh@kernel.org, 
	william.zhang@broadcom.com, zajec5@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_220836_484864_023ECAF4 
X-CRM114-Status: GOOD (  31.92  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 18:41, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Alessio,
>
> (Cc Jie, see the b67 question at the end.)
>
> On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> > From insmod wl to wl up with bss out, some rounds of perical, and wl
> > down.
>
> Ok.
>
> > https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
> >
> > Probably need some adapting for kernel 4.1, because I did it for kernel
> > 4.4, but I can help you.
>
> Thanks, I will try the ARM build. What I see in the vendor 4.1 config
> for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
> no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
> through /dev/mem, but the module can read it from the kernel itself
> and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
> A32 emulator should fit. The d11 cores are not behind PCI, both slices
> sit on an embedded backplane, so I will use win_phys= with the two
> slice windows. I will report back when the self-test passes.
>
> > Not enough, I need to recreate a virtual chip that wl can drive.
>
> Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
> cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
> ucode). Would you model the SoC like your bcm4708 machine, or put the
> cores behind a fake PCI device? And does the PSM interpreter already
> handle the rev 130 ucode?
>
> > Which kind of secrets your nvram contains? I plant all values on the
> > fake router board for wl to read them.
>
> MAC addresses, the WPS PIN, the admin password and the old SSIDs with
> passphrases. I will replace these with dummy values and send you the
> rest as it is, off-list.
>
> > Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> > initial AX support, using some of the tools I described.
>
> I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
> the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
> much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
> similar" you wrote about? On which board did you test it, and how does
> it work today?
Yes this is the driver I mentioned. It works quite well, you can use
the b67-next from the b43-next repo. Throughput is quite good too.
It is the same chip, but I tested it on a RT-AX55, which looks like a
stripped down version of RT-AX56U without USB and smaller flash/RAM.

> Upstream will not take two drivers for the same core, and I do not
> want to compete with you. I would prefer to work on one driver
> together. I can test b67 on my RT-AX56U and compare with brcmax, if
> you tell me where the b67-bcma tree is. Then we can see what to keep
> from each.
The b67-bcma stuff should already be merged into the bcma-next in
b43-next, so you can either take it from there, or use your own set of
patches, which should work too.

> Thanks,
> Wadim

