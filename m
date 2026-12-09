Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6FB606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wOkJR0Vm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCL3KJo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=; b=wOkJR0VmpBecTz4ekho0brJIbd
	IDVjCRqNQogO3O/NNxP/ut52AZfioMABAf0Y1E4n/C8TFCFxUOjYfRMZQ7Lu5pKhbq5QRL7R7bCWR
	TU6icZ+RfSwYN6YyEROSf6BH7VXBrtkVmVN3DbQkU8mynMfm8L3ZggHt/wbMJivDMazhAN8+38iMO
	tYdwp97S4SdJAbP6t3u40Oz5grzFBw0gkTbuDbrvBsQauMC0FmRjccNKvgXcpivc+kWIRhJpKX4sY
	qUawRXheItwk/m00vlrEccGWCgVzJMxXXQh2AQGUPS9udUOkPIKSEKxPUs4u5AP7YwkP4zMraQ1UB
	5+Siz49g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCvO-0000000BDDv-2XNG;
	Wed, 09 Dec 2026 08:21:18 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCuu-0000000BD7B-22wY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:21:10 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67da564d9f2so824923d50.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:20:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804447; cv=none;
        d=google.com; s=arc-20260327;
        b=lT+A4VxZ675PeWKWhEO0F7bcsTVJ07H/lowVeW53M/NM01xhrKnLbyBsWXzrprf74h
         NpeVTsUIN23CX/nIs8GZCo0J/vOgDrRWinMJP3yv5i6ycUYobiz+6UmSu4jRMntrJL2Q
         ZJJpLF1CkNUmdem+BENVpTFOWhLBgPsm7UNvZhRrHxTaJ+le+xpovYl+EE0TrwFgQqdu
         4zULhpKKkozhKljTSN4wpJkRK4/cDCFNuVl+HbBbSrAGDMcKqGvdkB7Iytmfpy0d0eMo
         ug4tM5mDlRjK9mCgbIokT00xPrb6/+44iRpQYLP8jlxPvKNH8mwCFi0GJ256DXxizq4i
         k4MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        fh=XHpGjtm4wvASIH+AiXRDTYOC87r1wuTAh+THwKABOyk=;
        b=pU+UodaZ1uddBHH9Kj/ll0lsI4C4K+tyh+ezRwiSchYGOggwZZhtQpTW49zmbxMat5
         kZnvLdRK2w915zltoGiGjV+T7lrnIxCxH48I4Puwa9mrtW0+m8LkH+gQRkezBKbUbjDd
         LCMAz3ksVzT6tf0gr1M41d/LHtFT4ZMI9+cqOSjzJcRuiXe7MNQL6WEaUCk49I8ZEc57
         AcS9hCeWwYDhf6mh5H8rFUSMhJHzTdWVH6BpuGxkfWPXKFL1v3i5sK92Daq7ONOLkP9l
         ND62+ewFbZp2g+poMkeApygVnSXDvGfRyqd5xBFP/+0aieD3LdHhg84iRxuAm2Vezrxv
         SM0g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804447; x=1797409247; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        b=oCL3KJo0QXXy6Xz8U+cj8uRLt/HrVAMhQCfQgomSWRNjhJcpXu6fBA95iZnRPVFuzc
         gpIMmsSbfL2MdBGH3XLsSIor4/k/8aol0JhD4G2DlFED3Ndj1ASJeiUojXLVR2qiOEp1
         /iaZkEeA0oZ22Bc97DWqEm27Nbue6r1XSRuvnG+Jwa0Q12mbUC2aTsKuXtU57c8bMG0h
         nO3glkcM6XpIT7pj3WeaZbi2QK6x1LsjV8biqFC40HPn7wok0liHcXbIdsj6LyXTfgQG
         Pp2JrHdL5l949v+ptzh1VKWkRlBtljL0Md0HuN4fZq3FyV7yZ+SqBfY1WaS2nK4efYFw
         LNbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804447; x=1797409247;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        b=k2BfjjZUvwla0CI7ow78uVtVfgg6qXMNo0JXzCF5As42JDa9O1ZCq0LBhdJSYKIELV
         Tp3N37m59KpcrgPt1pRlNgqKrJpIF9woy2m+XeBHddo7tPX1WuuOUuWsOFipHkG2l8qr
         GkAKQWVHSSWprU8f9uuYFm1i46swpMNRbIpSVlu2YzTx2c9UaOjt/bwXqcDcVVoWXPbu
         8uw9f5hwjMLcgWQGA9t9Sv9CwZlCTv35M+sNqCmi/y3jVbpOWsBLkoW+RdoywTOR+Doe
         fW4Z4BRYwy9pWgEMxA2ErwXdutZi31mIEwvAvrV2pWFiLIMg1K9YuQGuQ4ZhTdqLdeqP
         twoQ==
