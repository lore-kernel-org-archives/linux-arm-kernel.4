Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4042A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dACytzh8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeIySUbn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Subject:Cc:To:From:Date:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=; b=dACytzh8ddp4iUEwuc3ln31hgI
	WRVww2iblYO9jbYje/StDFpIoi3bFx2r1SeOOXAVCf1YIXqC42no/TFe37Okl1AsJTzSLShi0Nkog
	uis9euEc5xMzb2yxR67mYdujHtsYjCGiFjGeb8E22lQ+FxiSnQzGP2fRF0hDGHnVVFbiaxMjTpmMe
	W5JOTPib+zi60YIwIyw/dNlCytTC4xhicsSFYpwVnSdVudM5QFdDWx107zUKs462pNLeBabkLunQk
	MXGx+WtRnnfGmphtFLiV94pxXGtVM7dmGMXhmyDQfcZpLjasFbt0loSvxUKBOCBLTz/zOM8cYGSeC
	TN0L3wMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO5x-00000009viP-2Tcd;
	Tue, 15 Dec 2026 08:41:13 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO5u-00000009vgp-4BVK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:41:12 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso334438f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 00:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324069; x=1797928869; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=MeIySUbnRXq+SC+k0cHNau88vt2ickdBVR7gFNiW0Cee57a7FQBTqcXy993snJ856t
         QJA/MbibbxCFtR78Ps7kbSPiIDp/fVRGEItKmNavzAUai8G5Hbps14FIG7iGQSbk4laf
         wdFkqrEL5omtZGRXrMT258Z7CeCviTBcnDKlQrGSgw8kqlckAGOduNbKtj2lgkG9wCRu
         lWmgNu6NgMR6HtQAp1Uzo+p8BtS2yMhY4DjwljSDxiLOA7bb4s0a6aXKFRImmDVey5Vk
         uCzeAlX1tkvcKQC4mrAvwrHS9RHIrxH0NYztEJvybNib5gQ3n5sHFld5ZlxHxiBb9MHI
         qj8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324069; x=1797928869;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=WeC8p2XRtbx160JFgmy6XTk1w3yhYPRRKVZad2KUNrvERV8E8A41efF2CXF4Yn5oy4
         I6SBPbvN+QbTWTeeWAQVaJMpYiFAIvRGNPvJRhxgxygWPhou2zSe7k7o/7WUxgNVearm
         vOLqICjssb4eGbFtIoFRZN2+wEo5BaCu7SlSXx7F007iR1ZH0saZrmCFtcZ7zPLUcNnJ
         hhoSbL8c2N+xRwvHnG7qBRY0u2cV+aI/w6cTcRNYg0IexxwIdgWHJ5lwS6zyPrLjsauE
         5SUauoRhZtM8Q8rxXGooyaU11k53TbZTHQjLWBxBrLIDrHVfOQHWs2eoe/NIhBlh0tyl
         Vo4A==
X-Forwarded-Encrypted: i=1; AL+hErFk59o+45I0X62X3ByRb3tMA4Ajj9kkUJZHJxDBBqNqzrD79ecseKZRrYSqvzzUwmO/kD/MSiL6lmHs9yaPhzWV@lists.infradead.org
X-Gm-Message-State: AB4q+uGGtm+LnWraAxm0n6ybo/wUYVQhUPzHwSgYqcQsMzFT6Q7DpvdH
	X2X5T8sH0E94v725D03sYnnhAbLvq+6/CEVddnxjv6ECrBnfDcfl/Pt/
X-Gm-Gg: AZFdTZe4eYRUYkHFwmxhnJmO1QLtybR3wghDZuUfl+7LLXwMLzhOPB/s5xrLe0CVOO4
	vwAkmUmI7/zyNZEPUKO+3Bwk+Cd5IhAoIk9UlW6Q/JY3SYZq2e5RqjqXzQrlZ7va0ntzr9rOSvZ
	kp7KSE1KIqkn48X8RGN6xP1uHzy6z8AkZzA3aF0BXydBxscj99nYr0rWeRBTwMlU7TStlmt66tv
	UUeJe75UQpXXSF1Rt+CIZG73bHUSRsyCMwmDVVbo41FxRdt0/LlVF4eNh6hrtGOeU1aU/bKhk6q
	7oNMgRk/g9ZzouzkL4ktBOhkRGweBTy+1AFF7aOJThRrUT9sBCxdHMLSTA1g2er7rgnBIBCi7O8
	3TCntrGPNoe/ivV2C88/dh8ucY5jpeSOwdILCwNkdygftkP8KvTpsb8Qm387hD/1SuZLtmB1KFj
	Sp2v/OP0F+ng2AwtiUNnrcFXbQh5O+4Py0wmYFTp95sROMnMgFzgNIzSD/drU9e7Ps9q3j3W+IA
	+u3Dtbs04AZoTrG8QH3e56ryw9/1bu2t+bgPrwQ35HbgSxVf2LuP0z4Kr9OoaVlzB8Knaivginn
	kw4ukauaR04Pt354yulniq5NEEmdy9AVbHf6Au3L9td6sSXJBpQ1k2J7YghYnVz3KIKLNqJM15R
	XckaEzRgUdMSUZwUBENPmXVDIaYHqYJCSUnxBTQ==
