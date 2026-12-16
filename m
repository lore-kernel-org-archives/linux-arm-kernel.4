Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BB7606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=srDUXFoD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCNAkvX/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=; b=srDUXFoD5AXFrbnm48aYCIhv6+
	tlWktdq/Zt/YU7P/P1nsp4h9ob7qBlxuhacK4x6JGL++5m9puflhK++XQlcaTFl/yqtaF81lJmtHi
	mdINj1e7OImMMbAVmoxOrwHL/D871JPZ0AFsCQ7h0nJTNogGjy6IWg55KMcHHN2FgDbymkVgivyPE
	8K2K+GK9f8BWkGUSgQL02a8g/aysPZ07s44lzBac1RFenUyTLZJIkbL6BrVDU/EcKV7d3tq7M0ieY
	LbYzxrbkjYYAG8gETWiAh4AZCMlB3Vz8+Zw66x3i2+7/EqOUkoYMK/7QFVgAwjlVdpNM6PcyzZWv2
	rin5QJaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddWq-0000000C0nT-3xGT;
	Wed, 16 Dec 2026 01:10:00 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddWn-0000000C0mk-3w6u
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:09:59 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-923e570583cso10528596d6.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797383396; cv=none;
        d=google.com; s=arc-20260327;
        b=ZE5SXHAzwCQ0pCRFm680DmqTbc3gNpTvymKceI8ms9Xo14uBXivsE7s0Q3oi4JCsK/
         2jQzNcwjHy04yCCIesSvKqJnkz/ZzFVzQUpMxUSI9g9qIiitrXDXYfs2+g0po5hiF5LG
         yxFuxnnHi7YvyGVT/IgzP24askXKgJr9AZsDQs/eoVytYU9L+UMSNM/XxfMknyhRvOv2
         Y3kfLIsuxlkUSATVwJt+Tc78eCKeG0C9LLescnwIYkl/F/I8ScFxNV+O3I/0JfSIEU+/
         aTfhRIp6NaX7Ou2x6ahkox4JmOdxi/JSCvOs0WEhwFNgqDXCDbXxYF590o+1vAsxIUdH
         CbEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        fh=oobjPMYJDCg7EXzJ1fPq5kMJNXz0xtLQ9s0YqbKw09g=;
        b=qD6iU81wgnVVRTn6J9ECAB2A0uOwC3KAt7TGxH7m69FeSuJp+VNt/s0nB87qj2d0d8
         H7l76RsNUOPqPqYv4JXI+UVynTFT5wJF81vThBCdh7A0GvPZ/q2COIL0HOC6HEqBdTM0
         nhHxZZZlBqrp4IF99biHEOPw8fhCQ8Ynfn+BN0dFaJpayHZSlfR16NKZrvlFVtKn9NVM
         wpHtJkYIXIX0yeXgi+CVECqtNUa0PPuBQ/5eSeqGoonQv3TxdCXml4edvkfCm88xwRv/
         yyuioRmE/pWdYzeGSXJCGlZilHNoQ/wjwuWgRckdfCtygCithgB8N51fJ4GJA30twVHq
         yXTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383396; x=1797988196; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        b=BCNAkvX/2AEi9Bk2y64m/caqzmucFtdVQZvE4GrfchYD5p2PyCKFBL4Y3zbQm7ogjW
         U3AlIengx3ksy/z6pTgSDBryyqyJuDu7TCfQmsW2xt7gLZ0kpOTBfhQeDrQ4HnyUujMh
         l8PlDCHY5nPc21gJ2jebZArze4AifULZDG/To3zykmcFBwKL/KU+gcqB7ABxGpw7SqO5
         0FMdVk+DJiuAklEtR/95e4xdSgHB8cnu65shAOgmFh2UVAQZ+4tk3mMh0ExH/FXuAy9q
         N3/q7fSm/NgOzQmYdk6mzdnxkMwmoOWVAH+x8pS/3PJ3+nTk0a0NJMlkBfW//+iQqnGd
         fYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383396; x=1797988196;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        b=xxbeABAAUSeLYOg0+Bp8FhVP2/gFHEqdzd3WdTYJE3aS/6v1+OzpmJAEXaWZGk9hLN
         Wl/Mv8xoPZEW/DK0Ca8NR6DVy29Ti2TTskXxeEgoXNO5GOhI7Xbp+GrD3p7ZZdz9jmsD
         1Xm5bMp1vqYkD2uBV5rjr0LpddrZ+s6bCQ3H7q+hRrIKtFWOqq4kygT+Tiks15kgJLHc
         tv+bymJU+rnrpXn58i9+lEwg9BT8iKbVlNiA0Xk0IF13DMZ5VAQF0q1hNWYju3vCe9rd
         qifVBZAVsEn4gZOiLl3e8sdJ9zu8+3PtnPGdRKt7LJLKi3z8um76YZP2Y4y5aLYnhKOC
         pVHg==
