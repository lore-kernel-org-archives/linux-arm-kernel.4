Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5691606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MEUZhkxj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkFA3Ct6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=; b=MEUZhkxj0dgv90
	xYRUtgkRH//PXCm8WNQMaYI0UQJJtIch3LwqcfpfOC3Y78vBv7kOs8U7dgsuk8MG37yVrHPBdYoyP
	85ie+E2AsWgGr8vrnBhRSZHPJbSu73hcysHuEFg+v/INBSg78iN7S8lxiq8PmlsQHIjyj0Ulv5vR7
	jeH57y2mrbVo0ZE9fPvzzewKCQXTdAjQBliAgI+m/nzluECR1KQzKyi5CZS7qfjUahfKxnYuHmUd+
	TSO2kFWCXifin9fjEoHZ7UmrrS+1/RNtTPQwBWUzDVB9RkXX5X1DxNa6S8LH6NcmpCMSKN/ahfctJ
	ulRE7NFaBrgYmxAx0Sqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY34B-00000005040-2E5j;
	Mon, 30 Nov 2026 15:13:19 +0000
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY342-0000000502W-22JD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:13:14 +0000
Received: by mail-oa1-x2f.google.com with SMTP id 586e51a60fabf-4a77761ff8aso5554954fac.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:13:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796051589; cv=none;
        d=google.com; s=arc-20260327;
        b=EPnZZhcaSnYgbU0Y3RVvyAzTLTPOxlV/Caib3fjbtpphA5Lxla61lZNHpBy0xgRCM1
         jnfbr+JliWonaUAppBNkGQcs69e4QTASZ3lOm9xlGL1oR2CgRzATDPLhGzWGhH3PyKff
         OOaLZXm+BDm5t29HXJTl9REV/kvOHNk/gCqef6u0vmYTD9+MBzu35MxvvpxbFdXXUqL2
         jQjcjtBqYPZkWcUTIXnyNqbWQ1FO5T6vA2SOBBx3VbvJS+ckkp7TauR63DTAwduePgBe
         /EnPcY1u1GLzt6XIBpb3pugv+gnpUqIgnuJnnFpcv/nTwOCamBpoH9VrmT6gYGbkPH4W
         quUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=;
        fh=4UivylF/WlPykQZreKXY519cvidFOFhwkLVGjViazwk=;
        b=MV9r9fkfMG7uqHkz4FK0LQ73lmENwMD5gPu8RyI0WGlrfbM6y8FTbamjMJFXTs7BeJ
         Q4i1lfyRqKqTMI1/tZS0tlMs3jhJnKn5tlm6vWRUfCzj/qaA9IBhoAFviN4HO4eRd4I/
         1EUvYVvLyIUnQAxSYMoyIkCEVSck39xg6loKZOzrh+EFt2WRpd75hDbEM/NrPoCn1Q8e
         ZxeRFLC1HQ+YSVsxxqvUBQMpvm5BGLXrzS6CMgPa7oBX0J9s+yDzuWpWDNuNTWMvO0m5
         HlPemtMMwUv71qjFlXIgviXi63pQHxQCkaauHLcnbccEzon4dmADpQkxmBwUcoMfM+K5
         +L6Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796051589; x=1796656389; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=;
        b=wkFA3Ct6VD07qDcK4ma9G2ki1ic+q21z+cEPJaU1q86Rm6rp/k685/Y8AMv2xJt9JN
         nQDdSSM9/zD/LHQvFwJ9zmZAl0HHEvHZQBrKmG0FFI5meC0xyGpgCiA4fEy/W2sHiluP
         YE9Y6M4zIaEvhr2uLLmHzDAOn69NhjO/ViaTi6irwQYNuf77D5eZyeVoQ3GDzhI4GheJ
         gRRAsFgWsxugwuIcTzIb9lTtk1jciFMmoj2QtaNgCMJUkapeoKzpRGuA0YOYw/u59BL1
         2diCgZN/F+oErGyrldubbMJ132aXi8oxyLbT3NUedGt73kVbBrMa/JhQWoKKHvGEV4a3
         LPLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051589; x=1796656389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJ38aXV8b7/Lf681UmQTgZffh+9cBfI+OQxt7GRuMMI=;
        b=hXkjSBarjO9fOBjOsGfMLXiUdZQnvWuT8BRbnOgC1dTTcXtxh0sD4ksu9TEbmcylcS
         8zRlTIKgQeBvdvxGJB+wACFX8JQHnUTV9kn4aI6N22R2Jm2gU07D/HXVZdHdCLhvOL/y
         2R950eDstNnIC/mXo1y06R8cL3dRQftNJ4Xb/qoTdHEwg1QFGzTowfgB5NW3/5zqbOqx
         w99oMAy4GOnkqfejI7JXKEPcvL+jeKJOO9x+9tVi9slh7GWOoso3WsaFi7jZeqargcYr
         pJPKwIJNjNMgOldRSt4ibmPseVxVTxvqRjcOO3cvMKk9xaGykmXrvQvuWnUc14mz9Fhq
         Xlow==
