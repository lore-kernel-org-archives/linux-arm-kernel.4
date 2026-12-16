Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14996606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vuKpATz2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgfeQU4x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=; b=vuKpATz2D1SwJ9
	FmQztjMuURs6iSeJ0eVVdUecpzcJyBQrXBnFfXU4JQuKMNjQ/QI6cjn9B699Vhqoy74h77dl3RbOS
	N02B5nUSsnUjbXiKWksI/nZidpJmDl884mDS/DRZE8FThLhYlAsh34D7oJOM+O9Y7/i30MpssPFWM
	CD4mK8HSAJrgbIRFMY4pOIiMZ0MICMRJ2SjAwPNtY9CCptst6pQPA43GaXz4/cMZzYHePuBkMERPl
	mwN23z5kTl1jnA+5H/YPPJrkJ1zAR085sNVHrJUMS2aL02sy4OpjHkg3CYWe6zd6N9uSz9GNCpQJI
	Fesk1e6hCFi9Gy/7bqcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSH-0000000EGaF-1ksf;
	Wed, 16 Dec 2026 16:02:13 +0000
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrRr-0000000EGWg-27jt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:01:59 +0000
Received: by mail-vk1-xa34.google.com with SMTP id 71dfb90a1353d-5f0394b923aso1214603e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:01:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436906; cv=none;
        d=google.com; s=arc-20260327;
        b=AAGrqF9gJTvfWJjpFTc0BSa6Ka7ij+cG/YAdQ4VeKVkOiu28PNV8xziDGVeid3uFin
         2rW5d9quef9289OZbtuX2PaMMVmIKkdUdfZI/4eoRGialZnlPvLdhSYgcOb8SpEA54IB
         NOag7UM3wBLfYzQLpBeiOVDTR8bstyaW72f8WUq1BFXF5eLuAslFRhThkmvRsOlG+exX
         hmh84F4aHScY4UiN+dWJTxGHDygzxOMsFHp8yEg/pe0Mmt1iF/xCIz8zWSRffaxzyech
         no5ucnaeF4R/BmzOXU9u3mIT++rbFq6VhFizBQN48VC0G1Gy5NjUdaN8Yh64E4wSFTpm
         IaHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        fh=njWH7teHrsMXaCzgEuwGHIA23Eb58j39PcDLTYtfS7U=;
        b=hWEf4eW0OL2U33AXcGs6EiKXP0Gyu67FWH1gJqU2yxiaFjDpEUbKEk5CLu06SRrT0u
         4NUT/OZwwTH8SrVS5CV6CmQV4u40bEML+oEO6vspQngsPrjBn/JwpjWWU6LfC5EEFDCu
         5+aB2T+Ir4e9eGWCAeBBui+QiB/8JXpC3PuKIGtH3eImfoja0G7Eau4pBAIq4kQu5TZ1
         Q6nLSimVGLcvS7AgQ0zo1Z9dITYlLpKBrneaCdrMJgIYYm4w86OZnD0HmGhG8BBndpKF
         uygXntc01i3ArxsYbiu4UzbMc4/htlvPchpTishoqb1nra4GS7RnXzy9DSmtEVw409HR
         5DIQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436906; x=1798041706; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=mgfeQU4xk9EZQx7tXJWMGyqGsv8qLlPIApgVnprEneEL/4ysf9yi+oZuDCF3xPEwZq
         topQLbd94KB4C3yBEkjW7bajYARyTaIwWqSY0EADynw8pUUXZtuoEsFQe1qPlZ0kbQvg
         TlAV6Pa7WbQFM0m9UwbwCiwcsKx3AZovDsazWyMkhb/jUACPZBZo3SQ+4o1aHpqH5b6K
         cNcmwHlYeZYZm1nW+gK1+LCO/vNN7N1cWRTwjQfv4xwxodu2gq10JQuZVxfKe6miB6Fz
         Hr74G9KaMWCLjZD28kdMJnh7R5zUGpbP9eVx/lN81MFgMNCMTuJLHde+QxvI5DIHhFsQ
         CMGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436906; x=1798041706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=MPIMifH8L7/pv4ZCCApDDovriAql8QNabEEpS8S2HubK9UDgzCKAXTBU++LlYL0e+F
         /87Zx/jboTDkIXvxAbl0oOqlfBj4nXPc2y97qN7uxa1FXTsiV+9q18DWv9oVyt+pztP+
         /Y0zKoYP61EfOdAffWH7BXVvS1bgpoJWMC6oF0eJxZURBi7m6WralqWSTD4Hdk14371w
         /1WTFCJNQGAShKSO2XQUgqrVqvsAbDnGik36nsYOOg1rqQSMmD5fDhkXFbZYtTVKyS4Y
         VWR0EF6QvkrzHIBiQNGH/UV8qprZFDMLc1sbnKbe547+ZveSXVH3TEHQq1/UyEWwav+Y
         SR7Q==