X-Forwarded-Encrypted: i=1; AL+hErEK8mDmOjec+YoSLBITJYf+Fi8U/HIp/t/LoSZCU54P1ZRHRMcomKAF5fBxpy0vZGLA5Hs4ar6rxOcetLWgRbmM@lists.infradead.org
X-Gm-Message-State: AB4q+uF9ODUXhpgPwdUI6wsevFgEyZjCJtUecbozIlCHFkdJ95Iw/NzB
	Qgn0+s2W0eWx5LUz3eOcmOzNxi7k0yb7m4CWO6yYzNhQY6gRAksylQEQnsIYPLCzwyDx24OjSrK
	vc5JaTJ16ZEnrUGRn1Ms4FtzJdSGrzUQ=
X-Gm-Gg: AZFdTZfcZVTRk61Rmf04Y45U+uT6dEYijCwvMmg+H7i9CaS6V9RGVsuJL7E/9UK/lCd
	bKMyZbjG0UQCpJbJjrq9cT90e7AxwtcHNcs3eqPDvuyc3Hpf0ZZoAwAlbmb0CNybWlaSjvXVp8b
	7xUCk4+nBljPoRxw9URybA6K5fpWXp0Su5J9xppODfAmpZstvzLu7SYQfqy1cJ6oCSsdr8thZ6u
	wu7+6Pww/OAb2aZnoUuLinSzgLjoDrxhAWEt8KuVTExHGYTzTe74DDNI+EjT1xpm0oO/r1gEy1J
	8eLPFej/572hxC7yzqOVX2amioccR/OtUD3RpxTSDht4elI4cAC+pLyNEPFjUzy+v0NEu65YHUM
	qLJF36Wsf7aeZQGpkZVhPFVEpSQJ6xPNUs3SZLiGdE1eu+F7dPp2YccbR2NgJcOTUKB+BBj+AXU
	tEu7n3Qizr8bwd
X-Received: by 2002:a05:6214:4508:b0:923:dc33:3ed8 with SMTP id
 6a1803df08f44-92435852f01mr18567716d6.14.1797383396197; Tue, 15 Dec 2026
 17:09:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <willemb.16d57a3650fc6@google.com>
 <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com> <willemb.35888e0882403@google.com>