X-Forwarded-Encrypted: i=1; AL+hErFiLwMA1pTRnemsEttNxounQS2YJLBWor/QVflPtCGQR8iVb2UG3g4rtDlo2XaB9RodCBi5BfwIHQJJE8FoslLh@lists.infradead.org
X-Gm-Message-State: APuU4Z+Q/k9lhMzYhrozgSlfucF+wPpD9LNh7fyK7MXAYCsh49HY9zhk
	z3IUv4OUFWvPfe7vaAoYyypJPViVu5YqxGxLikldgwe0TxdHgovRgmvwxg7MxiaHhCdW/rl8L1R
	F/8tEWEMwjucrubwMCpFeChuBw2VW844=
X-Gm-Gg: AZFdTZfpSaLWOds3169V72Y0Sc3J+6fQH7kNcflYZOb4BKtqcC7fkjqeXOw3x1MMGTl
	ATLyX6Ei2xfhBd1x25SetYQm7eDlauAuJx3Esd39G/r1SWHlgve7G51+QZeWFYehHnG4DNRb1Nb
	nO8f59T0910WWfNhelcuNV4Yw97JsaFtm4o9EqgAjRio1bukCgqfKN1u1efnSuCtjeNOwIXheK8
	ZQRDR8IP+xjLnKQLcEjBerOMPDuG2AUI9A0pOCxJfQWn/Vul9ExvlNVkKbrKvBacNm3US8tBELZ
	9Ni+3i608e8Pj37P5lbPL5P/2UE12IuyENkO+tGUthcBCU/8LLHcan3SmkzDSztIavMMMlxPajy
	7JPjmFrl2iztMm4t1tLHJ1TQnzIDvUM6MyzcpIH47GgaAqQJdkyaPnZf32d/bpbIfMIrk1Rgr/Y
	sH4npNq+AZYlEkjNpzeizId2LpiLLo1YY=
