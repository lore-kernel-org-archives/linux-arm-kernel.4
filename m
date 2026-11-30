Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD1B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FLiW6ggJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swEknw6W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=; b=FLiW6ggJBHlPdo
	/I5WRY9dkxoPGmh50gzRBX+8gZXMw3pgbkV/riYDSX5DIroiaQZUaFiPKvUyiyxPfbRM/hbC1X70P
	fan5h//fofO65J9ojY+krts7WrfMS7I3Vljj2w0xvToVdQcnxF15Kcfyi8pdoezfalC9UemUwrVKm
	fYYt+Jt34uaZEeqIZW0bGABwMo5/u1WJE1JjnuZDHx/pFavjbrASl3zH/nZMJ2Ujs21yBquomOmNm
	cgyXwxUGXxQO5GI5Erl67bBINvCC2aYx9kqqfM1wbjtRf+tpOmHbObui0VNY/ksAC7aul732uRMiu
	mDjN7R4o5FLKsfJ8yujw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Dy-000000051cB-3HnR;
	Mon, 30 Nov 2026 15:23:26 +0000
Received: from mail-oa1-x34.google.com ([2001:4860:4864:20::34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Dt-000000051Yu-0NAv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:23:25 +0000
Received: by mail-oa1-x34.google.com with SMTP id 586e51a60fabf-4cde045b023so2059876fac.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:23:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052200; cv=none;
        d=google.com; s=arc-20260327;
        b=THM9R7AsBpu+UweNGIoqXoqUOrqkrWaAcXdLCySAMkDmsAd7fVP7R4pVe9Mvz81IY7
         8n660zuw171fPkrTSQLh0JRMRNoss1sIv8TilDU2uR7Q6M7kToHLZxNqz5OoZZRKQKYj
         ZNaKkHcS69XT99TEAeLHe1l9zDmftXWCOJYh05cci1rNJZIFKcPZzsGPiwskHjA1d440
         LalAA3MZhRYqTqhYB3FNF2mHrOGr9LoR7s3FtqIx1+HWfJgq8L2OTI9pUKEFc30eX2Xm
         3DrwgVKrRpS7Sq4tRa8BmN3X0mv18aUgAH4I9CQBE0n5zF6VE/kkhM8YoaVdfjG8JVlX
         sjFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=;
        fh=Rg6pCdI3/nIUQiX5mIX/yVRSNSZiOiT40nO0E2uB1iM=;
        b=GGHLZbyxBGT/ibFfnukM4cstT7nxt8JcNxXnkdlD70HAQp2o0dtZGCqC0DXmudYxY7
         SQ3vpDDpXhauxBNJjZGfiU7WlIl1c6r0Rxi3rJ1m0L8aOBeCoWhI5TjlgAZSycvjIhii
         AmK8Zl5ZUvrbyIA9VxmOJnGWi0LAodUDmxwPqHwM0qmDS8Xbx+nVrGaqj8EKWQi2kpJt
         M2pxW2+PlbygQMemDqLa+Y/cU8wqEmiaEOT7qwgS+N3BcG7Nfar4gbZBNl1vHPrezGzS
         O3fYkaP8rmruX0CJ9U9vjx9XuMz7wSzgWmAJDtpiSDEyoAZYtsoBkKlzuhicEFy59lvL
         LV5g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052200; x=1796657000; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=;
        b=swEknw6Wb1pwCkDhvlYQuRWsSuflC2wvUZo/GRzKrq9XEnwdyk2ELzYBTvgfJ/61Fw
         AHagXBA0QKEZPX7pPhcPsE5WTCBBMTweMbMpkmUDp6dHrIZ4/MV1qVZ0AxqdL6NUrMbt
         zU7jkFYtN8bHeKpFaWXJNIzRtDaL2Noa478LedBRma9uodGBREv12BpeQTWP9ndci84p
         20qkkIzZWWBwSQHoQU+BDyFRKovnHDKZnpAzZIRAqFBPrGXfi5gs9XfSCZt8UUkRbnbb
         AzlRr5qhVR6k/GfE1OCSOEW0A8JMAA5rwBtlR2M2b87jD4zrMLjtKIMw4C2xi5eMn5Fw
         tdaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052200; x=1796657000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TstAgX4hPwFs1fE1ZXsCL2LZH9EnF+ApT3/0QVXbQJU=;
        b=s//XsxFrBu6yCxpno9lgviZQ3fn52CqQpd55ysUC/1+D+fWxnRbeIH5Blw3oHgiuo6
         QMpYq0o2Z5Jav1SfUln5KZKKGegI3QBiFxj+JjTaPA0cIsNOup3MH1WUIEio/FvjbNNQ
         O0ChSW2/VNQ6jIqd2bt0PHtrFyLlQeF/9/Da6zuougNfqkskPI5gjbYyKp03t6Aj05og
         N4DNyueX9XneX+24ZHs4EVl1C9L4SDkInsvT2/mA2QmxQRkIFogQJYRZr13reKS1f/tR
         YiorP7puc1UuRUCGQoKFN7j/p9NKFbPB91LMjZa3K6MwiTHuSZumq1n+FKansGgexEy1
         HNCQ==
X-Forwarded-Encrypted: i=1; AL+hErEPesQzsP11e33uOwwJPeO9rx9MZuq/zeMFEeq+lDPUVfcpPTti7HPg9zhtHTugWMOBtwoZREMaeN/UOU11x+fR@lists.infradead.org
X-Gm-Message-State: APuU4Z9ixH1yhzYtQ+AxSJaQxorPhTIuW8n/yQEL8ho9wZPl7wRCPAEJ
	Qcyno4sN2ONLH1zGuphziwmGDsjEjc+5dFqqyDS7/mBH3N0L5+uPsBipEp3Ws/5aJVvePmFlYFF
	j1bGbgYCKVxMuvDtzl9nwrmiWbcWClFo=
X-Gm-Gg: AZFdTZcHuRIeJbGNe3Vw5G5koYV/Qg0fJdSguQN19X+Qy7fa6DuUHc/hFnOH9BrYnw0
	ox4p7Pq2wDbJQeVT2pU9xBx7E7+iIRkqRUAhTWOqkJL3E31eCMebyzEcZKTpvBl8YMcUht1iSVz
	hlj5qAu/sH0jFVQisxo2KASf/qEGv0VyG5dCqqpnkRAvr1G3b3Mj59WrpUjnk3mpb8OcKK8TgSM
	8Ug0AYAOUE5WhvcmXBYDPXuCp+2MVRE0nf8E517LkNBsQpD1fe+kwOYeiyIGRQMkY1PZJay81Hi
	mtdK8H3N0/YEiwpkOC0qC9iSNh5jmX+0k61W7OGyfatD28gf6IIEB/BouQjG7y1SRqW2ZityFEM
	009PZAqyqRJVJ6wywOuS/gOKpuvKlNlxdyS1X2YZznaLovHcV+uMKPE3vbgA9W+vdtwTbIVBlhE
	Wje0SWsf0QlUgrDw8OJVqaDPdQ9O13vZE=
X-Received: by 2002:a05:6871:8912:b0:4b4:4d98:2514 with SMTP id
 586e51a60fabf-4bc8259c9c6mr33509546fac.11.1796052199644; Mon, 30 Nov 2026
 07:23:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com>
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
 <CAHi4H7H+=WiAXhDQPRP9epDtzOWFZ+UcMLPVO9L=9E6F6bpNWg@mail.gmail.com> <CABOQOSVJjKyQWWFEhNrL+pmPbHknSb88DCoeWBSXrOG7u1fOzA@mail.gmail.com>
In-Reply-To: <CABOQOSVJjKyQWWFEhNrL+pmPbHknSb88DCoeWBSXrOG7u1fOzA@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 23:22:43 +0800
X-Gm-Features: Aa3M54oN8H_pbfJThaoG83Vv5NGnSzz7dYZHNux0O0dlutR_jhfAGDJiJl7txpE
Message-ID: <CABOQOSWvAQ2C24gZLxs-ebmkmaiYKaK=sdUMtV46pwiDqzJgTQ@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261130_072321_206228_C05F5ECD 
X-CRM114-Status: GOOD (  65.23  )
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

On Mon, 30 Nov 2026 at 23:12, Jie Feng <hjf3108@gmail.com> wrote:
>
> Hi William,
>
> On Fri, 27 Nov 2026 at 10:49, William Zhang <william.zhang@broadcom.com> =
wrote:
> >
> > Hi Jie,
> >
> > On Wed, Nov 25, 2026 at 7:06=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wr=
ote:
> > >
> > > Hi Linus,
> > >
> > > On Thu, 26 Nov 2026 at 05:01, Linus Walleij <linusw@kernel.org> wrote=
:
> > > >
> > > > Hi Ho Jie,
> > > >
> > > > thanks for your patch! It's nice to see others building on this
> > > > idea, for a while I thought I was the only person in the world
> > > > who care about BCMBCA upstream.
> > > I'm also trying to boot OpenWrt on a BCMBCA router and already got
> > > many things working. Going to send the dts upstream soon.
> > >
> > > > On Mon, Nov 23, 2026 at 3:22=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.=
com> wrote:
> > > >
> > > > > +++ b/arch/arm/mach-bcm/bcmbca_headsmp.S
> > > >
> > > > > +#include <linux/linkage.h>
> > > > > +#include <asm/assembler.h>
> > > > > +
> > > > > +       .arm
> > > > > +ENTRY(bcmbca_secondary_startup)
> > > > > + ARM_BE8(setend        be)
> > > >
> > > > Are you aware about any people booting these platforms
> > > > in big endian? I don't think that works, just skip this.
> > > >
> > > > > + THUMB(        badr    r9, 1f          )
> > > > > + THUMB(        bx      r9              )
> > > > > + THUMB(        .thumb                  )
> > > > > + THUMB(1:                      )
> > > >
> > > > This code is for the CPU to switch from thumb mode to
> > > > ARM mode if it was booting in thumb mode. Does this
> > > > actually happen in practice? Else you can skip this too.
> > > > It just looks overly cautious.
> > > I am not very familiar with how bcmbca is used. Since these kernels
> > > can be booted by CFE and I do not know what kinds of CFEs or
> > > bootloaders are there, I left that in.
> > Neither CFE nor u-boot bootloader on these chips use thumb mode.
> W
Typo, I meant to type Will fix in v2
> > >
> > > > Also the ordinary secondary_startup_arm does the same things alread=
y!
> > > >
> > > > > +       mrc     p15, 0, r0, c0, c0, 5
> > > > > +       bic     r0, #0xff000000
> > > > > +       adr_l   r6, bcmbca_cpu_release
> > > > > +pen:   ldr     r7, [r6]
> > > > > +       cmp     r7, r0
> > > > > +       bne     pen
> > > > > +
> > > > > +       b       secondary_startup
> > > >
> > > > And why are you first spinning on the GPIO address
> > > > and then spinning again in this "pen" (as a place for
> > > > livestock, such as CPUs ;) it was added to mach-versatile
> > > > to work around a CPU bug in early silicon.
> > > >
> > > > As Russell King writes in 2018:
> > > > https://lore.kernel.org/linux-arm-kernel/20181213175952.GC26090@n21=
00.armlinux.org.uk/
> > > >
> > > > > The "pen_release" thing was created for ARM Ltd development platf=
orms
> > > > > where there was no way to individually control secondary CPUs lea=
ving
> > > > > the boot loader - they all jumped to whatever physical code addre=
ss
> > > > > was supplied at the same time.  This made it necessary for _these=
_
> > > > > platforms to have a "holding pen" for the CPUs while the kernel
> > > > > initialised.
> > > >
> > BCMBCA SoC is not subject to this silicon bug.
> >
> > > > The "pen" is only needed if all CPUs jump to that address at the sa=
me
> > > > time. I don't think the BCMBCA platforms do that because you send
> > > > one IPI to each CPU?
> > > I can experiment with that.
> > >
> > > > So I would skip this assembly completely...
> > > > I don't understand why you're doing this other
> > > > than copy/paste?
> > > >
> > > This is obtained from the vendor source code where there is also a ho=
lding pen:
> > > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release=
/src-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/platsmp.c
> > > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release=
/src-rt-5.04axhnd.675x/kernel/linux-4.19/arch/arm/plat-bcm63xx/plat-ca9mp-h=
eadsmp.S
> > >
> > >
> > > > > @@ -58,17 +76,27 @@ static int bcmbca_boot_secondary(unsigned int=
 cpu, struct task_struct *idle)
> > > > >         /*
> > > > >          * The CFE stub reads GPIO GeneralPurpose after an interr=
upt and
> > > > >          * branches to it in ARM state. Clear any Thumb function =
pointer
> > > > > -        * tag and complete the MMIO write before sending the wak=
eup IPI.
> > > > > +        * tag and complete the MMIO write before opening the pen=
 and
> > > > > +        * sending the wakeup IPI.
> > > > >          */
> > > > > -       writel(__pa_symbol(secondary_startup_arm) & ~1, mailbox);
> > > > > +       writel(__pa_symbol(bcmbca_secondary_startup) & ~1, mailbo=
x);
> > > > >         dsb(sy);
> > > > > -       arch_send_wakeup_ipi_mask(cpumask_of(cpu));
> > > >
> > > > Have you actually tested *not* changing this code and see if
> > > > all CPUs just come up? It should just send each CPU in order to
> > > > secondary_startup_arm like we want?
> > > I traced the code to drivers/irqchip/irq-gic.c, since
> > > arch_send_wakeup_ipi_mask will eventually end up there.
> > >
> > > - Line 1248-1253 every gic_cpu_map[] entry is set to 0xff
> > > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-=
gic.c#L1253
> > > - Line 836, 845 the driver ORs the map, so IPI get sent to all second=
ary CPUs
> > > https://elixir.bootlin.com/linux/v7.4-rc1/source/drivers/irqchip/irq-=
gic.c#L836
> > >
> > > Since this platform is booted by the CFE and not using PSCI, I decide=
d
> > > to use the vendor source code since it looks like the safest option.
> > >
> > The Asus-Merlin code you referenced is not too old and it supports
> > PSCI by default with u-boot instead of CFE. See psci node in this dts:
> > https://github.com/Asuswrt-Merlin/asuswrt-merlin.ng/blob/main/release/s=
rc-rt-5.04axhnd.675x/kernel/dts/ip/bcm_cortexA7_quad.dtsi
> >
> > If  Asus-Merlin still uses CFE, it is fine but the
> > plat-ca9mp-headsmp.S code for non-PSCI CFE boot is bit out of date,
> > although it still works. However, we don't use it in our production
> > which uses PSCI.
> > It should be replaced by kernel existing secondary_startup_arm
> > function as Linus suggested and should work. And you correctly pointed
> > out that it also covers the l1 cache invalid.
> The router I have uses CFE as the bootloader and there is no PSCI in
> there. The CFE wakes all of the secondary CPUs and parks them, and
> sending an IPI will get them out of it. Calling
> arch_send_wakeup_ipi_mask will wake up all the secondary CPUs, due to
> the cpu map being 0xff.
> Sending individual IPIs does work, but requires bypassing irq-gic and
> probing registers directly. I didn't think that would be accepted
> upstream.
> Vendor source includes source code to power up CPUs from reset in the
> bootloader, but those registers are not accessible, probably only
> available to the CFE before it drops down to the non secure level.
> I am not sure how to solve this without a holding pen.
>
> Best regards,
> Jie Feng

