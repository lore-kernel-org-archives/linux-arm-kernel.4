Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A310606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WdFuUbxX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgoBIT8J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=; b=WdFuUbxXvLZ3wT
	H42/zp/Y/1Rv3eB+L8tfqluXhzJIIZm/6a/sD8+U1qw+N4pGyo+bd/fwq4VnyqqIh4GyhT5xeaRjU
	KMKBMDfHNZho4cZZfXe17ChFIEHX9GmuhtSpXX6gMOZt0w9vK7JI7LhihMebmTWglfwGOYy7mXzQn
	c+8PUpTECVkCg6fKvNNAYBrF7m/v7UorCtwPbHA+4kLcRkdVEYIvWkY1CETLouE37w2EzaYNX15xH
	iYOTnf/uChYDcnPQKqWTGHIejTVtv6Ic+0vjwNCNzHUozXbJ0L9Ia6ypCtTzsm7QYeXafH2IwuoLd
	fQrsIi57CKp0SDXXSREg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPA3-00000008Qdo-3xyJ;
	Tue, 01 Dec 2026 14:48:51 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPA0-00000008Qct-3SXg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:48:50 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71b945cc4a6so2970446eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:48:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136528; cv=none;
        d=google.com; s=arc-20260327;
        b=OoKE7wOA/V78CC+POzfpWlK09XghD9KWkKtML3OcTxV2mOklGwJ3kWaTcCF6rVRYkV
         mbyDKgHiPadROYQtKU/j9ZQjlMjabh8M0+Q5UYSSnMOiA2RT//W4+EXv8o9XvnkRtAye
         ZWMkUAZcu+NeHHOn2CxU6WZJ60wJG17eEySHsf0jBoZUiogbEbxpFo3R0E0RSUtZWUlh
         Bn+eyXw0Ptghb/2y0iT8YKbnACBb8BR6eJyRgNAQmtRv+yGiCVk5jC54x2FnqPhJw4x2
         CQSCQiHts9ChSseg/BWTrkUm9OKr39uUNEURYwAKO2gqCqgttgkF8vdW1YZTzX5ecG4U
         nMPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=;
        fh=JLXlzVXv+1yE5XEl++IZcbKAEEQkydvYXyGTYj0j7yA=;
        b=kRODkFWhWM4gvu6dGE6acSv35XM76P0L4e78AwBac+K+ajCADYy7ZjhrCints1mxlm
         GoVGBNwdFd/eTo/iGAY0+uFBiDYAU22nW084WK8RzO7Z+Rz7L+NdRK/S3idGZxXcb/vH
         6+fSjl5ULFjV8Vdakb8zzMXs+iz+xnf6MvricvK07VFz3CwGivchcnfAg1n5UCJUx/DQ
         gmz2ni0a0gWLrWW4UZaz4t8PR3x1n/ehodJcDRc4YEWWwMcfKjH0dNpCJLVonQu0G9mH
         af1TwSbZmXrx0Eqbhd0KZ6qYGHXn9nz5VUcAcs0F2riNuHOR7LPCYrIJthh88uJ1M4re
         yTUQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136528; x=1796741328; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=;
        b=PgoBIT8J124eWls9jgdMMqwAKkeFmqwY168CKviXegFbQGVeBiq/NIs1dHvSofY8VC
         +UO30JNW0QGx7d6CeiaM1+OACLddhLCf4w+rHJNkrbiSEp2mfTL81XNIl3JKaJGdrWzr
         E+zAk6nO1QXRoL+zE/WRwmgp6Hb52MQvoZYv6wa+GS/b0Lnp+XgJkbnaZoYCbNDROFnp
         j4dnQagKExsm49wLgtfPDRBj2fEUUcdWrHn4yl4KRB/+m5aQ7VP5JLcndCiftiPOSczg
         +2AF2ryi7a0mFZAex8SPfe2SsTQFNzfHdEOFPGkV7tZugjKQP1GkfWsSpsntxQMr3sM+
         T9Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136528; x=1796741328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QsJaKlWB/FlpXNo0ZxcW+5DuJi9+Z9Qi1bd9CylVI2A=;
        b=Iia6z6510Pd6+wCClCzNZChchliGEssRCTLLs8So9PFCHvnRx1cwrfUGCvXPj8KRIr
         KNi9gsvaJutRVsD7wZpgEHcIr76zyc4TpTvZluNLtk/f1GUp89RnP3I/cR9mYcWXZO8F
         ZX2e1GqklrolAGv8TuPJn0I2KO4GbFPbNd4Cpu6cXil8aUnwB3v5A3FvwlWJK3lXEQkG
         sJyBn+465m3CwIPQNvUjg/bGLC/Ku+Qc9wbzWxMPy8VrDAFDnOkBIEEJC1RlENk4k/tF
         XG+NQ4j9ZPVuw7leC2Y9SqKzyfZpQXXfa9nNqqHhHcZe/LhHA7sA7FhReKwUQzVEiAOE
         d/Ew==
