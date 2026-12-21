Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72588606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jTt9giGt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5cdren8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=; b=jTt9giGt5MBmc/
	AxDC8zgQVTd/qPfM0ra5lyFDyDOHlyykcg+UUTD6XDvLzs6BKv/kMgoOC6NHCth3KWSNfex+r05Kr
	CFOaciqh47y+LibJ2fqNtdzWEDP+BQojlSBrE+STCaE3J269ws2rI9BdwJgCaFeXl6bbz5EIk5hxg
	VemEZ1b1zb5yRpYImNMA9T10yEcEZYpNsH89eimNeMlCpX7oMisnYHVpucMioeorMHbrzgRzWtm/N
	I6qbx2FhB7ZxSV0m9d7/4kQQ3naOHPyxb6neyATb1XeFOKwbrNhGtX4DG+qMQ5Nwk/zYSrgZUix8H
	mVwsmcJmKdBbXBapGNxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZlq-00000007cgL-0fZK;
	Mon, 21 Dec 2026 09:33:31 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZlk-00000007cdD-2eSp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:33:26 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-92472350cfcso1792236d6.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:33:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845603; cv=none;
        d=google.com; s=arc-20260327;
        b=LL8jQojtyMpRu8BlKLVlB7AANBDr47RvaAA8egqrpmic+yBxZzePHfRk/rGPqgGsqs
         /PiCK68xb8ZVRWVxaan6wPnhKUqGH4w1h3Mft7lgTvgj/scwx6W/8OPwEHvtLDUuo6R/
         /R9jPUFNpq2wC1zKLEgXN6U6GXbkczixnP2j83n3QugnH4tP9H6mjx0NaRtwcucr1qGt
         EV5Yzxmyz/i3mosWHfFSkPCAh6tj3/dbJVYVzspMgkPHLfIkM2EOKW6jG8U6vRGMNavx
         9sX0B92yWHkncIKnbpaDKsoN6jps2Th0kLJ+Pe+G+GVkLHl/Nh6Sz8teWa9eYMTXOPeA
         drXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        fh=lE50jQli+ZfbLWy8RlA1W5tLUKwdr+3hytvbexIFYp8=;
        b=rC/R80zpwsuCOFjzoC1GfrSuQuoGKmc2FP2rio1IxGkO0zF3WHFCiZazDIzqL7Vr/C
         OnymMRPt5+GGZqaNk44tPatCoZwM5JZ58R44XkAhsTGNqPZ2w3WDnS9zaHbtuOE5pI3G
         P1nUI2I+xuCjsX1xPptDfaNAFMwHZdKmkuzpfCpI5U5Om8qxZshWrxaUYrN2CV5vIr4M
         e+O0JaFkONhq88KXj3p5ad26/RDzn7O9boNUoFf/ms9bmS0zUTuehTfkg50SRV61WLmi
         cqD44/U2s+Uc/BzuZeCviryGxQZhZuvF07d6YHgULc8Ht1Mhhy5ObG4BxEyt5NFRImYX
         jAXA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845603; x=1798450403; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=c5cdren8p7wvvZfnZoogyDtBjlxiL14GPIXbOK/zrzxnaIu2vqdulp+fn0f52i5mXA
         fT35t72q/STbugTswEdXEwtlq6rI7ObBxrMhgJbM+pcbgKHjL3iLhTOz4GnVIKV88BXw
         UzWywmspa1qF/ttM016hcVowZHDaorHyitF8sI0v0HOfK9t7QDUJ7DJwhx7leJk9deh7
         AlJGcp1JZigDo0EKfCwy5N5QIKSS0TyRl1AX4EEzsDWrw8T430+mV9ujxzT5YZZ24otS
         kaC1NFrXT+ihn5ZTq6+agk8SwFRXQ3Z+Wv2eclMDBWvbDgKZswJJGH9MOSvjUXZWpFo7
         YNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845603; x=1798450403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=xubNdeqHgJAU2Dhnu7HxJVevegO857i9UDcu9hUvH27G2SNzQ9F4gqb3MhoKwrexSI
         Jk51ViI6uJiPDmGdyTARKa9aEBhuEK7q0Lbgr9DV1IMaMJx4nvRY2VM4pLO7ocEpp3fg
         CYneFvS+2OQzcVZWjnY5QY7qOiY/a0p14/0R53mbjY7g4B3cNhpWJjNETeyCQe4GGK0c
         1URqwRbgD+88XcygnUBx+1UQr3g7KsY0Hwbk8M/DMvPrEnfT+kGVYUoPGUzjCeqNShVv
         DJC9jK7M+fiA8QDwWgA/vSnLeo8zC2bdOcea5/DfHtl2ADqOYmeASQ9Yq+kqiRC/B5Uq
         j9pg==
