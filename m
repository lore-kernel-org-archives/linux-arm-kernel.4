Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72279606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 00:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hzV8pJaV;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H8dXAOE8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Un0+YNE8qF6KJka+dg+jrqVsIRjKD1OmedxtnopE4Hg=; b=hzV8pJaV3OvBvUF9vkBgYhDyE+
	dTSyC3BcTxqn2ckFWbwEmu7RXp2wNMpq5Uqz7YXXhMxzh//Fr5UL5C/8EPGGytdzv2KqXRJtbpT7c
	+V3VO7yXT7OPpshRmrnXIq2AuD6CpQ9KEyzhDWOu+0x/hCAmb3J0Ma5m1r5jy10a2+Q7lNgEf+odE
	Bthd+4Jrsut5Wgm1VVuT34qvoZaMCH1/ZJHdaHH+Yf2BKJvIfmc7ZSx/hfGxCEPys1Qk3xs1LBTWI
	q+5ThbX/BdAh2kYenrClUNlQbKAp8mL4LiMN1kFLIP7BgiYYVAX6sXCLzBOjJN39t9z0460/EQlVf
	4QNCsxMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhc1c-00000000MVA-0nSV;
	Sun, 27 Dec 2026 00:22:12 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhc1Z-00000000MUU-26MC;
	Sun, 27 Dec 2026 00:22:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=Un0+YNE8qF6KJka+dg+jrqVsIRjKD1OmedxtnopE4Hg=; b=H8dXAOE8DCPLj99OZb/P+bhzG2
	0RN8P8tBaF8FBdGsl2biVyQpNn5sSBjncMIredNnD+BTBF0Ig8z5ApfkONB1a5jeX/0mfGxz7XzWv
	UzWRAr0dD82bEWSkBFkMwK3vQueHqVzle6UTi5AuyoNdUqbkOiOQUSgZITZOP/4iYzpc8JMWC0n4G
	hfErAr8iBrxdcieBNS1GrrUbUOOxVm1uaWMbtanuhUTPNnEeXu/ge5hN3Cwl04PCR8F0Iw0dlvE0e
	H6bHOt9wNkVkZRa+EImw0IPTGBgMQd8i9okUxVgLrES8ZWGbYbcosepfV51kPEGrKessXS/b4DPuH
	v1yRjM1Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: Alexey Charkov <alchark@flipper.net>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Shengfei Xu <xsf@rock-chips.com>, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
Date: Sun, 27 Dec 2026 01:22:01 +0100
Message-ID: <qCppsU-BS-m11u2Jwd8xcA@sntech.de>
In-Reply-To: <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
 <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
 <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_162209_540769_719C6B36 
X-CRM114-Status: GOOD (  20.91  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Samstag, 26. Dezember 2026, 06:32:24 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Ruiqi Liu:
> On Sat, Dec 26, 2026 at 08:39:31AM +0400, Alexey Charkov wrote:
> > Agreed: before the affected boards get fixed, applying this change
> > would make them unusable, so my series (or some variant of it) must
> > land first, and backporting should probably be skipped (the
> > alternative is trying to make sure that DT and three different
> > subsystem changes land as one block, which is fragile)
>=20
> Hi Alexey,
>=20
> Agreed completely -- let's hold the RK806 fix until your RK3576 HDMI
> supplies series lands, and drop Cc: stable@vger.kernel.org.
>=20
> > FWIW, this PMIC fix is exactly what I did locally, but note that more
> > rk8xx variants are affected the same way, not only rk806.
>=20
> Thanks for the pointer. I audited all 8 variants in
> drivers/regulator/rk808-regulator.c and found two more affected:
>=20
> - RK816 (4/10 rails, Fixes: 5eb068da74a0): all 4 DCDCs
>   (rk816_buck1_2_ops_ranges, rk816_buck4_ops_ranges, and dcdc3) use
>   regulator_is_enabled_regmap() on volatile write-masked
>   RK816_DCDC_EN_REG1. Note that dcdc3 currently shares rk808_switch_ops
>   with non-write-masked RK808/RK818 switches, so it needs a dedicated
>   rk816_switch_ops (which can also wire rk816_set_suspend_{enable,
>   disable} using the already-defined rk816_suspend_bits[RK816_ID_DCDC3]
>   instead of rk808_set_suspend_*).
>=20
> - RK801 (7/7 rails, Fixes: 3e10bbd9c8a6): rk801_buck_ops,
>   rk801_reg_ops, and rk801_switch_ops all use
>   regulator_is_enabled_regmap() with ENABLE_MASK() on
>   RK801_POWER_EN0_REG / RK801_POWER_EN1_REG.
>=20
> (RK809/RK817 already use rk8xx_is_enabled_wmsk_regmap() everywhere;
> RK808/RK818 are non-write-masked and RK805 uses single-bit enable_mask
> with enable_val =3D 0, so they are unaffected for is_enabled. Separately,
> drivers/mfd/rk8xx-i2c.c also omits RK801_POWER_EN0/1 and
> RK816_LDO_EN_REG1/2 from volatile_reg.)
>=20
> I only have RK806 hardware for testing (no RK801/RK816 boards), though
> neither RK801 nor RK816 currently has any in-tree DT users. Mark and
> Alexey, how would you prefer to proceed:
>=20
> 1. Send RK801 and RK816 as separate compile-tested-only patches now
>    (or let Alexey send them if already queued), and resend RK806 v2
>    (without Cc: stable, with Sebastian's Reviewed-by) once the RK3576
>    HDMI supplies series is merged; or

3. I guess just put all 3 into one patch (rk801, rk808, rk816)
and mention that rk808 was tested on hardware, while the others were
fixed according to their manual?


Heiko