X-Forwarded-Encrypted: i=1; AL+hErEIU3iZAxxwV+hnHpmaJp9KQu2zFS8SxbG/xRsU/NjrbtojtenRNZAZJ4+erqRxEOalomr8ziO9E5qzEJxRTXYs@lists.infradead.org
X-Gm-Message-State: APuU4Z86vCCZrduixeZ3k2Vf3mnST6lFk460F8wXuyjm+smPGh4Cwix6
	d5074b2k1lQOKTRTByxTDY0LDaQ1Q5uHsQO5XRWbCVIfoyZf1CJRheytraUelgqI3atREavjtPx
	ygK1HJIBxl8RS+F1TSy2hQRbBs1oWRrY=
X-Gm-Gg: AZFdTZf/cxgBDFbai3Q04xw5kQPjcrx8NMxnnOnLTI71ziCPut96PMwqkppwIa4E3TI
	UNaEWF7wypHaj+IvPVF3VRvYZJvHFdAVOGouMFHFbF6RKr7imub2dy6cjCDf6toeb1pqBoACHgy
	3yzTp+/a7uiwiqfuBGgG+kk1KJBMkuUkOebTpkHvzv1d2Tvb4PfenVXGigAo2Y2ZcuoobFWYZoZ
	u6eTUkvyKlqpkraQdYAqS7dfiJgGrw5cZ3UmCtZbQ2LxgDg1yU3T0mlUFP/AJs8TsTOS9YnL2dE
	siXL4F0+/JM89j4iXfTIRs2s/JW2FYIv7SWVHxPvlbMpbV/AeDcWYghzBFKqMH6j+hcfUKeA52C
	Hs1DH9FpjhgA5OnQ7zbnSfx8NCvAxnJZb8H6W3HUzGaCCkP9P6TX9mUh5KShRELJZhrDheKpgd7
	YGRGIm43wu6axR4PKLoUnequokoAA7WDgcED0lg2Q7DPGfDPT4wYDWgoli1kLkPdpRuLN5ukamB
	7RCi8D8LtJPNy+RbIMEij9yP8rg0f/koO8CKI4=
X-Received: by 2002:a05:690e:13c7:b0:67d:c167:18da with SMTP id
 956f58d0204a3-6802dad938cmr1005291d50.21.1796804446911; Wed, 09 Dec 2026
 00:20:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:46 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:15 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <axiZXDT3muhpVkrU@makrotopia.org>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com> <axiZXDT3muhpVkrU@makrotopia.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:46 -0800