X-Forwarded-Encrypted: i=1; AL+hErHxtOBz+Rx315CfJdzKUpGKmlGtXwpW751DqvhGaL+0GMIuO3vBOzod5dE+qPxVCiatEdLSTRg7U+Hg46z1kKvl@lists.infradead.org
X-Gm-Message-State: AB4q+uHiicIftRfGn0GynHRuwS1yiefUhHrBHNKiwy1f0sGWGxpa8eeR
	lOqm9d8zbSLX2+ekOs9rK8Pe46byd9KlD/MaN4Sma37AipHWRYfsOxD40rO9ZFy3oljf9hocnHJ
	OmR+IYziWlR5Vuk8n3uzYgTUaHfcAFiY=
X-Gm-Gg: AZFdTZdzJ3hkl4JpooHE/aqew6FjtqAusXUOQ9ovrN7XlG6G0O0q3DkJl+JBs8TnqSc
	wWVQMeRg3Z7m5lDyUxCh5M6cebt1lm5yddoNd9eCJVsecAL/MK3D7QW50hyfTIxHFp+NxtJPU5L
	IOMaKnKqsJDqReUQuCeUv7Q+KGeB3hxc+GmLwgzNV6usOXuEB4Qg7LVIfecCnk7e7X8f/m3Seb5
	E6iecegTmPZ+es1dM/uFPCfTY3ZQLgHbd3SiB+xdLbJ28K//0FGQ0ecGAD0NdBTzZtlYJZEOi29
	An7MMvgEvVfZ6mD0vwXo58XvdOkO00tITKReEyLmB6jrRnvm3cZ9QpOFbFmxmoVIjRJwQ90CJj0
	QQZr26F078fPtfvgdk2LNpb2QH5XKOb99z3/fs3z94WSbK/cqvhLxfxCWqA==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr168967026d6.3.1797845602871; Mon, 21 Dec 2026
 01:33:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
In-Reply-To: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 15:03:11 +0530
X-Gm-Features: Aa3M54pQEfijeNaUlKu3dLP4VCwb_CktQPRfnufTFpvTrMftnKgQbWO7ODa2lKY
Message-ID: <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_013324_685629_2EBF78F7 
X-CRM114-Status: GOOD (  27.88  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.

Thanks for pointing this out. I overstated the hardware difference
in v1. Amlogic's 5.4 SC2 clock header [1] omits CLKCTRL_DEMOD_CLK_CTRL,
which the S4 header [2] defines at 0x200. That doesn't establish that
the register is absent in silicon.

My concern was that the S4 demodulator core and external ADC clocks
both access that offset. I tested SC2 with those clocks omitted, so
the boot test doesn't tell us whether the full S4 table is safe to use.

The PLL already uses the S4 data, so I can drop the extra driver match
and use an S4 fallback there. For the peripheral controller I'll wait
for Jian's input before posting a revision.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.h
[2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/s4.h#91

Thanks,
Mayank

On Sun, Dec 20, 2026 at 8:10=E2=80=AFPM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127=
.gmail.com@kernel.org> wrote:
>
> > The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> > Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> > (0x200). Both the demodulator core and the external ADC clock use
> > this register on S4.
> >
> > Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> > clock table omits both clock paths and the demodulator bus gate while
> > preserving the IDs of the remaining clocks.
> >
> > These two patches apply independently of the other SC2 series.
> >
> > Testing: Booted next-20261217 with the combined SC2 and thermal patches
> > on a Jio JMSC200A (S905X4) into Debian 13.
> > eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> > list contained neither demodulator nor ADC external clocks.
> >
> > Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> > builds, hardware tests and drafting these notes.
>
> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.
>
> Jian, could you comment on this please ?
>
> >
> > ---
> > Mayank Raut (2):
> >       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock co=
ntrollers
> >       clk: meson: s4: Add SC2 support
> >
> >  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
> >  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
> >  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++=
++++++++
> >  drivers/clk/meson/s4-pll.c                         |   4 +
> >  4 files changed, 253 insertions(+), 2 deletions(-)
> > ---
> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> > change-id: 20261219-sc2-clk-c3c16df667f7
> >
> > Best regards,
> > --
> > Mayank Raut <msingh2127@gmail.com>
> >
> >
> >
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic
>
> --
> Jerome

