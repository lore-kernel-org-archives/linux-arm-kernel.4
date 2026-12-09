Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270AE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RxRwViKT;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cPSBwCet
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zZEp8I1tVqAP8m3ybs/mzIwP0qyv7Z+DScAWjPqSMN4=; b=RxRwViKTmB/4ua7ebJdcZ7lgHn
	Bgq6caimEj3gWxjNxhOv/pcb/7E/mFN7yv9KHKpKHVRjKDFpm352jLEhVd4E5lIMkzsXwIH2fdtEk
	YU6qx3d3IQBQbkFemGCKVsNA4CYahFLN6vFfekaiiSPvAYNhGW9V+BCNes+S6nh33yvO9bejpYJrH
	hA3w1qtHUy6zi/cx7CSpwxduKYBKzkxYTwavSYCTxnOrKYxv/T7/XaENgOP6KJ53ox5EGSoKjUmG7
	KaG0gL7Cyq9m9IzjxE8yjmd2H1o98jD+8+LGaFMOv0PtynIgbTiBPCivvNc6x7Vq6+P8JWed2FBnq
	qoDSFmUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExW-0000000BZWw-0I2F;
	Wed, 09 Dec 2026 10:31:38 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExS-0000000BZQG-0xUL;
	Wed, 09 Dec 2026 10:31:36 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9DDCD2001F6;
	Wed, 09 Dec 2026 11:31:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796812288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zZEp8I1tVqAP8m3ybs/mzIwP0qyv7Z+DScAWjPqSMN4=;
	b=cPSBwCet7PCfwePOGa6LQ+do9E4cPa+nmUBQ1k+PPtzzRa1U2jWy/7OJ/6BZnmS/tF6LMI
	lcqfcBGZXDr0kdPjF4UjkKdYsTOylpmJlRX2OIs17GGvg2KBUfZVbI9mZH/p5jN59ssc18
	sXfDenWHZmn6Ii4z2e36PK4rBvlY3SfW7tG3jZMG0tIC3slm+z1cWOcmZIe7wqEV0VVHyE
	bqGXxxDzqDfusvgYwVnCEkGUvQGluOAD643WEHmyVnketbFj4ifDqXGJB6CB1nJK4AWK37
	0sVxjJPw+N7xD6dWlMXQaDd4bByue7VXxtVe1qHJ+JOI2BJHF8g+OqRp99hwvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796812288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zZEp8I1tVqAP8m3ybs/mzIwP0qyv7Z+DScAWjPqSMN4=;
	b=d+d9ToxiY7FPfCdO5eNTtzqE0LTVT0l4oyGzwHBcqDz+bbEKJ0yQkzQcltgn6NvVqNT5vN
	moTbkzuY6A5o1x/Z67OaUQL/1DzSXeug9mKKXbEsyfFUF2H0d/LEfqy92iIg60YKzcD0PX
	rEeh0+VDS8iAeKke/KYSB7sd/GUOB5M4xdEKwNJIKh600LcAS5Yb0TsTj9U5UoucoixMSi
	BuPxJ7zRSvjs44AfzGQM9+J1a/dQSfd6AAlLLT/7VcgiXo7OFEdSiassqqNtCNwSYpv4lg
	WfMlwz5Pzr5w4XMVSeBRRYydqaBcr1147sl94NkVVG9M1jdgufQ5J8BI8qvyyw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796812288; a=rsa-sha256;
	cv=none;
	b=CueugkIaCjg3pL1IzFwTVN1DEedxxkDuj6F2XkubhBH6LNa6tRZzjk0swmTP8nvgA5zv15
	4rseqXGL8M6ZBPH00cIBMK8A4Censm+xHsbj3IPEKPGcAZ/pJzS/gdi59E/01HMCTFg4zD
	yC67JVNmO2I82oICW/BHuMwSRkcNBj5EMr9/FEp158bnTgqnYlYWF2mcdl0/DbP4Qcj/tx
	vmlwV/UXDD90XZu3JGE4fdsTrjBjwKf1NMtpTFzm0dX7w3ObTNCn0SIyY+wHQg5K7kOEMT
	o3buy/Au91FafCSpTIT9v6UPf1BV2/gOeF5kzYI+cbe3FjL1Oi/jC6U2gAAhHA==
