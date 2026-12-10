Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE054606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kx6v/Jmc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWlxmNqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=; b=kx6v/Jmc/0351Xfs/u1lar6KxF
	8Rz2Z6Aky5DBWMQyA+rkGdcDvpQ4X0oUNWl8K6gY/tgjKl+4GoiKJkpev+UI8w87v+Kz0G05jo4Nd
	Wdw1Hp/UfmJJNkb4mTlFet0qR7nWnIjSnbJzQiNjrWXr/Se/FAye0a7CImt/8CwFzogb9G9j/5ngh
	4OyZ9lWUfdJ84Rj/xsAqSwGR9VtI7MyBifvj1CBgKYbuvbDmP4FD+T21bm7uCZOk1wdVW7w8Rp+x2
	tRIHkO+tKMObya03ruy3XQuU0VdIHOE0lIX5Q7rp5D19eYcGE9FKUZ4GNwR6OgM6vmVL5nvxl6rC4
	puFcQ9oQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhq7-0000000G7UU-0ADS;
	Thu, 10 Dec 2026 17:21:55 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhq3-0000000G7Tj-3fOx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:21:53 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b595601695so23046307b3.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:21:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923310; cv=none;
        d=google.com; s=arc-20260327;
        b=EQkHMfU99CBY2JDls0iS44kPJo5gUjcUznhl0kXvXLoqUSciBtyBjFg8VTw/eej1Tr
         LLOpxm/OMXBSCLl6XuAhg6/FbfBfxd75uO17qfXciWVEV5RjE1ZCl0zrzPC7hSmisRgZ
         YVON0rSHCpqt0g+ZOKD1Mw67SGV24UjlyLYB2AhWrdszKjl5FP9WSPKWzmk8rUg7Yd2W
         sWujhbwpScWIgBm67yfvwLvEDfKOFASZVrMjs0P4JdIKrwUeZE6ZYCpi3PpELCdUI3xS
         rkC1p0q/3dzl7PmOIsNQZDqMi/gF3N85y+HsQzxzeiZM+YSqWyu1r8i/5cf+9ENKSEvs
         YT/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        fh=QxGroZE/zaHHaegrYNN2kPzX18DKzsUSflJbIh1Y97I=;
        b=ew9rjSrw6VJ6TJw4wC3F91QHyHAo00F+DxdcSVqQ40ORWcPSy/s1ixa1WWxujy7sov
         AVk653O3KctESXEj6TaTdZFewbBCFBmL7sUmofjzrHFTlrJQDbc3+ZeGxhR0041oecMq
         DDpyEXZ428ZX4oPKPruEdqs31ftFFeCyQEpfzmnOvrnLvoseZtB162Pi4HfoQoJfn3TW
         LYtKRU+XpnEQgOv8Cw4J5aeBNksaLcSfSvfbd9WR3ob3X+4KnKvw/rsJOSiuFH+lJGxr
         PihVbDN1FyuvlzkXfUJMrfnnqIp9KwakonOhrCXZCvmqyy/UjztAhuoCuJMc7ZHDs4j/
         nrZg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923310; x=1797528110; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=LWlxmNqiVUUPkaU8iwWu8QtOBtQHPG7QvF9AMQ0km/RzoQmDfSskjXED22v73IWTbR
         /prvtdEtVxfU8PEgZD6/Ui+BSgZfX1omC9qkYnMjD/XPl5o+YZq1BBDoyYI+qaUK5Ap8
         m4uZHHtBFB2pyatfBx5xEX+iApsBLwdp1o3FB2gEH+61NO6g25TiuLPT/2yKBa+cZZqv
         6fyp9SKfJRfY8hUO92ODKjsW2pGOhzGRKKjmZGLJ8FLPut8NWZxwUYR1zzcfFUoP0ELX
         E0HuGdnG7S6EO9iXvvsH4gV2H8NjMOxWwPaCYkjLYts/PVfjWApBBX1j/SzTTU5GfqBq
         e/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923310; x=1797528110;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=ju5eB2jM3cbdjsuyNEStWmuFqZ9X9PNkbQje7Psaohx5shvnvTDnhdAiaHbo1DjpZR
         o2CZ/WvHltI8Vg1Z76O1Ye6+L+FjakjPaEQYL8/jY3Wghg8JS0RWiVwcyLX/wDLovF62
         nmEWvdUZevJeH2aT1NY7+G4p56DV4GITvTfYUqTmMLRqjejp3fDqHUPzuXAI85zgnx+b
         /D5swvBldNzC7sx9PfK7EqX2ZvemOFdwMERXR6i97AIOPxEv48Bnx+QgA/D4rYHAcv/3
         dT4c0UGDEjDaG5AtpuGmPh+0UQ6+JOKO1jeJIpEmDAmKSzBicMGQXTpCQYDFYCkHvQ24
         RYkg==
