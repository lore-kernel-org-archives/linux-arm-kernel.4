Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F48606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 21:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AQvYvsIN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9cmHPW8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=; b=AQvYvsIN35QAYC
	NS/bGMT1+9XKHjWsnRgSNewLiNbAb295vlMzmuSx8fMSqJExpFGLp+yXPXx7fKE2YYtTDpZ2PKy8t
	ev+ad0Ct2C1TgUO6qM0qHSlayzzFaAnu76WlZ8o7XFN9aiWmjFRo7BwbO8EZhBZ1nKhxGtnwNlOUH
	x3Iq0WNF/WxBn8mqnclGusVplxszWbquwuGxh0unHVKbVtHRtQbxasS55mEqJ4u8KX1uCWmZvGG7g
	eTRL8Wd0xPRqVhUbXqR+hYEQNCB5smx3LYmGfKtrnb8l9cad9iu5ISAOG5L0wXgHuGv5XIKrcKolX
	7L6WoF4sukpHbGvpWRDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwvZ-0000000FG9m-3RZv;
	Wed, 16 Dec 2026 21:52:49 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwvX-0000000FG9M-3smI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 21:52:49 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so1140761fa.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 13:52:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457965; cv=none;
        d=google.com; s=arc-20260327;
        b=Zg7YPalCQoG4JQW5O5jfbcH66z5jjzs7x5z9Q1B+K5/Nz4VHQ11D2DrXdlBFO+yFVf
         arAQZYKeqLENh4LicOFg5JzE96+woQNi8v+QNUxAZfgAApukwrvAY1/Q+hbCQfSz/bHm
         BUOOxjvaxDEzA1FLwNfXiKBzohA7oXGKAF1BrGHGBvpI5wkdr2OWh5tVDhs8uzWy4CQj
         UE/oJyrV4fxpTnpeY9R/lTyybFjTWILrm0uV2grFH0OJrRnLkbxuVxsucBLMeGYqZHfz
         3EmU4xs5TkIhEmgmGuZuhcDIA+16xbLDNrDYUf3n0IWvEH5+MIq1xmznGoETks2ZHSJF
         ISdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        fh=F4A7JQ0h6cwiRC4sfGp0bcr+H4NWhEjj4kXObPPCNxo=;
        b=OjjceecUUrRKUsBkcZt7deH7kxjQpnjAtRiXovewymM3UmT7qTJZG+QC8WTGpBryAk
         4iwwYmmby3Q9dWBPp2PezeyhyMA0IGUbQ7MUMEJODp/IZvQAIzv+xfdOYfogevkmNptb
         QCuZHEUE3/NBaic0RpP9vrC1X5+dE5JweaARdjrgYzERJojwtBtI8Ph976sMqVtAmehR
         IEj8fr4V+5P3cQTIPrT+zZBENrvJ1zKn2jiZCZuArS+S3WaI9oDhEplnupfGBzqMpzzs
         4xoIpxuBC8PH1wp5WX46dgtVaRRzfMWqESNXOVWHWCt4GqD2dJsAlg+s2t3BRCU79FJu
         gdJA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457965; x=1798062765; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        b=k9cmHPW8RfUMTvwSQnVmi3OokTTuXYzX+CaqURsGlKjYourqOTzMUCRUAisn23dumm
         9eJziqN/GIgoY5a3rOY6Y7Rvwk6lu2/E/DdyHesTAPy0abtC52eN1HdajDNwgW/Q2sK1
         9VCfJC8mKvVtUeqNEoQ7Jh+Op6RfOweWcPoc0rXGFEYt0MLcjHuuO/Sy9wsoEkO1nq9m
         YWmX7ctTYNQno63bkIqCwHkDkAlJG6yw7kG2DkabFsp5sUtyPcm+NBKdgXKffeByPSEi
         cEEpnV0FHURqu0lIdqLpLQPupb865qdz6nXzQc3d2vYC5/MkkUxQQDSLR2abxOkgDWqy
         xi+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457965; x=1798062765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mK9EbPJAacAyfGUtMRJfP1vQ2EXg+73Y8rXy8VWEPUU=;
        b=FSxAOGHxAymyjVm/LjwYd7Cubkl6pwA+wsy+zuFUJf8sOJ1GnxdR07jApw3txBz2mr
         rTvwHEHb29W5nhOFBxonJFF/0i+lDKmzuqGw8BDgnR1S/+cIYfMXDnmLE2BrVVNkWAA5
         r6RkXU0DnI8fy/znk7RiUrZNsWhYf8MGLZEc/SZVm8tXwLRfoAmg86r5HCR9cDZSD+OH
         HzDFq+2fgY59mGky7rQIAJbvomdHw2XUkdv0FHGxJ/BLwhM13L6wpFunq9B0SVn6iT0s
         hkgFo5SVnabe6u53Qn9Kv4xsNLti5b3DOjoy4ZJOrgRbzaJMJeb6eQT+sABtbK3HEB8F
         o+2w==