Message-ID: <a96fd94e13b6e0ae832fb0b0bbd8d3023321b969.camel@pengutronix.de>
Subject: Re: [PATCH v4 10/18] media: verisilicon: Acquire the reset lines
 only while using them
From: Philipp Zabel <p.zabel@pengutronix.de>
To: aiyengar1990@gmail.com, Nicolas Dufresne
 <nicolas.dufresne@collabora.com>,  Benjamin Gaignard
 <benjamin.gaignard@collabora.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Rob Herring	 <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley	 <conor+dt@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Nicolas Frattaroli	 <frattaroli.nicolas@gmail.com>,
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>,  Ezequiel Garcia
 <ezequiel@vanguardiasur.com.ar>, Hans Verkuil <hverkuil@kernel.org>, Boris
 Brezillon	 <boris.brezillon@collabora.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>,  "Joerg Roedel (AMD)"	 <joro@8bytes.org>, Will
 Deacon <will@kernel.org>, Robin Murphy	 <robin.murphy@arm.com>, Ulf Hansson
 <ulfh@kernel.org>
Cc: linux-media@vger.kernel.org, iommu@lists.linux.dev, 
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Sergei Khomenkov <shomenkow@gmail.com>,
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, Sascha Hauer
 <s.hauer@pengutronix.de>
Date: Wed, 09 Dec 2026 11:31:28 +0100
In-Reply-To: <20261206-hantro-robust-v4-10-b99d33a5ec6d@gmail.com>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
	 <20261206-hantro-robust-v4-10-b99d33a5ec6d@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_023134_624687_10547F57 
X-CRM114-Status: GOOD (  16.99  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On So, 2026-12-06 at 05:57 +0000, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The RK3588 AV1 IOMMU has no reset lines of its own: it shares the four
> AV1 resets with the decoder. Get them as released exclusive controls and
> acquire them only around their use, so that the IOMMU driver can
> deassert them too.
>=20
> Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/media/platform/verisilicon/hantro_drv.c       | 10 ++++++++--
>  drivers/media/platform/verisilicon/rockchip_vpu_hw.c  | 12 ++++++++++--
>  drivers/media/platform/verisilicon/stm32mp25_vpu_hw.c |  4 ++++
>  drivers/media/platform/verisilicon/sunxi_vpu_hw.c     |  4 ++++
>  4 files changed, 26 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/me=
dia/platform/verisilicon/hantro_drv.c
> index e268858269ff..26b273cd339d 100644
> --- a/drivers/media/platform/verisilicon/hantro_drv.c
> +++ b/drivers/media/platform/verisilicon/hantro_drv.c
> @@ -1233,7 +1233,9 @@ static int hantro_probe(struct platform_device *pde=
v)
>  			return PTR_ERR(vpu->clocks[0].clk);
>  	}
> =20
> -	vpu->resets =3D devm_reset_control_array_get_optional_exclusive(&pdev->=
dev);
> +	/* Released: the IOMMU of a core can share its reset lines. */
> +	vpu->resets =3D devm_reset_control_array_get(&pdev->dev,
> +						   RESET_CONTROL_OPTIONAL_EXCLUSIVE_RELEASED);
>  	if (IS_ERR(vpu->resets))
>  		return PTR_ERR(vpu->resets);
> =20
> @@ -1309,7 +1311,11 @@ static int hantro_probe(struct platform_device *pd=
ev)
>  	pm_runtime_use_autosuspend(vpu->dev);
>  	pm_runtime_enable(vpu->dev);
> =20
> -	ret =3D reset_control_deassert(vpu->resets);
> +	ret =3D reset_control_acquire(vpu->resets);
> +	if (!ret) {
> +		ret =3D reset_control_deassert(vpu->resets);
> +		reset_control_release(vpu->resets);
> +	}

This doesn't seem right. The reset should stay acquired while the VPU
is running, otherwise another driver could assert the reset at any
point.

regards
Philipp