X-Forwarded-Encrypted: i=1; AL+hErH0w+ZFHSLfAnn6/Fc1IglBtP8uJy5fnxp1V4MagSKipfK7MR/7TIMinkzOuBEEAz9lTLcFeevuUFe0YtWhynMd@lists.infradead.org
X-Gm-Message-State: APuU4Z+fJyCvQmjC89YxRCpxvRdvAW1s5ErhC1bRO0BQn2phMzDVTRqm
	s8rXWQWrxLg5wofGE/N4LZ0D9RCiDhW1sAbrSbhTfJKKdXixptiI+1Y/GoXhP/I7mNkOe7XxMdR
	38furqNMHtwfDU75c5atdpFCFupyU3gU=
X-Gm-Gg: AZFdTZdUFIJhErdEMv7pIAOV4XyGDFdQRG5n9j5t6wJfyarM3VdihPJkL3idnEYP+R6
	eCj8cjAclahFibtF9jTQUyJK6O10ymg1n2VoAdy0oDjp7Nl8pbTLTrX/9ACx0hYk3Xaa43yLvCc
	IZYXeCmT+ysl5OJQaGcvqd3ivHXtIAL5dhWIx1O+0ET+qqLunmWhp9SYHlCsu6tSXSdm3+BRLqT
	C5ADTi4lbVhdPZwD8hGQqkT/NXkagmGpR8Jr4quu7DQkYsdsA7SIqkjssZG5NVRJhoiX59Fy/Cy
	+XvZwM0SaRNOWH6aITLSbvc83Cxkcha+jvMm9aH3Kr91MS6SB9cN7AHSZvw2h47LRjSBZROyM02
	1SwxxFxKKgD3yiG+wxMuZdI0qV6iI88HDTF5c/MpOx8xmExAhBy8JSm56Og7H1fgwLogK5SVl8T
	zG7reSlcsLp0FmQgPoZ70hNsDhz4HXs/g=
X-Received: by 2002:a05:6820:a00a:b0:6cd:3fdc:5ff6 with SMTP id
 006d021491bc7-71b395c20b3mr24316333eaf.71.1796136527427; Tue, 01 Dec 2026
 06:48:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com>
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com> <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
In-Reply-To: <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 1 Dec 2026 22:48:10 +0800
X-Gm-Features: Aa3M54ofKnE-aDUG5QwzvbMt6NMLM81HRn97fhcLKh8DIv5iRg-aSLGIsBmOw38
Message-ID: <CABOQOSVMBQHnZRzr38pe8we9QReYgPvx5v3=JgxGwy4LyeJAGA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: Linus Walleij <linusw@kernel.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_064848_875532_E8186451 
X-CRM114-Status: GOOD (  27.78  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 at 21:49, Linus Walleij <linusw@kernel.org> wrote:
>
> Hi Jie,
>
> On Thu, Nov 26, 2026 at 4:06=E2=80=AFAM Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> > This is obtained from the vendor source code where there is also a hold=
ing pen:
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-hea=
dsmp.S
> (...)
> > > > @@ -58,17 +76,27 @@ static int bcmbca_boot_secondary(unsigned int c=
pu, struct task_struct *idle)
> > > >         /*
> > > >          * The CFE stub reads GPIO GeneralPurpose after an interrup=
t and
> > > >          * branches to it in ARM state. Clear any Thumb function po=
inter
> > > > -        * tag and complete the MMIO write before sending the wakeu=
p IPI.
> > > > +        * tag and complete the MMIO write before opening the pen a=
nd
> > > > +        * sending the wakeup IPI.
> > > >          */
> > > > -       writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
> > > > +       writel(__pa_symbol(bcmbca_secondary_startup) & ~1, mailbox)=
;
> > > >         dsb(sy);
> > > > -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> > >
> > > Have you actually tested *not* changing this code and see if
> > > all CPUs just come up? It should just send each CPU in order to
> > > secondary_startup_arm like we want?
> > I traced the code to drivers/irqchip/irq-gic.c, since
> > arch_send_wakeup_ipi_mask will eventually end up there.
>
> Yes? And it wakes up the secondary core targeted by that IPI,
> right?
And all the other secondary cores too. arch_send_wakeup_ipi_mask(CPU1)
wakes up CPU2 and CPU3. I tested what you had suggested, write
secondary_startup_arm into the mailbox before the IPI and the router
crashed on boot up.
The reason is because irq-gic's gic_cpu_map is 0xff, so IPIs get sent
to all CPUs. I am not sure how to solve this without a holding pen, or
bypassing irq-gic directly writing to the GIC registers.

> > Since this platform is booted by the CFE and not using PSCI, I decided
> > to use the vendor source code since it looks like the safest option.
>
> Don't trust the vendor code. The vendor code has signs of cargo-cult
> programming, and you are carrying it further.
> https://en.wikipedia.org/wiki/Cargo_cult_programming
>
> Try my approach instead.
Keeping writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
crashes the router immediately, because all secondary cores get out of
the WFI loop and run secondary_startup_arm immediately.
> If you don't understand what I want you to try I can send
> a patch for you to test.
Sure thing.
> Yours,
> Linus Walleij

