Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9A2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u/cqlypr;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UHRXRPyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JA4rVgxjg01riH203uQzzksaR0rU7Y5ba+3eBB6bEn0=; b=u/cqlypr9dm1BKRmKwdEQD6JEP
	c3dw6WSpCb+qi0u4RXtuGnIiVK5ziBMuxEnk5D4KZUbDScNtNxEMhpiUEZpEobYDtwx7aHsDOpFUs
	AuUhP7O6S5DKlEEzAPZqf4PY0A7p+BFIAOgrtjMOxec4oFZabazD1Z20LxzPw9IvMsyaXzo4e9W1n
	bb423RG+mqMsap4yJzb0Ox2NWnqONHqYGYp24J/DEuG5PtL5O3aQ7bqb+Tx97NcvfHDvmXdpGjsgU
	MQWZlV+nXv7uiuXb9tdaWBy7c52W+opmozOqMBtxnuVU/WPkegnbejUujlqpQKkAYkC4n7ELGXVo0
	ER5fN5Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHPO-0000000C5SL-3pmb;
	Wed, 09 Dec 2026 13:08:34 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHPM-0000000C5Re-2pl6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:08:34 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CFE7220013F;
	Wed, 09 Dec 2026 14:08:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821710;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JA4rVgxjg01riH203uQzzksaR0rU7Y5ba+3eBB6bEn0=;
	b=UHRXRPyIiP3dfWgbaukT/doXZIzKb9A7LtQmE3YPbmrTomKh5Yz6VX1nImovHWvcnUzFw/
	XiXQbkFuyXAXC0Hy9QSXNEXf6GZ6Htwy2DbU+1FnCNaiZ5YZfAxvrJGHj5Fm7bOndCWent
	aFMndJzCuDE2WXeB/DJ+8Sy8ylRZCC8ZLAr/E+srFNhEyYrtxxkrgaODETWUmpdjxAOdwl
	G1mabKfWUjONFQRv3kBCQj3oNiURYYoef/ARXdgn/qmVyyyZslcAt+ZnrdkfsZ/yT7dr7j
	f1RFe9oJEPbIfalPkVK1hpmGPjKRJrwnqEVeY9Rw6DblmG39+G3LQ2dypQcD/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796821710;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JA4rVgxjg01riH203uQzzksaR0rU7Y5ba+3eBB6bEn0=;
	b=CIxWYVhLmrWraHdfqRCYwVOnEFcVqbrQnUyTXf+2MOsv8b1Sa3ahsQTdG+FSBJznjli+Gr
	SJ1TwjC7UIX6VHgjDAFvzk9qF8SWOI06x4XSsjBrxS2oKP49MziMloUQdi4ZtluLv6Z69N
	MCKTc68NPwWjsEDi8rMrSUqXVtQc3cj0EZoEb9zF9NTKuousavUcQvNgjHdNXrW9hxtWrg
	tjoELWpbMFgk9ARwvymGzxgk7/h92g5P2/2k0Un9VHVifqDyOWIomZUI3DtM4ap++0nGVq
	CQJnNgBMiSpmWEkMnYIJS4JLDoRPhwGzldO3cjO1riXECzHuOulvzltt+Wh8/A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796821710; a=rsa-sha256;
	cv=none;
	b=aTZI0fHqDbuA4XiwHbKfsSwmho5rzBa+bQHXf/tchpCxjzdhPs5jBiYLkasXQx12+v/eba
	n4eiMPIh7WBezx7M5e7Vv9fzPn1xDhs/qbC2Fm+4HTgA+oL9jTqOYFsqtIKUTvL/Hq5hcm
	QWBxId1vaGOwJMlSYObqnXwakg6vqbG6gtYKBFoYE1O6KX30vN2WyBjmzxaNUmwP4Jt83M
	jljKK4jA+h09ScemwH+4jsw278gxgXL2yLSVmIjg2WjKRMPM9lG3AR8YAkIMBwkFmMT8Cp
	8EP1t3hN1+dggRT1cdqIXeFX/Vnr/60keVSGHMykmEPA3dwPutgAq/Klzod6+w==
Message-ID: <9aae27518dced240b9bc4264c7fff88856043300.camel@pengutronix.de>
Subject: Re: [PATCH v7 4/6] reset: Add Cortina Systems CS7542 global reset
 controller
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Stephen Boyd	 <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, Jerome
 Brunet	 <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Date: Wed, 09 Dec 2026 14:08:30 +0100
In-Reply-To: <20261208-cs7542-syscon-v7-4-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
	 <20261208-cs7542-syscon-v7-4-94bc3b586968@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_050832_864460_108DD806 
X-CRM114-Status: GOOD (  13.89  )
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

On Di, 2026-12-08 at 21:33 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>=20
> Use the shared syscon regmap to control three PCIe and seven network
> engine reset signals. PCIe consumers supply their own assert and
> recovery timing. Verify level transitions of the network resets before
> the consumer releases DMA buffers. Expose the flash reset on its
> own line and use the reset core translation for contiguous IDs.
>=20
> The clock provider registers early for timers. Match the platform
> device for the same syscon when reset consumers can probe.
>=20
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/reset/Kconfig        |  10 ++++
>  drivers/reset/Makefile       |   1 +
>  drivers/reset/reset-cs7542.c | 118 +++++++++++++++++++++++++++++++++++++=
++++++
>  3 files changed, 129 insertions(+)
>=20
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f..544cb79fac33 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -73,6 +73,16 @@ config RESET_BRCMSTB_RESCAL
>  	  This enables the RESCAL reset controller for SATA, PCIe0, or PCIe1 on
>  	  BCM7216 or the BCM2712.
> =20
> +config RESET_CS7542
> +	tristate "Cortina Systems CS7542 reset controller"

	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST

same as the clock driver?

regards
Philipp

