Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D43606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBR4mZ+O;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QW4ppowV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OF5dxA76xeqp31opcRVjt8i7bzix1icEPLcH8s2/4f0=; b=sBR4mZ+O6Mz/swwWGcMMH3jrO+
	hUipV8yBmqQ+lLe2hvkaClbXqYM3Zr3CiZyMvpbs6w43yY4rFSnKWiHCuMU8Y8sMHCSzXV0de1THZ
	+lH5UjsPcF/8l8k8wOEgrf4FLx8BPsrCP1SwLdrLCtfDeJU0ATWHfIij2ydpJoiiarnPHj3qRMcRd
	tlR8l0k8QbaCdNra5iF8oq+ewy+JB2obmal/7PKvQFrlJdOU3MoTdouDaUULJDD4pceT7f7TezWHN
	NZUHzxRKIoYaKXTfeUp6NLuajnBdCCPJ6I0jRZx72XQ5nxQMX3kdQcapHDj73esVodNiudkL39R3c
	Mm56+bMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK3z-00000007BNn-3AN2;
	Tue, 01 Dec 2026 09:22:15 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK3x-00000007BMl-3Dx3;
	Tue, 01 Dec 2026 09:22:15 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D7B1E201BD1;
	Tue, 01 Dec 2026 10:22:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796116931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OF5dxA76xeqp31opcRVjt8i7bzix1icEPLcH8s2/4f0=;
	b=QW4ppowVFmTN624oYutKVdm7Qooq46Ykr4+zPFbuPo3/FzTq0gjhMwWyITU03/FpyN3HzI
	PReJkn4ZzeUYXALjniMU6csGS3mwY1UgSvY1inDp2xxWQevf0CSRA3cBP5DQTC5emG0Q2r
	HfqM2MMOBvoxMQPAoutvP8l63122F8WZrw2v7a/kxH419HEhV/4/7busLQCMuPWlv+CzEl
	Y0+BTEuhOrKi3Mcv1krswEOvzm3hKEsc7dmc9Zw0DYpPjsS0JifgHXX39Lhila+v24xDZO
	fnmZJf7rS/KM4WCtLTC+Dq2Owla46ltDWcvXHfbmwusKLn4KjqnrMHtKshofZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796116931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OF5dxA76xeqp31opcRVjt8i7bzix1icEPLcH8s2/4f0=;
	b=Dv5iq+FkM5jdfHWLKBFyP9cslesorRa5erm5h68ODoTdOBXnBj31g2hE0HYPiA35FsqM9j
	Pnpu2vrefwQ8QJgULo1OeYw/ctbRDcuswVXsmDC3WFSQpOp2xtByuDswZM3RkxMYR3dUKK
	eLREFh6N/BuQdt1bOwt/ZpdAvF4uRqDozhxOAyPiXwqByrbW9pUY1xK+4+UfkOJKK1AqJx
	VHuBEFCPGaZ/GdoVzLk8xGl+oF/m3Zf10l0qxGx4ws3HyBuKEsMbf3+LK3Km0/KEsK+5cN
	ZYF1GzqpcDJy6JNjivVbWeN792bjLJfp04HYPpSSBH+VbxoL4kuTMB3DUnU26Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796116931; a=rsa-sha256;
	cv=none;
	b=g2Ts68AustpCC6KUDv+gWPIwebsiUEzPpK7B/nYT+iLoxIt/zuhcX0qQjZsXrVSbLEI60Q
	uMI4e/xRkCcxvgW4YF8drqneauI73iRJ6y+C2ULSkBE+W1PU41WyIb+GaU6Ia8YMNjMs7r
	MV9LK+F4JzVA4JWrzk7DEaykfMNCuY9FUu2TCtBELPhLRINWk79wbNyZVkH6/kj1dDmDll
	zIstXuf/5p0pozJZ2+UZqh8WmBAxERkI/gLDfKRkKTfjD5mhS6hCIns0crD5y8xB14uvj1
	uWzXZLzgtGnQkOLOnARXCLpHcX6+xOkIFRB5AaQvvYCJKEEd52ZeZGJZC9FX1g==
Message-ID: <48a518516b379fccb771fb25fdd3a3d71ff8278d.camel@pengutronix.de>
Subject: Re: [PATCH v2 2/9] phy: allwinner: Add Allwinner A733 Cadence Combo
 PHY driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Alastair D'Silva <alastair@d-silva.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lorenzo Pieralisi	 <lpieralisi@kernel.org>,
 Krzysztof =?UTF-8?Q?Wilczy=C5=84ski?=	 <kwilczynski@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Vinod
 Koul <vkoul@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,  Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Lee Jones
 <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org,
 linux-pci@vger.kernel.org, 	linux-phy@lists.infradead.org,
 linux-sunxi@lists.linux.dev, 	linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, 	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:22:11 +0100
In-Reply-To: <20261130052450.177136-3-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
	 <20261130052450.177136-3-alastair@d-silva.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_012214_101356_87A8073F 
X-CRM114-Status: GOOD (  12.62  )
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

On Mo, 2026-11-30 at 16:24 +1100, Alastair D'Silva wrote:
> Add a generic PHY driver for the Allwinner A733 (sun60i) Cadence Combo
> PHY in PCIe Gen3 mode.
>=20
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  MAINTAINERS                                 |   8 +
>  drivers/phy/allwinner/Kconfig               |  13 +
>  drivers/phy/allwinner/Makefile              |   1 +
>  drivers/phy/allwinner/phy-sun60i-combophy.c | 372 ++++++++++++++++++++
>  4 files changed, 394 insertions(+)
>  create mode 100644 drivers/phy/allwinner/phy-sun60i-combophy.c
>=20
[...]
> diff --git a/drivers/phy/allwinner/Kconfig b/drivers/phy/allwinner/Kconfi=
g
> index fb584518b2d0..911d40d1e558 100644
> --- a/drivers/phy/allwinner/Kconfig
> +++ b/drivers/phy/allwinner/Kconfig
> @@ -57,3 +57,16 @@ config PHY_SUN50I_USB3
>  	  part of Allwinner H6 SoC.
> =20
>  	  This driver controls each individual USB 2+3 host PHY combo.
> +
> +config PHY_SUN60I_COMBOPHY
> +	tristate "Allwinner A733 (sun60i) Cadence Combo PHY driver"
> +	depends on ARCH_SUNXI || COMPILE_TEST
> +	depends on HAS_IOMEM && OF
> +	depends on RESET_CONTROLLER

Please drop, this is not a reset controller driver.
The consumer API has stubs.

regards
Philipp

