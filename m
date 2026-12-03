Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A887606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MtwYlog+;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XskFlzfL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HgRL/vMhOivarHpPIEl4njU3J0hMqPSLpl5yZ3aJb/k=; b=MtwYlog+nXi7jMpGCOcpRuAHuF
	yHWxqmbZnx6GTSRFAJw2kXQ8585CyoZvK99W0BLIuKrBFOiizsxskBbaQBvELeh12HNPEErQmaGCX
	WVEL2f2Vker9pMEFBY/iWIKh6CYpl6sED4hH4eahNCv77+lUxSMFOKXCANTZbc9QSsVp9bs8GEhkp
	Eza0ILvGcvMQ6uzDDZfWSZInHZXnnyv4T72cdkzxuyvXCPteD1luhzvvrAR5IVeJyKOyD63gjlSu8
	ch+SgL9+36ScDmpbX78Msz6u/zZTBsq0Kq8YJTFl+Flt3FRPOw70bc6WsGjGHxuYp9geX+QqLsgaZ
	Zizrq+Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Uf-0000000F5pM-3W6Y;
	Thu, 03 Dec 2026 15:13:09 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8UY-0000000F5ji-1U15
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:13:08 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9F8EF205AF7;
	Thu, 03 Dec 2026 16:12:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgRL/vMhOivarHpPIEl4njU3J0hMqPSLpl5yZ3aJb/k=;
	b=XskFlzfLzN2urknHvh+pTtvQBOrlJm8cUOGuWqtS+O7yiGI9J734IQSyzF1B6ORkZjwRjI
	KzbG7sA94m9JdSKERGRU4iwrzArw0t/EFChs8g/pNTVxQ+9t2hRk3QkAist/S8oFHy499f
	Z+5Kp53Lyw6SEmNA7zzJt3K6sj1yQ8jW3F3XBRgrZa96JteiPYfij2grLiyMtVa8oucv5J
	OxIv0jnWdcZXNihSPapO3E6+JJps2Ok626DKn2XMbwteM9+kbPNE3B1K8QfsOFCeT1H84T
	13kcZQaG7X/H6t6lM5Kzv12X9Ki2K4TwH9h4NvrCUGQ35293Ob6uz1dHxZ793A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HgRL/vMhOivarHpPIEl4njU3J0hMqPSLpl5yZ3aJb/k=;
	b=I+z4Fmri2hIvzZgpof8jcGtgmYEHdjXCf0a80HkNADOrhuAgkwEzbSXpKEsd/HQepmlpPH
	oNgKEwFWu63mbP2I5F2A0xi3LNjUr1ei4Rnr7T9j7HvSLeKBYi5c4P2pt3/h9C6NoljXdr
	4jG9lg8co6ILlu1Ur04rakpFtVfAsZ2LDpMURf6aqQGAwXROEyW/SSjxa34cj8Cbqj9FUe
	3+aOYPz0CA+lToVaKfHKE+BSbKLpV7gR6bw4Jyr26Xgio+POq5agYdplm0nUcnMiZ3b7Vo
	hMCs9rpQGnU/RMrssRCT/NkVZyRmxZZTxOi8mLkS9zvFNMEJ4tZ4ZFycMqmTqA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796310776; a=rsa-sha256;
	cv=none;
	b=Lp4fcKvAkfnUsTmzx+3K8wVCDDwuNrD15LBD7yxv0///Q5/zOJNcbzgLNCwjzpWrZ5I/+H
	TGOCJY78lfnTmF/PHuDoZEjAfCUwXa9kknESpnsZ+cTFPoazryoOlJe9uyvRmOtpcNZ4pf
	94Us7iluJK9IyJ6WQ69/uwcql6LkOyu6buFmTx22hiH2QGDUq2CWndU16Om5HZHTvCNj9S
	8iU7g1RTMHxbY53+uw+wtxlgYayOea/25K/wsRBQwz4XniuBwzEbR8ZxUTUQwAPMHW2r8M
	c0862vr/bmVxebwi4qe40JS0wCJxid5Ht59aJfe1NMPS3gxAxGxLiQUKbVw9uQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <1bee7e96f479523462498c698d9341f1f006f246.camel@pengutronix.de>
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jisheng Zhang <jszhang@kernel.org>, Rob Herring <robh@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Catalin Marinas	 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland	 <mark.rutland@arm.com>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>,  Stephen Boyd <sboyd@kernel.org>, Brian
 Masney <bmasney+clk@redhat.com>, Jerome Brunet	 <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Date: Thu, 03 Dec 2026 16:12:56 +0100
In-Reply-To: <20261130170352.12853-8-jszhang@kernel.org>
References: <20261130170352.12853-1-jszhang@kernel.org>
	 <20261130170352.12853-8-jszhang@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071303_264836_4B7D65B9 
X-CRM114-Status: GOOD (  14.69  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Di, 2026-12-01 at 01:03 +0800, Jisheng Zhang wrote:
> Support the SoC and MCU reset controls exposed by the SL2610 system
> controllers. Match the MFD-created platform devices, use the parent
> syscon regmap and register each reset provider against the parent DT node=
.
>=20
> Handle both pulse resets and sticky resets with assert/deassert controls.
>=20
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  drivers/reset/Kconfig        |  13 ++
>  drivers/reset/Makefile       |   1 +
>  drivers/reset/reset-sl2610.c | 224 +++++++++++++++++++++++++++++++++++
>  3 files changed, 238 insertions(+)
>  create mode 100644 drivers/reset/reset-sl2610.c
>=20
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f..981d3ec29595 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -358,6 +358,19 @@ config RESET_SUNXI
>  	help
>  	  This enables the reset driver for Allwinner SoCs.
> =20
> +config RESET_SL2610
> +	tristate "Synaptics SL2610 Reset Driver"
> +	depends on ARCH_BERLIN || COMPILE_TEST
> +	depends on OF && HAS_IOMEM
> +	depends on MFD_SL2610_SYSCON

Why does this depend on MFD_SL2610_SYSCON?

regards
Philipp

