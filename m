Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42F3606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 02:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TXczK0dz;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q31nqPoP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EchNxxXO/a22uKFWkk73r8VmIvDBfrA36HdcorV3UPE=; b=TXczK0dzVqMg0xJzP9tWkslHT9
	tIs5GQN2RGBFKUOga1pwRu/MndLEbJvdfC2f+cGV9YAUvXrIB5KMgjLWRkmAI2wkiCJyaRSoSLaZP
	lPGZ1KxfoLtRCC5lCF66WUjHm3FqMafZNS6boskpHTHVazcGsTLSnpfxRnccOJ2FtiI/y09mV8HAW
	D4+0MsMjC/Iw2hmsspaw+CJDql9wN9XAUmLuB1FmuqjkgaPMxdxv/gVYbPpfxJJQeEe2es9GHDKb3
	m0mPZ6Yzfa8QDL4JKikrn3/pykH7hvaWlCRCplxnBPdXYY2ZStYG9ainm2y/G8sFxyh+uGWnbFA2a
	Z7rdc4rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeht-0000000C5sf-2Pl0;
	Wed, 16 Dec 2026 02:25:29 +0000
Received: from mail-qk1-x747.google.com ([2607:f8b0:4864:20::747])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdehr-0000000C5rr-0AOS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 02:25:28 +0000
Received: by mail-qk1-x747.google.com with SMTP id af79cd13be357-949b0d322fbso225412485a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 18:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797387925; x=1797992725; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EchNxxXO/a22uKFWkk73r8VmIvDBfrA36HdcorV3UPE=;
        b=Q31nqPoPfhqpMqyIhOqQ8cghDG+Kzu4T/UEoaNKHoXYQRR17WPcjxqMVpPDBC2aTcw
         ygVl0Y3qxzN+kTv02mO5/svyZUvBZ7PHl8uBReoNevYDdqC5op+LAAu5sjpyhF3wZlGv
         exPP60oEubmTnl0H9+0e1faIRJKsRALT8MKQVnbiFRtrOSSBfIbjJd+bwBbpHu80Fopg
         CgDErS8A5E9GzggkiJ6sjdYAFWaLzp8CpbNW33VPybFC0RX+/RWg4vaNNN5rWyJhNKao
         HryvLU+ySYG4yOhn6JCQTw7WgAEgKsqqjGaOeylXJMHmFkCEvQlBVzrUljls/oKrpkCf
         DdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387925; x=1797992725;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EchNxxXO/a22uKFWkk73r8VmIvDBfrA36HdcorV3UPE=;
        b=f6KubM0fdRHJ0ILXG1XM2U9UbAKCg7oi6kaM+FAxTOeguFsiCaYaO6dqMyhKelHqFQ
         f9ZUvUwdKyOSQyETgWJRitvPsJDM0e/jMucSUvidOlQ+VCtD31nSEKlkPCIAkB44KEdb
         ftRcyrxm0rMnJi6N3RyAWbFiBnxidxolwFAnxnt+Dwcg9VMMjD1e31RU8dY6r8YREUkm
         m+IDFKxMv9vxoMkaCJqpW63LGjQGcEj4mFhW+zZrnDQMDmBqEaDvmQSX/5Tifde75l5F
         8BzK3LntrnDPiw6slInjJ1mhW3WSPIrbb9Bje472HWP3oelyIWupazCRNzzp+cslia3F
         sxNg==
X-Forwarded-Encrypted: i=1; AL+hErGNFGDm7n/EmcTYRYOfHGXj9i0VtZHhjLLUkMh7+YO3AUgA8wh7aXgZWID1GMrv/tW/W1RfgxOOf0Ui/Yqx3M+l@lists.infradead.org
X-Gm-Message-State: AB4q+uGz+gF/qmVjoTem9z/zBBKlXbU98OLiheRMEB62aPzPeGmwirbz
	ntyCY1IuoTghBlkN6DbR5d2LzYQq8+QXPpRwGoydFSg1LXx+tDMSjc/sB6+ayYfqCzGdq8LY419
	a+ANryXgl7A==