In-Reply-To: <willemb.35888e0882403@google.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Wed, 16 Dec 2026 02:09:44 +0100
X-Gm-Features: Aa3M54octp1X_ytXrmdu7E5P5OrhO4DMk3CBV-Nlv5qdis0AXn7dTlUnpOm95hE
Message-ID: <CA+_ehUyZHciabO9sSccPAw0Bo1PqBgKH5Wskbi-K2szPsbS0YA@mail.gmail.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_170958_033934_32906040 
X-CRM114-Status: GOOD (  59.39  )
X-Spam-Score: -2.1 (--)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,WEIRD_QUOTING
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno mer 16 dic 2026 alle ore 01:36 Willem de Bruijn
<willemb@google.com> ha scritto:
>
> Christian Marangi wrote:
> > On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> > > Christian Marangi wrote:
> > > > This small series adds calibration support for Airoha AN7581 and
> > > > AN7583 integrated PHYs.
> > > >
> > > > The calibration logic is quite big so I decided to split
> > > > the driver from the mediatek one to keep things organized.
> > > >
> > > > Minor change were needed and just additional symbol to use what
> > > > is common between mediatek and airoha PHYs.
> > > >
> > > > I followed the naming pattern of mtk by calling the new source
> > > > airoha-ge-soc and related config.
> > > >
> > > > The calibration use lots of static table and software calibration
> > > > at runtime instead of using efuse to calibrate.
> > > >
> > > > There is one pecularity where some register and calibration needs
> > > > to be done on port0 first and then with the related port.
> > > >
> > > > This is O.K. as port0 presence is mandatory for the functionality
> > > > of the integrated switch and it's assumed to be always present
> > > > on the MDIO bus.
> > > >
> > > > MAINTAINERS is updated to reflect the changed code.
> > > >
> > > > (this was tested from a long time and also verified by Airoha for
> > > > correct order of calibration)
> > > >
> > > > Changes v7:
> > > > - Readd missing patch for __mtk_tr_write
> > > > - Better handle EEE
> > > > - Better handle master-slave config
> > > > - Better handle locking on trasformer selection
> > > >
> > > > Changes v6:
> > > > - Fix deadlock with phy_package
> > > > - Lock the bus when using the MMD package OPs
> > > > - Better clear and handle cross PHY register
> > > > - Fix non negative offset in calib table
> > > > - Add imply for Airoha SoC DSA driver
> > > > - Fix wrong documentation description for function
> > > >
> > > > Changes v5:
> > > > - Add review tag
> > > > - Add additional helper for phy package
> > > > - Use __phy_package helper instead of phydev_p0
> > > > - Better use lock and unlock for phy package
> > > > - Configure base address for the phy package
> > > >
> > > > Changes v4:
> > > > - Fix typo in Kconfig
> > > > - Prevent out-of-bounds for zcal_ctrl
> > > > - Protect concurrent rext_sw_calib_done
> > > > - Validate port 0 presence for calibration
> > > > - Correctly set shared local variable
> > > > - Use phy_package_init_once for shared tables
> > > > - Better handle early exit restore
> > > > - Better handle phy_select_page
> > > >
> > > > Changes v3:
> > > > - Address comments from sashiko bot
> > > > - Apply review and suggested changes from Airoha
> > > > - Rebase on top of net-next
> > > >
> > > > Changes v2:
> > > > - Split header register patch from cal_cycle part
> > > > - Fix missing EXPORT_SYMBOL_GPL
> > > >
> > > > Christian Marangi (7):
> > > >   net: phy: mediatek: export __mtk_tr_write
> > > >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> > > >     header
> > > >   net: phy: add additional helper for PHY package
> > > >   net: phy: mediatek: split Airoha code to dedicated source
> > > >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> > > >   net: phy: mediatek: add calibration logic for AN7581
> > > >   net: phy: mediatek: add calibration logic for AN7583
> > > >
> > > >  MAINTAINERS                              |    9 +
> > > >  drivers/net/dsa/Kconfig                  |    1 +
> > > >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> > > >  drivers/net/phy/mediatek/Makefile        |    1 +
> > > >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> > > >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> > > >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> > > >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> > > >  drivers/net/phy/mediatek/mtk.h           |   16 +
> > > >  drivers/net/phy/phy_package.c            |   59 +
> > > >  drivers/net/phy/phylib.h                 |   78 +
> > > >  11 files changed, 2686 insertions(+), 531 deletions(-)
> > > >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> > > >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > > >
> > > > --
> > > > 2.55.0
> > > >
> > >
> > > Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> > > drivers/net/phy/phy_package.c (missing return value descriptions), which
> > > failed the kdoc and contest gate checks, and repost as v8.
> > >
> >
> > Ok but it's getting quite annoying to post revision... sashiko signal a
> > single medium problem... fix it and they magically become 14... and on
> > other series you post patch, they are ok... then after 5 days magically
> > "cross-review" and you have even more problems and you also have those
> > review embargoed (for not a specific reason since the embargo is to prevent
> > user from spamming net mailing list and wait for the 24h wait time, so you
> > have to wait even more days to check what the bot imagined as an issue...)
> >
> > This is personally not working out at all.
>
> Sashiko is a bit non-deterministic in this way.
>
> The cross review is the important one and cross review generally weeds
> out false positives.
>
> It's not perfect and sorry if you're hitting a particularly bad cycle.
> Haven't checked that. When that happens speak up. In the end a human
> reviews and can overrule Sashiko.
>