X-Forwarded-Encrypted: i=1; AL+hErF9XbhBe6dU7pALPtGAj/N9DXnja7CYOD7ovlju+kq/tmMSPJFXeGnPjltmfof4lglwYS7AP8iKRbkR/jC8TpPR@lists.infradead.org
X-Gm-Message-State: AB4q+uGpYHRnh7bt9xzbcSPOv/4hVpN/L/ogzmc6/NueFy7a+iT6WT9R
	ij3vaJzurol7FrA6ZvSWgQDso+hgaonQn/EUR4ZjTdlxlDfbzI6F058n7WlnWSi3BOulFTJfhrC
	oC0mylJnOaniOBhrylVRkW+i8oV7OAWU=
X-Gm-Gg: AZFdTZfWe6+wbkt2+o5l+Tklx+kMJAWHJlzWwIEKgrfbFPqN9glNBuHVydltM6Om9yh
	PQSEdSt1EAeLpplj3wL2vQDtC+Us8Lk9LbO/ON9KdXqDODg3QOFmApDmWTUgYWtrCYS6k0GMgDK
	/GGF4Pz33ujzpScV1Nbw7A1DBPb223PlFJjlwBl8IPLN0WSqn6CNLziy5svt7dK5diqsQpZdOGm
	oOaTeVdJTCyA8jeQctzFvs9IViEKOubKaToBa41moIYwtaKaB+dhEL3V/Fun89HkbX5NOugYj/8
	vjbWOxz49k513D8umuxwalsSrxenH8xS3jc1bt/32R7l++smj/jUX53spw3Eoy3wkybB0XpL223
	ODAnotP0uejXL6XBA6i6m01uik+XGOVQjByRTmvwbeuoT/juFhnZrI/nsNUKOPgKGD4UClXS2aR
	/DpAH3DR31lZjTdzPo0S6fh1m+f9EYoPaXOM/kgJH2mULnCp11Dve9ck7Xi8F59vf+BB0nCSZ+q
	6wB9Fo5dQknivZ55PmRYk0R5HfWDMbCz4x7YGTBWf1I7vvH9KiA
X-Received: by 2002:ac5:c76e:0:b0:5f0:2897:6e96 with SMTP id
 71dfb90a1353d-5f1ab6ad8b0mr1690982e0c.19.1797436904647; Wed, 16 Dec 2026
 08:01:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
In-Reply-To: <2026121609-stinging-audio-9594@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:01:33 -0700
X-Gm-Features: Aa3M54qq5IDsMjV5-nj5Mez5-tct7hG5Y5C8uskmpAssi16BHCmswyltIa5GpGs
Message-ID: <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_080158_524380_459B042D 
X-CRM114-Status: GOOD (  26.74  )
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

On Wed, Dec 16, 2026 at 5:52=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 10:45:43AM +0200, Andy Shevchenko wrote:
> > On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > > This series combines eight previously posted 8250 submissions and
> > > applies directly to tty-next.
> > >
> > > Patches 1-5 prevent a reused port from calling the previous driver's
> > > divisor or RX trigger handlers and fix baud rate changes on busy
> > > DesignWare UARTs.
> > >
> > > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > > account for dropped input and fall back to PIO if DMA setup fails.
> > >
> > > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > > current DMA block, including when the transmit buffer wraps.
> > >
> > > Patch 11 accounts for completed transfers and stops DMA callbacks
> > > from restarting a closing port. Patch 12 lets serial core shut down
> > > OMAP ports on removal so shutdown cannot race the first open.
> > >
> > > Patches 13-15 keep software RS-485 direction changes in sync with
> > > the transmitter across timer expiry, DMA flushes and live changes
> > > to the port configuration.
> > >
> > > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > > post-send delay and releases the transmit runtime PM reference.
> >
> > It's already like 20 versions of this series and still counting...
> > You need to do something on your side to make sure one of them is
> > kinda stable. Before doing that there is no sense even look into
> > them.
> >
> > FWIW, last 5+ version of the series I just dropped from my mailbox
> > without even looking into them (and yes, I was right to expect more
> > to come).
>
> Yeah, frankly I'm just ignoring these as it seems like nothing is being
> tested locally and they are using us for a CI service for some reason.

I have been testing with local sashiko runs as well, but it doesn't
seem to always match up well with the public version running on the
list, that could be due to different model configurations though.

> Perhaps a LLM gone rogue?

You asked me to combine many of the patches into a single series which
seems to have made the sashiko bot more prone to picking up additional
pre-existing issues in surrounding code. I had kept patches split up before
to narrow the scope of the issues sashiko picks up.

There also seems to have been some change recently which greatly
increased the amount of issues sashiko seems to flag in general so
patches that weren't previously getting flagged all of a sudden started
getting flagged with new issues.

>
> {sigh}
>
> greg k-h

