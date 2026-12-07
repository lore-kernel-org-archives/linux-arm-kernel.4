Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E88F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R7Jt7jcp;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ui6C97Dx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qfJwCxbllJm3a9a4CoznBP2yzvjcX3ZhwMg5dZzDdoU=; b=R7Jt7jcpPPgWTtqRAp381PPas7
	Pl0rxQCXzuPfABMvZ5M8/OZcFjF0Z0XDUr6hlMlqqzS1SrIQIQ1e96uNvxO/wh3HR3BwFD0lANfka
	zjvLnoHVbJIGIHYhtJNfNqiJzlOEl8lhmXkVt65euFhT2zMttTnfZ/Oa2x//WBoHjrHRjfc8lTKPz
	xOBVdfxd17nH27guS7viGpU+NnSQIWTYXbowk9bT7gb/nhHqtybIgbDZBPTJG9PGBkQmnk2Rk2NSH
	lcG/tHzvKzGiKQjbFIeUes3p5xGmik+qJZMvKgZ8JcgZzTSGDWAwP6Oi58fvrDqyx05sQI8mNM84D
	yaLFluBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSMW-00000004j2c-2Nr1;
	Mon, 07 Dec 2026 06:38:15 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSMQ-00000004j0w-3FVz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:38:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796625484;
	bh=qfJwCxbllJm3a9a4CoznBP2yzvjcX3ZhwMg5dZzDdoU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ui6C97DxciT77AG/bj9wkC7NStttxM8SGpo2lJwDh29GWUwoYCegD7jaFS8IuX95P
	 Khtmrp84gFf1B57+qUNmqwN9X7Irkga/1pmMNRllDBnQIm7TaK/hgaUIQ36WURBVsf
	 enShl85PLuP4wqF6jUXnUQQxpzVgN7U29PYS5SgfZ3oQykoykSz8z9/gy+Gw7HSbNx
	 uCztBHVs/ht1z/USZjrfXfDra/zgdRL9FDTPs2BxSS+9duSo0D2eeZN2CZUia6Scu8
	 M5z0h/IHb181e7qhGkysudk9rthS3AjFO1kXzELqMRcx6ARZ3RiYDt1HNVBZIN0qlU
	 gmOgQWJJK+U0A==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5ED8C60349;
	Mon,  7 Dec 2026 14:38:04 +0800 (AWST)
Message-ID: <06aea385832944faf0966e5f1c57185d0f46bb5e.camel@codeconstruct.com.au>
Subject: Re: [PATCH v2 1/5] ARM: dts: aspeed: ventura2: Add LTC2305 ADCs
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Kyle Hsieh <kylehsieh1995@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 17:08:04 +1030
In-Reply-To: <20261111-ventura2-dts-update-v2-1-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
	 <20261111-ventura2-dts-update-v2-1-bce5b5dafc1f@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223807_008991_7D32AA71 
X-CRM114-Status: GOOD (  15.99  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kyle,

On Wed, 2026-11-11 at 14:14 +0800, Kyle Hsieh wrote:
> Ventura2 has three LTC2305 2-channel 12-bit ADCs: one behind channel 2
> of the PCA9548 mux on I2C bus 0, and two on I2C bus 3 at addresses
> 0x08 and 0x09.=C2=A0
>=20

In the future we could do without this detail, as that's what's
described by the devicetree now.

> The bus 3 ADCs read the valve voltages.

This helps explain the motivation for the patch. Thanks.

>=20
> Describe the ADCs and expose the bus 3 channels through iio-hwmon so
> the voltages are reported as hwmon sensors.

That's a Linux-specific detail. Please keep descriptions to the
hardware.

I will remove this when applying it.

Andrew

>=20
> The ADCs use their internal 4.096V reference, so no vref-supply is
> described.
>=20
> Signed-off-by: Kyle Hsieh <kylehsieh1995@gmail.com>
> ---
> =C2=A0.../dts/aspeed/aspeed-bmc-facebook-ventura2.dts=C2=A0=C2=A0=C2=A0=
=C2=A0 | 21 ++++++++++++++++++++-
> =C2=A01 file changed, 20 insertions(+), 1 deletion(-)
>=20
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts b/=
arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> index f3dbdece3076..50e652cc37a1 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-ventura2.dts
> @@ -190,7 +190,8 @@ iio-hwmon {
> =C2=A0		io-channels =3D
> =C2=A0			<&adc0 0>, <&adc0 1>, <&adc0 2>, <&adc0 3>,
> =C2=A0			<&adc0 4>, <&adc0 5>, <&adc0 6>, <&adc0 7>,
> -			<&adc1 2>;
> +			<&adc1 2>,
> +			<&adc_op_fb1 0>, <&adc_op_fb1 1>, <&adc_op_fb2 0>;
> =C2=A0	};
> =C2=A0
> =C2=A0	leds {
> @@ -392,6 +393,12 @@ i2c0mux0ch2: i2c@2 {
> =C2=A0			reg =3D <2>;
> =C2=A0			#address-cells =3D <1>;
> =C2=A0			#size-cells =3D <0>;
> +
> +			adc@8 {
> +				compatible =3D "lltc,ltc2305";
> +				reg =3D <0x08>;
> +				#io-channel-cells =3D <1>;
> +			};
> =C2=A0		};
> =C2=A0
> =C2=A0		i2c0mux0ch3: i2c@3 {
> @@ -583,6 +590,18 @@ &i2c3 {
> =C2=A0
> =C2=A0	status =3D "okay";
> =C2=A0
> +	adc_op_fb1: adc@8 {
> +		compatible =3D "lltc,ltc2305";
> +		reg =3D <0x08>;
> +		#io-channel-cells =3D <1>;
> +	};
> +
> +	adc_op_fb2: adc@9 {
> +		compatible =3D "lltc,ltc2305";
> +		reg =3D <0x09>;
> +		#io-channel-cells =3D <1>;
> +	};
> +
> =C2=A0	dac@c {
> =C2=A0		compatible =3D "adi,ad5612";
> =C2=A0		reg =3D <0x0c>;