X-Received: by 2002:a05:6820:828:b0:716:e9e0:5440 with SMTP id
 006d021491bc7-71b865f73c2mr13943870eaf.63.1796051587260; Mon, 30 Nov 2026
 07:13:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com>
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com> <CAHi4H7H+=WiAXhDQPRP9epDtzOWFZ+UcMLPVO9L=9E6F6bpNWg@mail.gmail.com>
In-Reply-To: <CAHi4H7H+=WiAXhDQPRP9epDtzOWFZ+UcMLPVO9L=9E6F6bpNWg@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:12:29 +0800
X-Gm-Features: Aa3M54pvNCjgTofCJOjc_lGjhiDexG9GHhuDdRG6Rnqk6E4ynn8Un0o1zT2HxKc
Message-ID: <CABOQOSVJjKyQWWFEhNrL+pmPbHknSb88DCoeWBSXrOG7u1fOzA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: William Zhang <william.zhang@broadcom.com>
Cc: Linus Walleij <linusw@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_071310_567368_41567148 
X-CRM114-Status: GOOD (  59.64  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

On Fri, 27 Nov 2026 at 10:49, William Zhang <william.zhang@broadcom.com> wr=
ote:
>
> Hi Jie,
>
> On Wed, Nov 25, 2026 at 7:06=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wrot=
e:
> >
> > Hi Linus,
> >
> > On Thu, 26 Nov 2026 at 05:01, Linus Walleij <linusw@kernel.org> wrote:
> > >
> > > Hi Ho Jie,
> > >
> > > thanks for your patch! It's nice to see others building on this
> > > idea, for a while I thought I was the only person in the world
> > > who care about BCMBCA upstream.
> > I'm also trying to boot OpenWrt on a BCMBCA router and already got
> > many things working. Going to send the dts upstream soon.
> >
> > > On Mon, Nov 23, 2026 at 3:22=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.co=
m> wrote:
> > >
> > > > +++ b/arch/arm/mach-bcm/bcmbca_headsmp.S
> > >
> > > > +#include <linux/linkage.h>
> > > > +#include <asm/assembler.h>
> > > > +
> > > > +       .arm
> > > > +ENTRY(bcmbca_secondary_startup)
> > > > + ARM_BE8(setend        be)
> > >
> > > Are you aware about any people booting these platforms
> > > in big endian? I don't think that works, just skip this.
> > >
> > > > + THUMB(        badr    r9, 1f          )
> > > > + THUMB(        bx      r9              )
> > > > + THUMB(        .thumb                  )
> > > > + THUMB(1:                      )
> > >
> > > This code is for the CPU to switch from thumb mode to
> > > ARM mode if it was booting in thumb mode. Does this
> > > actually happen in practice? Else you can skip this too.
> > > It just looks overly cautious.
> > I am not very familiar with how bcmbca is used. Since these kernels
> > can be booted by CFE and I do not know what kinds of CFEs or
> > bootloaders are there, I left that in.
> Neither CFE nor u-boot bootloader on these chips use thumb mode.
W
> >
> > > Also the ordinary secondary_startup_arm does the same things already!
> > >
> > > > +       mrc     p15, 0, r0, c0, c0, 5
> > > > +       bic     r0, #0xff000000
> > > > +       adr_l   r6, bcmbca_cpu_release
> > > > +pen:   ldr     r7, [r6]
> > > > +       cmp     r7, r0
> > > > +       bne     pen
> > > > +
> > > > +       b       secondary_startup
> > >
> > > And why are you first spinning on the GPIO address
> > > and then spinning again in this "pen" (as a place for
> > > livestock, such as CPUs ;) it was added to mach-versatile
> > > to work around a CPU bug in early silicon.
> > >
> > > As Russell King writes in 2018:
> > > https://lore.kernel.org/linux-arm-kernel/20181213175952.GC26090@n2100=
.armlinux.org.uk/
> > >
> > > > The "pen_release" thing was created for ARM Ltd development platfor=
ms
> > > > where there was no way to individually control secondary CPUs leavi=
ng
> > > > the boot loader - they all jumped to whatever physical code address
> > > > was supplied at the same time.  This made it necessary for _these_
> > > > platforms to have a "holding pen" for the CPUs while the kernel
> > > > initialised.
> > >
> BCMBCA SoC is not subject to this silicon bug.
>
> > > The "pen" is only needed if all CPUs jump to that address at the same
> > > time. I don't think the BCMBCA platforms do that because you send
> > > one IPI to each CPU?
> > I can experiment with that.
> >
> > > So I would skip this assembly completely...
> > > I don't understand why you're doing this other
> > > than copy/paste?
> > >
> > This is obtained from the vendor source code where there is also a hold=
ing pen:
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-hea=
dsmp.S
> >
> >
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
> >
> > - Line 1248-1253 every gic_cpu_map[] entry is set to 0xff
> > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-gi=
c.c#L1253
> > - Line 836, 845 the driver ORs the map, so IPI get sent to all secondar=
y CPUs
> > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-gi=
c.c#L836
> >
> > Since this platform is booted by the CFE and not using PSCI, I decided
> > to use the vendor source code since it looks like the safest option.
> >
> The Asus-Merlin code you referenced is not too old and it supports
> PSCI by default with u-boot instead of CFE. See psci node in this dts:
> https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/src=
-rt-5.04axhnd.675x/kernel/dts/ip/bcm_cortexA7_quad.dtsi
>
> If  Asus-Merlin still uses CFE, it is fine but the
> plat-ca9mp-headsmp.S code for non-PSCI CFE boot is bit out of date,
> although it still works. However, we don't use it in our production
> which uses PSCI.
> It should be replaced by kernel existing secondary_startup_arm
> function as Linus suggested and should work. And you correctly pointed
> out that it also covers the l1 cache invalid.
The router I have uses CFE as the bootloader and there is no PSCI in
there. The CFE wakes all of the secondary CPUs and parks them, and
sending an IPI will get them out of it. Calling
arch_send_wakeup_ipi_mask will wake up all the secondary CPUs, due to
the cpu map being 0xff.
Sending individual IPIs does work, but requires bypassing irq-gic and
probing registers directly. I didn't think that would be accepted
upstream.
Vendor source includes source code to power up CPUs from reset in the
bootloader, but those registers are not accessible, probably only
available to the CFE before it drops down to the non secure level.
I am not sure how to solve this without a holding pen.

Best regards,
Jie Feng