X-Gm-Features: Aa3M54pQBnSbRTfXSeJqL4MknIvJ2fd10Mj-WiVM5T5lbzfAglhEOUNul03CN18
Message-ID: <CAKb52UTEjL_7eb9R85dArtksyQvq1y5gp=TYShC-szSCZn1Tzg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Daniel Golle <daniel@makrotopia.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Qingfang Deng <dqfext@gmail.com>, SkyLake Huang <SkyLake.Huang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002100_609150_7A225E41 
X-CRM114-Status: GOOD (  38.92  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

> Did you actually see the shared init failing, ie. are you sure the
> retry is actually needed?

I found no shared-init failure in the WE826 logs and have no hardware
case for retrying it. I've switched v2 to phy_package_init_once().
The package lock covers the sequence and its return value, so a second
port sees the same MDIO error if the first port fails partway through.

I've also moved the driver under drivers/net/phy/mediatek/ and used
match data only for the BGA variant, as you suggested.

Thanks,
Gleb


On Tue, 08 Dec 2026 23:57:16 +0000, Daniel Golle <daniel@makrotopia.org> wrote:
> Hi,
>
> see my comments inline below:
>
> On Tue, Dec 08, 2026 at 08:33:26PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
> > tuning values that depends on the SoC package, written partly to global
> > registers behind PHY address 1 and partly to each PHY.
> >
> > Add a PHY driver for them. PHY package state makes sure the global
> > registers are written once; the sequence holds the MDIO bus lock across
> > page selection, restores the page on errors, and is only marked done
> > when every write succeeded so that a failed attempt can be retried. The
> > per-port part uses the phylib paged accessors. The package is taken
> > from the SoC information.
> >
> > The tuning values come from the Ralink initialisation sequence used by
> > OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
> >
> > The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
> > have not been verified.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  MAINTAINERS                   |   1 +
> >  drivers/net/phy/Kconfig       |  10 +++
> >  drivers/net/phy/Makefile      |   1 +
> >  drivers/net/phy/mt7620-ephy.c | 175 ++++++++++++++++++++++++++++++++++++++++++
> >  4 files changed, 187 insertions(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index b6331b007ae7..be89e141c5c8 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17057,6 +17057,7 @@ F:	drivers/net/phy/mediatek/mtk-ge-soc.c
> >  F:	drivers/net/phy/mediatek/mtk-phy-lib.c
> >  F:	drivers/net/phy/mediatek/mtk-ge.c
> >  F:	drivers/net/phy/mediatek/mtk.h
> > +F:	drivers/net/phy/mt7620-ephy.c
>
> The driver should be in drivers/net/phy/mediatek/
>
> > diff --git a/drivers/net/phy/mt7620-ephy.c b/drivers/net/phy/mt7620-ephy.c
> > new file mode 100644
> > index 000000000000..a07d1b47bfda
> > --- /dev/null
> > +++ b/drivers/net/phy/mt7620-ephy.c
> > @@ -0,0 +1,175 @@
> > [...]
> > +struct mt7620_ephy_shared {
> > +	bool bga;
> > +	bool initialized;
>
> Drop `initialized` and use `phy_package_init_once()` instead.
>
> > +static int mt7620_ephy_config_init(struct phy_device *phydev)
> > +{
> > +	static const u16 local[] = { 0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313 };
> > +	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
> > +	int ret = 0;
> > +
> > +	/* Retry failed initialization; do not retune the other active PHYs
> > +	 * when one port is reattached or resumes from power down.
> > +	 */
> > +	phy_package_lock(phydev);
> > +	if (!shared->initialized) {
> > +		ret = mt7620_ephy_init_shared(phydev);
> > +		if (!ret)
> > +			shared->initialized = true;
> > +	}
> > +	phy_package_unlock(phydev);
>
> Should be done with phy_package_init_once(phydev). Did you actually see
> the shared init failing, ie. are you sure the retry is actually needed?
>
>
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> > +	if (ret)
> > +		return ret;
> > +
> > +	return phy_write_paged(phydev, 0xa000, 16, local[phydev->mdio.addr]);
> > +}
> > +
> > +static const bool mt7620_ephy_bga = true;
> > +static const bool mt7620_ephy_qfn;
>
> Remove those two.
>
> > +
> > +static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
> > +	{ .family = "Ralink", .soc_id = "mt7620a", .data = &mt7620_ephy_bga },
> > +	{ .family = "Ralink", .soc_id = "mt7620n", .data = &mt7620_ephy_qfn },
>
> Keep it Simple:
> 	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
> 	{ .family = "Ralink", .soc_id = "mt7620n" },
>
> > +{ }
> > +};
> > +
> > +static int mt7620_ephy_probe(struct phy_device *phydev)
> > +{
> > +	const struct soc_device_attribute *soc;
> > +	struct mt7620_ephy_shared *shared;
> > +	int ret;
> > +
> > +	/* The integrated MDIO bus uses the hardware's base address zero. */
> > +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> > +		return -EINVAL;
> > +
> > +	soc = soc_device_match(mt7620_ephy_soc_match);
> > +	if (!soc)
> > +		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
> > +				     "MT7620 SoC identification unavailable\n");
> > +
> > +	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
> > +				    sizeof(*shared));
> > +	if (ret)
> > +		return ret;
> > +
> > +	shared = phy_package_get_priv(phydev);
> > +	phy_package_lock(phydev);
> > +	shared->bga = *(const bool *)soc->data;