X-Forwarded-Encrypted: i=1; AL+hErFtylbWxbkOBeuC8H+0y03xSRIqenUrDHhBd1wDQ0s0UQ+Il71JU2SyYN/fZat6Wnr9lhziAML5s5SZIWAyGAnF@lists.infradead.org
X-Gm-Message-State: APuU4Z8WoPk5s/Erz4lpnTHfNxYYc44zLFEEVrDY/Rur+r89sajhngU/
	5hX/KS6gMlAd2afCk7VtD5+wDfTdRHn/DsKQpaDB393bEDFW/JFxBzdt/LCW2hdXoFRpPLK9KMf
	gCgK4MjW1Sn+lF2Llt1GH+GAGoy9F4QU=
X-Gm-Gg: AZFdTZcD9vgw5JAFysH0v/QBV7HWtWoewtjr5BSa9D/MQK3Uffw7dGboLyMHRzE+uUy
	3qzne7da0QfDX/M904ApUxVQBXlYiMVUrxu1PqMBM5mLOjnl/Sj3r2iz65uAeoJwBzOIUevVpQj
	Ol1olPA9UKL53l7sf+Sf47VXB+ZVwGgw09iOp9einIv7c2+z0GhspqWRH4A8ax42h/T4dMR3UPQ
	wawxxPAs96qIwlquKwh/4WVz1U1NfWzytuOzYxGvJ73RUyDsTgGL2p+F4q/FldCd+CI+OZP1uI0
	ap0ROrsDLqlbCWR3W6f6jzkv44VfmuQCXXD1wC6kFLWtSbmCmERKXNgKCkeND6YeuSHwFR9M7Z7
	vD28y5keviawLdcM0iJE1IzmQhtAfPzNteuC8rFZFXdNtCirvyX1CExvBzxduMSlp7I3GWCgubS
	VPg254H376LWncVGUVMcCM6Vpofmr6nM3vhqJEEjUrEgA7cJfietGzbQxO6wOv8u31nZQPaZahw
	t8fP0NxhsElFyHaYS34
X-Received: by 2002:a05:690e:408e:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-680500bd5ecmr8544d50.61.1796923309986; Thu, 10 Dec 2026
 09:21:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 12:21:49 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
	 <20261210-mt7620-dsa-rfc-draft-20261208-v2-8-18fc0c79bd05@gmail.com> <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Thu, 10 Dec 2026 12:21:49 -0500