X-Received: from qkbbp37.prod.google.com ([2002:a05:620a:45a5:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:408e:b0:94b:880:1cb3
 with SMTP id af79cd13be357-94d80910037mr117789685a.46.1797387924463; Tue, 15
 Dec 2026 18:25:24 -0800 (PST)
Date: Tue, 15 Dec 2026 21:25:23 -0500
In-Reply-To: <CA+_ehUyZHciabO9sSccPAw0Bo1PqBgKH5Wskbi-K2szPsbS0YA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <willemb.16d57a3650fc6@google.com>
 <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com> <willemb.35888e0882403@google.com>
 <CA+_ehUyZHciabO9sSccPAw0Bo1PqBgKH5Wskbi-K2szPsbS0YA@mail.gmail.com>
Message-ID: <willemb.32cb336ca2b9b@google.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>, Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_182527_094350_C5A64731 
X-CRM114-Status: GOOD (  56.21  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL,WEIRD_QUOTING
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Christian Marangi (Ansuel) wrote:
> Il giorno mer 16 dic 2026 alle ore 01:36 Willem de Bruijn
> <willemb@google.com> ha scritto:
> >
> > Christian Marangi wrote:
> > > On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> > > > Christian Marangi wrote:
> > > > > This small series adds calibration support for Airoha AN7581 and
> > > > > AN7583 integrated PHYs.
> > > > >
> > > > > The calibration logic is quite big so I decided to split
> > > > > the driver from the mediatek one to keep things organized.
> > > > >
> > > > > Minor change were needed and just additional symbol to use what
> > > > > is common between mediatek and airoha PHYs.
> > > > >
> > > > > I followed the naming pattern of mtk by calling the new source
> > > > > airoha-ge-soc and related config.
> > > > >
> > > > > The calibration use lots of static table and software calibration
> > > > > at runtime instead of using efuse to calibrate.
> > > > >
> > > > > There is one pecularity where some register and calibration needs
> > > > > to be done on port0 first and then with the related port.
> > > > >
> > > > > This is O.K. as port0 presence is mandatory for the functionality
> > > > > of the integrated switch and it's assumed to be always present
> > > > > on the MDIO bus.
> > > > >
> > > > > MAINTAINERS is updated to reflect the changed code.
> > > > >
> > > > > (this was tested from a long time and also verified by Airoha for
> > > > > correct order of calibration)
> > > > >
> > > > > Changes v7:
> > > > > - Readd missing patch for __mtk_tr_write
> > > > > - Better handle EEE
> > > > > - Better handle master-slave config
> > > > > - Better handle locking on trasformer selection
> > > > >
> > > > > Changes v6:
> > > > > - Fix deadlock with phy_package
> > > > > - Lock the bus when using the MMD package OPs
> > > > > - Better clear and handle cross PHY register
> > > > > - Fix non negative offset in calib table
> > > > > - Add imply for Airoha SoC DSA driver
> > > > > - Fix wrong documentation description for function
> > > > >
> > > > > Changes v5:
> > > > > - Add review tag
> > > > > - Add additional helper for phy package
> > > > > - Use __phy_package helper instead of phydev_p0
> > > > > - Better use lock and unlock for phy package
> > > > > - Configure base address for the phy package
> > > > >
> > > > > Changes v4:
> > > > > - Fix typo in Kconfig
> > > > > - Prevent out-of-bounds for zcal_ctrl
> > > > > - Protect concurrent rext_sw_calib_done
> > > > > - Validate port 0 presence for calibration
> > > > > - Correctly set shared local variable
> > > > > - Use phy_package_init_once for shared tables
> > > > > - Better handle early exit restore
> > > > > - Better handle phy_select_page
> > > > >
> > > > > Changes v3:
> > > > > - Address comments from sashiko bot
> > > > > - Apply review and suggested changes from Airoha
> > > > > - Rebase on top of net-next
> > > > >
> > > > > Changes v2:
> > > > > - Split header register patch from cal_cycle part
> > > > > - Fix missing EXPORT_SYMBOL_GPL
> > > > >
> > > > > Christian Marangi (7):
> > > > >   net: phy: mediatek: export __mtk_tr_write
> > > > >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> > > > >     header
> > > > >   net: phy: add additional helper for PHY package
> > > > >   net: phy: mediatek: split Airoha code to dedicated source
> > > > >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> > > > >   net: phy: mediatek: add calibration logic for AN7581
> > > > >   net: phy: mediatek: add calibration logic for AN7583
> > > > >
> > > > >  MAINTAINERS                              |    9 +
> > > > >  drivers/net/dsa/Kconfig                  |    1 +
> > > > >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> > > > >  drivers/net/phy/mediatek/Makefile        |    1 +
> > > > >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> > > > >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> > > > >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> > > > >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> > > > >  drivers/net/phy/mediatek/mtk.h           |   16 +
> > > > >  drivers/net/phy/phy_package.c            |   59 +
> > > > >  drivers/net/phy/phylib.h                 |   78 +
> > > > >  11 files changed, 2686 insertions(+), 531 deletions(-)
> > > > >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> > > > >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > > > >
> > > > > --
> > > > > 2.55.0
> > > > >
> > > >
> > > > Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> > > > drivers/net/phy/phy_package.c (missing return value descriptions), which
> > > > failed the kdoc and contest gate checks, and repost as v8.
> > > >
> > >
> > > Ok but it's getting quite annoying to post revision... sashiko signal a
> > > single medium problem... fix it and they magically become 14... and on
> > > other series you post patch, they are ok... then after 5 days magically
> > > "cross-review" and you have even more problems and you also have those
> > > review embargoed (for not a specific reason since the embargo is to prevent
> > > user from spamming net mailing list and wait for the 24h wait time, so you
> > > have to wait even more days to check what the bot imagined as an issue...)
> > >
> > > This is personally not working out at all.
> >
> > Sashiko is a bit non-deterministic in this way.
> >
> > The cross review is the important one and cross review generally weeds
> > out false positives.
> >
> > It's not perfect and sorry if you're hitting a particularly bad cycle.
> > Haven't checked that. When that happens speak up. In the end a human
> > reviews and can overrule Sashiko.
> >
> 
> Yes it's a bit confusing since i normally checked with sahiko but netdev use
> the different link https://netdev-ai.bots.linux.dev/sashiko/#/
> 
> One pattern that I see is that "the speak up" part most of the time
> doesn't work.
> And I totally understand that with the influx of patch, it's almost
> impossible to
> catch up and the bar is at least that the patch have the green icon on the
> review bot.
> 
> You can also understand that, because of this, developer are taking the habit
> of fixing stuff reported by bot to reach the green flag even if the issue won't
> ever happen. And this loop increase patch, reviewers have to catch up and
> things keeps growing...
> 
> Honestly speaking given the situation, the embargo thing is causing more
> problems than what it was intended to fix.
> 
> If I got the idea of the 24h embargo initially, it was to prevent user
> from spamming
> patches if they weren't aware of the 24h wait on netdev.
> 
> This was correct at the start of sashiko (but even there it didn't
> make much sense)
> but now with the cross review, the embargo gets enforced even with patch that
> were sent 3-4-5 days before. Just because it takes time for the
> cross-review to run.
> 
> My take is that similar to other subsystem, I would just lift the embargo and
> selectively ""instruct"" anyone that spam patches...
> 
> The bot already have some check with patch with fixes tag that doesn't correctly
> describe the problem. Can't we use these automated message with user that
> spam email.
> 
> Removing the embargo would at least reduce the development time in the 24h
> time frame.
> 
> The developer will still fix the patch as soon as the embargo end and
> most of the time
> the patch will be sent with a new revision in a matter of hours.

Ok, let me take a look at this.

There are multiple angles to this. The cross-review especially is
expensive and I don't think we can be a public debug service.