X-Forwarded-Encrypted: i=1; AL+hErGXBtMNovAL6f2iv7ygnGfQxBokKKPWjm8oIfiV8N7PeoI6eSow5m4WKozTAidbK5i7oak5qUeuQPzIT4QZA9c/@lists.infradead.org
X-Gm-Message-State: AB4q+uE4lxufu6PC6V8yGefG5MdE9ljclGXWgjEtOaaIEvk+KJ8+LII/
	WMSCNnbRpMidfmTY91K+UZg916oAgu6NRNxuVPXBst49jh2NkGmxKgLpSeiDGxTshWKjwXAhoaM
	F69ao6p+i4w5/bnEdKKzYYf/PH+iuv9A=
X-Gm-Gg: AZFdTZcoZTdt79u+Dyp6lpGUIVYHVI3gDFgseFBQAW7KVCWzL+aJg2t7dRCMLZqB0PA
	7ch+bVrlmVakKaXL/teiW9Xx+xQPUbHFHP0zw3+jG2nnw0bglPgoe85xgvUScWSRbayYCNY+Xn1
	oUabewpK/G88OKXz6n+7vxZp5KoxvVg/TSV98Q3sYTC6njQuL4MdC5/vgKEA8kduF8Cl4bpIniC
	zjGOyGrnB6OhlkmSKRmqY2tIwqDJGT/CcjiIxzl6EutKLBVwt11Xz3y4fJsH0p4T5hqv+c7D6Su
	JU1Au/b/MPcBNbKSXhQ8Q+d6lLIFKXQmChgx4ILeEUpCxFurEO4Xk4TWDghAiBGOMcA1jheMmzB
	rV7T+MZ7sNzrFEtdAgo7Q2EiK45M6jb+z8KxuwjOR+sHnU8siPjQuPcjwsUrnvv8rReTxyHwrIQ
	OzpnsyyGLt/puFBVJctJzOqGmTaSmJJjdIRmChnybnNjCxPtgcAu1Z8ESuEDxDRYG+TjsCZ0XzP
	A32b+Od
X-Received: by 2002:a2e:bea5:0:b0:3b0:1d6e:da45 with SMTP id
 38308e7fff4ca-3ba09a30241mr11028011fa.29.1797457965174; Wed, 16 Dec 2026
 13:52:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215232227.2415847-1-christophm30@gmail.com> <ayHZ6xRKswCgFldZ@ashevche-desk.local>
In-Reply-To: <ayHZ6xRKswCgFldZ@ashevche-desk.local>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:33 +0100
X-Gm-Features: Aa3M54rV2Kw0WoowG5C7nSv17lwxfblF_teN1StrgLatj8xAoX6ZR-AxAw1y35M
Message-ID: <CAHB2gtQqzKGZ_44mLNQLaKvLjJjnUO0bLt-mDeav__oyu4e9VA@mail.gmail.com>
Subject: Re: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_135247_988118_3DB645B6 
X-CRM114-Status: GOOD (  27.68  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 1:23=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 16, 2026 at 12:22:27AM +0100, Christoph M=C3=BCllner wrote:
> > On Intel LPSS, the DMA channels of the SPI controller come from idma64.
> > If both drivers are modules, spi-pxa2xx-platform may probe the controll=
er
> > before idma64 is loaded. As it requests the DMA channels only when it
> > probes, the controller then stays in PIO mode:
> >
> >   pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO
> >
> > This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
> > Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
> > idma64 about three seconds later from the root file system.
> >
> > In PIO mode the interrupt handler can't keep the Tx FIFO filled. On thi=
s
> > machine a loopback transfer takes about 4.5 us per byte at 5 MHz as wel=
l
> > as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. W=
ith
> > DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.
> >
> > The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
> > mode: it drops the end of a reply that is read with pauses or at less
> > than about 4 MHz.
>
> > intel-lpss has a soft dependency on idma64, but this has no effect if
> > intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
> > with an LPSS SPI controller are probably affected, too.
> >
> > Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it =
is
> > loaded first and gets added to the initramfs, too.
>
> Yeah, I saw something like this but on the platform with PCI enumerated S=
PI.
> So, what about moving these soft dependencies to the core module
> drivers/spi/spi-pxa2xx.c?

Makes sense. I moved the line to spi-pxa2xx.c and tested it on the
MateBook 16s: modules.softdep has "spi_pxa2xx_core pre: dw_dmac idma64",
dracut picks up both modules, idma64 probes before the SPI controller
and the "using PIO" message is gone.

I'll send a v2 with that.

Thanks,
Christoph

>
>
> --
> With Best Regards,
> Andy Shevchenko
>
>