X-Gm-Features: Aa3M54p564DCKLrZH_Eo_63lA_-r97BToYsATmpvup8hYW_U9kOWqzDFL75CAm8
Message-ID: <CAKb52URkmeAMx8+rxR8xoN+EM08Y53ZKAhoN_8p4hPDKQqJPXw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_092151_932333_F03C57C1 
X-CRM114-Status: GOOD (  34.04  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philipp,

> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.

I checked EPHY_RST on a ZBT WE826-T2 (MT7620A rev 2 ECO 6) using
uncached reads of SYSC RSTCTRL (offset 0x34, bit 24). It read 0 before
assertion, 1 immediately afterwards and still 1 after 11.019 ms. It read
0 after reset_control_deassert(). The delay was for the measurement
only. The mtmips reset callback also clears the bit in software.

I've switched mt7620_setup() to reset_control_assert() followed by
reset_control_deassert(), checking both return values. The EPHY reset
handle is now local to mt7620_setup(), and the MMIO probe uses
devm_reset_control_get_exclusive().

With those changes and no added delay, all five PHYs bound. WAN and
LAN1 negotiated 100 Mb/s full duplex and passed traffic both ways.

Thanks,
Gleb

On Thu, 10 Dec 2026 17:53:07 +0100, Philipp Zabel
<p.zabel@pengutronix.de> wrote:
> On Do, 2026-12-10 at 16:27 +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > MT7620 contains a memory mapped member of the MT7530 family with five
> > 10/100 PHYs. It reuses the existing bridge, FDB, STP, flooding and
> > mirroring operations and differs in the following points:
> >
> > - indirect PHY access and receive length registers at other offsets,
> > - no in-band CPU tag: the mtk-oob tag protocol is used and the CPU
> >   port carries plain 802.1Q tags,
> > - a 16-entry VLAN table addressed through a VID mapping, with entry
> >   zero reserved for VLAN-unaware bridging,
> > - packed 16/32-bit MIB counters that are extended in software; the
> >   gigabit CPU port is sampled every 20 ms and the user ports every
> >   tenth tick,
> > - a link interrupt handled by the switch and delivered to the PHYs as
> >   a MAC interrupt; it is requested after the MDIO bus is registered
> >   and masked before unwinding,
> > - a shortest receive length mode of 1518 bytes whose VLAN allowance
> >   does not cover S-tags, so room for two VLAN headers is reserved when
> >   the mode is selected, without going beyond the 2 KB frame limit,
> > - fixed MAC configuration that follows the embedded PHY status,
> > - no EEE, no traffic control offload, no external port 5.
> >
> > The hooks that only MT7620 needs are added here: VID mapping, per-port
> > link interrupt control, interrupt teardown, software counter storage,
> > the VLAN receive allowance and a named reset. Errors from VLAN table
> > commands are reported for tables with a VID mapping only; the existing
> > switches behave as before.
> >
> > The register differences were checked against the MT7620 Programming
> > Guide, section 2.20.
> >
> > Link: https://github.com/openwrt/openwrt/pull/24493
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  drivers/net/dsa/Kconfig       |   3 +-
> >  drivers/net/dsa/mt7530-mmio.c |   5 +-
> >  drivers/net/dsa/mt7530.c      | 557 ++++++++++++++++++++++++++++++++++++++++--
> >  drivers/net/dsa/mt7530.h      |  41 ++++
> >  4 files changed, 590 insertions(+), 16 deletions(-)
> >
> [...]
> > diff --git a/drivers/net/dsa/mt7530-mmio.c b/drivers/net/dsa/mt7530-mmio.c
> > index 5d467be2a32c..773867448dc1 100644
> > --- a/drivers/net/dsa/mt7530-mmio.c
> > +++ b/drivers/net/dsa/mt7530-mmio.c
> > @@ -13,6 +13,8 @@ static const struct of_device_id mt7988_of_match[] = {
> >  	{ .compatible = "airoha,an7583-switch", .data = &mt753x_table[ID_AN7583], },
> >  	{ .compatible = "airoha,en7581-switch", .data = &mt753x_table[ID_EN7581], },
> >  	{ .compatible = "econet,en7528-switch", .data = &mt753x_table[ID_EN7528], },
> > +	{ .compatible = "mediatek,mt7620-switch",
> > +	  .data = &mt753x_table[ID_MT7620] },
> >  	{ .compatible = "mediatek,mt7988-switch", .data = &mt753x_table[ID_MT7988], },
> >  	{ /* sentinel */ }
> >  };
> > @@ -44,7 +46,8 @@ mt7988_probe(struct platform_device *pdev)
> >  	if (ret)
> >  		return ret;
> >
> > -	priv->rstc = devm_reset_control_get(&pdev->dev, NULL);
> > +	priv->rstc = devm_reset_control_get(&pdev->dev,
> > +					    priv->info->reset_name);
>
> Please switch to devm_reset_control_get_exclusive() while you're at it.
>
> >  	if (IS_ERR(priv->rstc)) {
> >  		dev_err(&pdev->dev, "Couldn't get our reset line\n");
> >  		return PTR_ERR(priv->rstc);
> > diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> > index 4fab10e89f0f..39830a9e0a47 100644
> > --- a/drivers/net/dsa/mt7530.c
> > +++ b/drivers/net/dsa/mt7530.c
> [...]
> > @@ -3296,6 +3652,118 @@ static const struct phylink_pcs_ops mt7530_pcs_ops = {
> >  	.pcs_an_restart = mt7530_pcs_an_restart,
> >  };
> >
> > +static int mt7620_setup(struct dsa_switch *ds)
> > +{
> > +	struct mt7530_priv *priv = ds->priv;
> > +	int ret, port;
> > +
> > +	if (!dsa_is_cpu_port(ds, 6) || dsa_is_user_port(ds, 5))
> > +		return -EINVAL;
> > +
> > +	priv->sysc = syscon_regmap_lookup_by_phandle(priv->dev->of_node,
> > +						     "mediatek,sysc");
> > +	if (IS_ERR(priv->sysc))
> > +		return PTR_ERR(priv->sysc);
> > +	priv->rst_ephy = devm_reset_control_get_exclusive(priv->dev, "ephy");
>
> It looks like rst_ephy is not used anywhere outside mt7620_setup(), so
> this could be a local variable.
>
> > +	if (IS_ERR(priv->rst_ephy))
> > +		return PTR_ERR(priv->rst_ephy);
> > +	priv->irq = of_irq_get(priv->dev->of_node, 0);
> > +	if (priv->irq <= 0)
> > +		return priv->irq ?: -EINVAL;
> > +
> [...]
> > +
> > +	ret = reset_control_reset(priv->rst_ephy);
> > +	if (ret)
> > +		return ret;
>
> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.
>
> regards
> Philipp

