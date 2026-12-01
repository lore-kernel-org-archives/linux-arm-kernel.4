Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829E2606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=puwkIFOn;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GKuRV5S6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=udgMrJCTw6s/Yi+kWOhHQ2DfhEMQFIdzoKDbcrKeQIM=; b=puwkIFOnicEZ0zdbSVIdBF1c7d
	Yx5eVJkyR+omE9lvFixF2+inPJeAttTG6Vit5QB/NVcpA2FLRXeiWbFAjPBMwhTT1gwofRFZiSVob
	XhdcWbBxcH9ZnQJatzKbPIIil2MOn7GBgBKlmC4XTp3lEJpoykmo77fv51H9lzs0kmAwwXMWxKG/5
	jkO+EZaSDY1b948dRFBMFHw0ZtcQv853TNwPizzUFvh8QppV8hIim24vJDM8I3TsPq6QaVKhSZTUM
	Ja2hwkxFI1rY4ukTa1wgC11P+gHRYeEYlfMBcINTmvJFrALt87j5vXMzFqfumQXm9gqzGRU2C07xP
	LKG/UyFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKnX-00000007JDq-2eCK;
	Tue, 01 Dec 2026 10:09:19 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKnV-00000007JCe-0T0D;
	Tue, 01 Dec 2026 10:09:18 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 185E7200EA6;
	Tue, 01 Dec 2026 11:09:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796119755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=udgMrJCTw6s/Yi+kWOhHQ2DfhEMQFIdzoKDbcrKeQIM=;
	b=GKuRV5S6Zvkk6KuZquCY3grintWIDiAdhTadTtFW3tzx2BLCcU0skaWEaWQrX01ihLGfQ1
	CXr5MCe6ZLUjk9l4OSPOiaPEc8ruMUbyfsJknbDFnCPknAUaE6eQCe2U9wFklUbc31R+Wr
	Rb0GztU+AiG9wiZVVMz4KIWW35FgrWNSNOMn4xDOYZEGftzFmdZ8kat1gWF8Oiyn9ZbBR0
	JNZVasQiZEi0aQ6D7Io24wWl2S5qwqoJZpEg52T9Ij7deak2obg3m8I8SMM10A5ZTRGCUU
	NZN9FxP5JpUSo9aYxfMKa38GQ8FsEZDSX+n3G2jj4YI+B3LSfJI4tObIYjOHyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796119755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=udgMrJCTw6s/Yi+kWOhHQ2DfhEMQFIdzoKDbcrKeQIM=;
	b=Wrg2kmW2w9GTM0YSp4pGAEMZnRsjSMUDNuwp+Id5Hiqw4CeSkJ1+5CcEzJs2GaIxhK705b
	sZ33pqdnQyrIz5guWu++tHoeQGeMzvIkymhznauMrHdK1/1Yo1n0vtflhwE7umU/hIrP9i
	HyL7ne7V4v+WjPD2792hNYLLh7IB3WMsi31iE9NRbQlOFmcn7dvS6Oark6IYEHyA3PlZtZ
	22pCSNun8qVVXPt2gEfCYLOGEDuQoSTD5jeEUOLCzl4HoDTMDVD8lk6T1FY1JMlkrF8SeX
	ibZGFcotXOgbtPBtQOsCX1RlA3IxxjfxDTQcwk33BZK4ewvr+XfItjY6qqseHQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796119755; a=rsa-sha256;
	cv=none;
	b=NCgahtfpJVYA3NU26ltMGB2RoMwCA5NMxfQuDERMKtv+AWKA6lYEtLptjf6v0aOCwS31iY
	DpYwgZQGWHMPf6nZ2NV/eV0eUg86BT9dKaae0uTdObKbBCF2oSemrreNCZwr19jaGAnErn
	zGZoeeuPK1z+l7kR05eonh+GJW9Zq4sJ1+jRTlViIJhustyGcU/5KJGHLSm8aWpnPGSsv/
	YontjTXBM2tkzLF9fa3LkBDgoUi6Y9cD+eNSjtKKptRjy1mLIXyGgMbPIH3Yemd5Mhd0gJ
	Emv55BqIBg9+7QjrKI/rOjgR6hSNTKoNhtbI4Z4spIK24n+8b1XugqlQjlvg0A==
Message-ID: <dc8e2ba48d182c8ff9654611d61a97299b7a5856.camel@pengutronix.de>
Subject: Re: [PATCH v2 06/14] phy: allwinner: Add Allwinner A733 USB 2.0 PHY
 driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Alastair D'Silva <alastair@d-silva.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai	
 <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel
 Holland	 <samuel@sholland.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Stephen Boyd <sboyd@kernel.org>, Brian
 Masney <bmasney+clk@redhat.com>, Jerome Brunet	 <jbrunet+clk@baylibre.com>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>,  Mathias Nyman
 <mathias.nyman@intel.com>
Cc: Andre Przywara <andre.przywara@arm.com>, Enzo Adriano
	 <enzo.adriano.code@gmail.com>, Vinicius Pedrosa
	 <vinicius.eduardo.pedrosa@gmail.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 11:09:14 +0100
In-Reply-To: <20261130053428.253765-7-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
	 <20261130053428.253765-7-alastair@d-silva.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_020917_296117_D147AD83 
X-CRM114-Status: GOOD (  12.02  )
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

On Mo, 2026-11-30 at 16:34 +1100, Alastair D'Silva wrote:
> Add USB 2.0 PHY driver for the Allwinner A733 DWC3 controller.
>=20
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  drivers/phy/allwinner/Kconfig            |  12 ++
>  drivers/phy/allwinner/Makefile           |   1 +
>  drivers/phy/allwinner/phy-sun60i-u2phy.c | 232 +++++++++++++++++++++++
>  3 files changed, 245 insertions(+)
>  create mode 100644 drivers/phy/allwinner/phy-sun60i-u2phy.c
>=20
> diff --git a/drivers/phy/allwinner/Kconfig b/drivers/phy/allwinner/Kconfi=
g
> index 7518c4b5c379..f8dc4931378b 100644
> --- a/drivers/phy/allwinner/Kconfig
> +++ b/drivers/phy/allwinner/Kconfig
> @@ -68,3 +68,15 @@ config PHY_SUN60I_COMBOPHY
>  	help
>  	  Enable this to support the SerDes ComboPHY controller on
>  	  Allwinner A733 SoCs.
> +
> +config PHY_SUN60I_U2PHY
> +	tristate "Allwinner A733 USB 2.0 PHY driver"
> +	depends on ARCH_SUNXI || COMPILE_TEST
> +	depends on HAS_IOMEM && COMMON_CLK && OF
> +	depends on RESET_CONTROLLER

Drop the dependency on RESET_CONTROLLER, this is only needed for reset
controller drivers. The consumer API functions have stubs.

regards
Philipp

