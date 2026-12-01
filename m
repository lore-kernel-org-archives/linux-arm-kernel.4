Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AA9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jjd2ah3X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqsXWxe2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T1ZPo20SiKkOmSyOQeqRHAtN8wQca1ClKiyh9zb3ix8=; b=Jjd2ah3Xtu6mgE
	DjmKJqWI03J/VBtSytEAMSkuvBWkuHlD1dPK6+WuzrzwCpcs6ZK1scqeyvEx/Q38L9HxbtsYCrKnY
	XjfSrzRIsVTt9UpG8qUvC7upSc/ZgcuB5wmoewp8O0Zir3ax5RCeEkGtNRNVNHUQjwlgj5wQtRIGZ
	7bbClyIs4sMgSkVTtoJh8LlDyJXCOLlLrlAgPFC9wPs8a1rKfzJnFeYz5CTQZuD19bVPOk0bUt1ta
	sLk0iczl0fwNVDxrPEEeiINytBZVkHS7WQpzAA6y1me8Vfh4eoYxZTUqliZhcClCw20suZBng2FNs
	D73Pnf2qAWRWP6Zqp1fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOEC-00000008Jft-2Pew;
	Tue, 01 Dec 2026 13:49:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOEB-00000008Jfn-0Ei9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:49:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6940B44731
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 13:49:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444CC1F0089C
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 13:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132942;
	bh=T1ZPo20SiKkOmSyOQeqRHAtN8wQca1ClKiyh9zb3ix8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DqsXWxe2IQHj6iYxxgPgPSCBVh3H708c8SfaKO8Vp+E2J7xu2ilAsLnvGKS8yo65S
	 +3Tqd2b21KO4sbFhepRwL4SuHJpLihILINNps1xYw5ipYIQTNsPIhFiXvXZngJZt24
	 1hOs8ZFGV0NpZuNP/bBV2NrprCg2XG0cPPn5ArOmyuYhun9uU66B2vyHViU1hhU2aK
	 9x+Oe9ADifdLcSlekcY1wRbg68vH2lQZ0QlhpA6e9/C7Tkog/JenndEv+jeKrSrYV9
	 j26NbllAJcRmHpKucdyecOZVCkxDMbqtM7eZOVEdFZZTdkBx8557Zoa4bnZh5/+F2n
	 3y7aPVfIyvigA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso98120751fa.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:49:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGIXCdQRKIMIHlfsHkEFGxDLIR1sbSJ6I3n5lZgEPPPEvz0aSfGAb04Y1OdtMRtEA31mmwVyjCV8iAtEMx0fHj1@lists.infradead.org
X-Gm-Message-State: APuU4Z9AE1Mzg218tNTZSIGucxGuiMxhyH7VhbONjvwyiQtpLgO1FMta
	piyp839vydQXq29Zbvr/sleYm4cVrEvTeNcGlMPSqrPYB7fQIEiRHDTWV2qL0uHgif30HFGkb+T
	Ao5njvb4UNrHfnW2fu/38SmZOxLFjpz0=
X-Received: by 2002:a05:6512:6083:b0:5bf:b708:efc1 with SMTP id
 2adb3069b0e04-5c1bc7dfd2emr9336609e87.35.1796132940974; Tue, 01 Dec 2026
 05:49:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com> <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
In-Reply-To: <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:48:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
X-Gm-Features: Aa3M54pKVlj6t7QpoSObzlS9KYDVUQnBoYoHdLSqrIXbGYAaSGeyT_m4zvaWavo
Message-ID: <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: Jie Feng <hjf3108@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie,

On Thu, Nov 26, 2026 at 4:06=E2=80=AFAM Jie Feng <hjf3108@gmail.com> wrote:

> This is obtained from the vendor source code where there is also a holdin=
g pen:
> https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/src=
-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/src=
-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-heads=
mp.S
(...)
> > > @@ -58,17 +76,27 @@ static int bcmbca_boot_secondary(unsigned int cpu=
, struct task_struct *idle)
> > >         /*
> > >          * The CFE stub reads GPIO GeneralPurpose after an interrupt =
and
> > >          * branches to it in ARM state. Clear any Thumb function poin=
ter
> > > -        * tag and complete the MMIO write before sending the wakeup =
IPI.
> > > +        * tag and complete the MMIO write before opening the pen and
> > > +        * sending the wakeup IPI.
> > >          */
> > > -       writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
> > > +       writel(__pa_symbol(bcmbca_secondary_startup) & ~1, mailbox);
> > >         dsb(sy);
> > > -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> >
> > Have you actually tested *not* changing this code and see if
> > all CPUs just come up? It should just send each CPU in order to
> > secondary_startup_arm like we want?
> I traced the code to drivers/irqchip/irq-gic.c, since
> arch_send_wakeup_ipi_mask will eventually end up there.

Yes? And it wakes up the secondary core targeted by that IPI,
right?

> Since this platform is booted by the CFE and not using PSCI, I decided
> to use the vendor source code since it looks like the safest option.

Don't trust the vendor code. The vendor code has signs of cargo-cult
programming, and you are carrying it further.
https://en.wikipedia.org/wiki/Cargo_cult_programming

Try my approach instead.

If you don't understand what I want you to try I can send
a patch for you to test.

Yours,
Linus Walleij