X-Received: by 2002:a05:6000:4285:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e5599705f4mr13804080f8f.27.1797324067838;
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fde7sm2156824f8f.7.2026.12.15.00.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Message-ID: <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
X-Google-Original-Message-ID: <ayD9ILxU8_16T5GM@Ansuel-XPS.>
Date: Tue, 15 Dec 2026 09:41:04 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for
 AN7581/3
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
 <willemb.16d57a3650fc6@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <willemb.16d57a3650fc6@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004111_075909_BBADA1F6 
X-CRM114-Status: GOOD (  38.91  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> Christian Marangi wrote:
> > This small series adds calibration support for Airoha AN7581 and
> > AN7583 integrated PHYs.
> > 
> > The calibration logic is quite big so I decided to split
> > the driver from the mediatek one to keep things organized.
> > 
> > Minor change were needed and just additional symbol to use what
> > is common between mediatek and airoha PHYs.
> > 
> > I followed the naming pattern of mtk by calling the new source
> > airoha-ge-soc and related config.
> > 
> > The calibration use lots of static table and software calibration
> > at runtime instead of using efuse to calibrate.
> > 
> > There is one pecularity where some register and calibration needs
> > to be done on port0 first and then with the related port.
> > 
> > This is O.K. as port0 presence is mandatory for the functionality
> > of the integrated switch and it's assumed to be always present
> > on the MDIO bus.
> > 
> > MAINTAINERS is updated to reflect the changed code.
> > 
> > (this was tested from a long time and also verified by Airoha for
> > correct order of calibration)
> > 
> > Changes v7:
> > - Readd missing patch for __mtk_tr_write
> > - Better handle EEE
> > - Better handle master-slave config
> > - Better handle locking on trasformer selection
> > 
> > Changes v6:
> > - Fix deadlock with phy_package
> > - Lock the bus when using the MMD package OPs
> > - Better clear and handle cross PHY register
> > - Fix non negative offset in calib table
> > - Add imply for Airoha SoC DSA driver
> > - Fix wrong documentation description for function
> > 
> > Changes v5:
> > - Add review tag
> > - Add additional helper for phy package
> > - Use __phy_package helper instead of phydev_p0
> > - Better use lock and unlock for phy package
> > - Configure base address for the phy package
> > 
> > Changes v4:
> > - Fix typo in Kconfig
> > - Prevent out-of-bounds for zcal_ctrl
> > - Protect concurrent rext_sw_calib_done
> > - Validate port 0 presence for calibration
> > - Correctly set shared local variable
> > - Use phy_package_init_once for shared tables
> > - Better handle early exit restore
> > - Better handle phy_select_page
> > 
> > Changes v3:
> > - Address comments from sashiko bot
> > - Apply review and suggested changes from Airoha
> > - Rebase on top of net-next
> > 
> > Changes v2:
> > - Split header register patch from cal_cycle part
> > - Fix missing EXPORT_SYMBOL_GPL
> > 
> > Christian Marangi (7):
> >   net: phy: mediatek: export __mtk_tr_write
> >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> >     header
> >   net: phy: add additional helper for PHY package
> >   net: phy: mediatek: split Airoha code to dedicated source
> >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> >   net: phy: mediatek: add calibration logic for AN7581
> >   net: phy: mediatek: add calibration logic for AN7583
> > 
> >  MAINTAINERS                              |    9 +
> >  drivers/net/dsa/Kconfig                  |    1 +
> >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> >  drivers/net/phy/mediatek/Makefile        |    1 +
> >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> >  drivers/net/phy/mediatek/mtk.h           |   16 +
> >  drivers/net/phy/phy_package.c            |   59 +
> >  drivers/net/phy/phylib.h                 |   78 +
> >  11 files changed, 2686 insertions(+), 531 deletions(-)
> >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > 
> > -- 
> > 2.55.0
> > 
> 
> Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> drivers/net/phy/phy_package.c (missing return value descriptions), which
> failed the kdoc and contest gate checks, and repost as v8.
>

Ok but it's getting quite annoying to post revision... sashiko signal a
single medium problem... fix it and they magically become 14... and on
other series you post patch, they are ok... then after 5 days magically
"cross-review" and you have even more problems and you also have those
review embargoed (for not a specific reason since the embargo is to prevent
user from spamming net mailing list and wait for the 24h wait time, so you
have to wait even more days to check what the bot imagined as an issue...)

This is personally not working out at all.
 
> Also, you have 22 outstanding patches on net-next, above the limit of 15.
> 

I'm greatly confused on this now. Considering the patch gets flagged as
changes requested when sashiko found the minimal error, I'm not sure where
the 22 outstanding patch are. To my count it's really 3 pending (actually 0
due to cross-review) on net and they are some fix to phylink.

Also "above the limit of 15. Did something change and now the 15 patch
limit transitioned to "from each series" to "globally for each email?"

Last time I checked the rule it was 15 patch max for series...
Would really appreciate if you can clarify this to me...

> pw-bot: cr

-- 
	Ansuel