Yes it's a bit confusing since i normally checked with sahiko but netdev use
the different link https://netdev-ai.bots.linux.dev/sashiko/#/

One pattern that I see is that "the speak up" part most of the time
doesn't work.
And I totally understand that with the influx of patch, it's almost
impossible to
catch up and the bar is at least that the patch have the green icon on the
review bot.

You can also understand that, because of this, developer are taking the habit
of fixing stuff reported by bot to reach the green flag even if the issue won't
ever happen. And this loop increase patch, reviewers have to catch up and
things keeps growing...

Honestly speaking given the situation, the embargo thing is causing more
problems than what it was intended to fix.

If I got the idea of the 24h embargo initially, it was to prevent user
from spamming
patches if they weren't aware of the 24h wait on netdev.

This was correct at the start of sashiko (but even there it didn't
make much sense)
but now with the cross review, the embargo gets enforced even with patch that
were sent 3-4-5 days before. Just because it takes time for the
cross-review to run.

My take is that similar to other subsystem, I would just lift the embargo and
selectively ""instruct"" anyone that spam patches...

The bot already have some check with patch with fixes tag that doesn't correctly
describe the problem. Can't we use these automated message with user that
spam email.

Removing the embargo would at least reduce the development time in the 24h
time frame.

The developer will still fix the patch as soon as the embargo end and
most of the time
the patch will be sent with a new revision in a matter of hours.

Or at least remove any embargo for cross-review.

> > > Also, you have 22 outstanding patches on net-next, above the limit of 15.
> > >
> >
> > I'm greatly confused on this now. Considering the patch gets flagged as
> > changes requested when sashiko found the minimal error, I'm not sure where
> > the 22 outstanding patch are. To my count it's really 3 pending (actually 0
> > due to cross-review) on net and they are some fix to phylink.
> >
> > Also "above the limit of 15. Did something change and now the 15 patch
> > limit transitioned to "from each series" to "globally for each email?"
> >
> > Last time I checked the rule it was 15 patch max for series...
> > Would really appreciate if you can clarify this to me...
>
> 15 patch per series and 15 patches per tree.
>
> https://docs.kernel.org/process/maintainer-netdev.html#limit-patches-outstanding-on-mailing-list
>
> Against net-next you also have the 15 patch series
> "net: pcs: Introduce support for fwnode PCS"
>
> https://patchwork.kernel.org/project/netdevbpf/list/?submitter=172773
>

This was introduced this year and I wasn't aware... Sorry for any mess.
But my comment on this is that it sounds problematic to me for single
developer. In case where a major feature is added, and no review are
done due to the complexity of it, it would effectively stall any other minor
development of it. Seems very limiting, not talking about the fact that
it really limit community developer... A company can totally bypass this
rule by just pushing the patch from a different employee.

My personal take but last year changes to netdev development system
really seems like they are favoring company more and more and completely
destroying community submission. Eventually developer gives up and
only company gets stuff merged as they are paid and they have unlimited
money to leverage AI to autofix stuff. Very very sad situation...

