Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008B0606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yoe2F/vf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DLSaTjE6;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j95p0Y5Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=; b=Yoe2F/vfjuf70JYN1HNKWuhxSa
	Olo1/N6EpgBplhp4cYCmHlft7G1XV+4C9Qb+cpk3/rFbALK61JmLohw2ZO9rsQ1ab97kW2xjOL0cB
	InxP8Zd7yXMjuOABIDu1y2XXI1crxMa7QnvBeUp+TQK26bp6/C2WTLhZgiC98C387cgPPqudvXbLe
	3vWeK/5FuJqnAXopRRGz+6YbqKtPeHRc7l4Xik3uRyvWRgGKiDJcJg7j06iomB36iy5E5x3FrL3eK
	/8B3uiNVXWCd7uEBOI6+XOo9KKPvdjECxfG8YHggr9Uw4K92LZVGcdjxK+AP+nsMd1DP+1u41C1jT
	PxY339Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf4b-00000007BC8-3Pii;
	Mon, 07 Dec 2026 20:12:33 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf4a-00000007BBT-14ZR
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 20:12:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=; b=DLSaTjE6qLYSwQjpYgdLZ/o6vb
	8SuXReALWbQWNlChE0Fbxa9x6EM87w8LEVdiW9H0YjrAD9nooGi/z3oFtGS2OfTL2z44nAhTrJmYA
	EUdW+T504YC1XOMMDh3T82ZVewkafUjBDXlE3ZtZx2ZC9VJ0FdK75hifW30v/jBaKYRqHr5DL9cFs
	H5zIL45Yy92ueyuWrnc0yfq+4eLGFuBVXCSnNZzeHjrwwHUbSVADGGCHr1Wx+eckE6vsfB0AaL1yw
	BMONJybhhNi+jKZYRAew2UbnWRINiizl34ghYJBrw/0IBU2TJWY4wpxU9oQ8AxDeQSV78DmPJflCb
	Oa9npkUA==;
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf4U-0000000Go1w-2Adt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:12:30 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so34322775e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796674340; x=1797279140; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=j95p0Y5Y6xzb7sAcaovzBsK/+7HGWnnoLBjeQpnV5A5rGTGfJXorWssoB/kk/yus0/
         qvDDKTgLNOz3Ofw8yDs8OgizpksHJvnrqRnF4Wak41eQpHt64JZP3QCEX21pP6dnBPg5
         7vPLK2dN8ggROTdm6k3rKA5OaYRO5CXeSH265MbBH8ZRACS8EqWKyGNhCMfbtrf9DLKe
         CqS6DuQX8EcuYCop1iTlAngoQgQB5JXcmS75X7+z2fpwsklRNkECShYbRawUBkFo0ere
         WDfSZfcx5QaQVwGAeNwchBpSvho/Ltdhu4sHrmKTgjVLzE5q0ssBfJSZiRuBR4YqeKj1
         XdnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674340; x=1797279140;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=JNfvhUUlz2nX3pdvKWlRyI/9YjJ6CmMpXCOOW0Sz8fRrMHJQ08klH00o1T7mSoqFzJ
         FBieeIRoNNVRB9DXl5EibAshCwWExe75A5QLC5+mHtieMPZ8NMyqCw1LxnOdZ4EsE+u/
         Fze91FXX9ZB/3UDBDo+gRLaSA7Eh+EauYzdo+KtqHja06K2/rYwuP8nH6slOIcrm4ayC
         wvY9LOvW5iefD1No/3kKsuMVaIMnPiopWD+6HU9P7lWFyD4FM7mlL/tBrzpYGEezDXld
         zwm5ZrLQSYguDEvUwaX0O9hXtFeCaf++xEaxlYuiwtVkg47szvB2SBbeg8/DhIBJhWBq
         eqPA==
X-Forwarded-Encrypted: i=1; AL+hErGpm5dPxAtCCDeRoLuZ4R8gnBocaHFMgFv9oI3UkL3EHK4BI1e6W1X9/en+QrOftfKuN+5uzwc0GFtn0q6PwbpI@lists.infradead.org
X-Gm-Message-State: APuU4Z8lendKWWYSBxk35Z4dFjzcSHVcxbK8QfAvzy135rcHbmyFpX5v
	q3UBC0AZhQAdQVO3+iBDuFTj0FDVSZ7+MyFhxdT8q8F2ogq/SH7aSysZu1GwfOXbFq4=
X-Gm-Gg: AZFdTZenhRzLIS2Uo2RXD4WWvNHJmcv+Uvua2ELjEr4A+SGFVKw//XwihlMvO8xAjKs
	HWeCmFMAoSciCQMMcEHBciMgIZGxjoqcvxS4kQcBtTobOqZwSzle6iGY/PCpaAN3m/dHSWLcl8t
	HVjKkEpGReFlhxFCh8H0ps84NZUsFjTda3hkChHzY38FNxLWremtwj/ghz/ioW616/e+xfxu7ij
	k6Nm6ZRNI64Gb/2nYt8lqRzMAArg6/Qn8+y3sLMXDLo3pPfC62CXbpJZlSEF8bMH4Rrq7DWXJlO
	KSaOM0ThoPkBKK7LX8kLpMP9CQMLJ3csW2rVfBbQ9ERTCPcraV/7CpWzUI5i4pTKJXQ+sjlNPYh
	HqwtKY8DYwRx/PT1WjdYsurzfWSocVD0Ru/INMj43uQb4TllZfdz08PxpT5ZuKk+MM1ccGHIwOl
	B3GLI+J14/vI5MW4nju0M+cL6tPj70+ZLSSr3+eYPpgV98hOLNIE/aOQ1dqIQwoca/UW4tt8Dy3
	NMqWqmOlzMATajkAZ2ukBxDXFAZAEEaQsWg1P/gbrTcbp2qqct1vpUSvQAJ0rYMB8XekceqHLUK
	yFt0IK5sToW2Gm8JfAj02W5mbkin5adoqN33kg==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr241499875e9.20.1796674340264;
        Mon, 07 Dec 2026 12:12:20 -0800 (PST)
Received: from [10.107.160.30] ([80.233.70.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c12652sm13030275e9.5.2026.12.07.12.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:12:19 -0800 (PST)
Message-ID: <b3fa802af9c1a18280f8855b92b236c71ea5b620.camel@linaro.org>
Subject: Re: [PATCH v2 6/7] arm64: dts: exynos: gs101-raven: add S6SY791
 touchscreen
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>, Dmitry Torokhov	
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi
 Shyti	 <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar
 <alim.akhtar@samsung.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 07 Dec 2026 20:12:19 +0000
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10+b1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_201228_562400_6CA880E1 
X-CRM114-Status: GOOD (  16.29  )
X-Spam-Score: -0.2 (/)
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

Hi Lukas,

Thank you for your patch!

On Sat, 2026-11-28 at 14:51 +0100, Lukas Timmermann wrote:
> Configure USI11 as SPI controller and add the S6SY791 touchscreen with
> its supplies, reset and interrupt lines.
>=20
> The touch SPI bus can be muxed between the AP and the AOC coprocessor
> via TS_SPI_SEL (gpp26-1). Hog it low so the AP owns the bus.
>=20
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
> =C2=A0arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 50 ++++++++++++=
+++++++++++
> =C2=A01 file changed, 50 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm=
64/boot/dts/exynos/google/gs101-raven.dts
> index 7c4273796a22..02b19e39055a 100644
> --- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> +++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> @@ -47,3 +47,53 @@ &framebuffer0 {
> =C2=A0
> =C2=A0	status =3D "okay";
> =C2=A0};
> +
> +&gpp26 {
> +	/* TS_SPI_SEL: low =3D AP owns the touch SPI bus, high =3D AOC */
> +	ts-spi-sel-hog {
> +		gpio-hog;
> +		gpios =3D <1 GPIO_ACTIVE_HIGH>;
> +		output-low;
> +		line-name =3D "ts-spi-sel";
> +	};
> +};
> +
> +&pinctrl_gpio_alive {
> +	ts_irq: ts-irq-pins {
> +		samsung,pins =3D "gpa9-0";
> +		samsung,pin-function =3D <GS101_PIN_FUNC_EINT>;
> +		samsung,pin-pud =3D <GS101_PIN_PULL_NONE>;
> +		samsung,pin-drv =3D <GS101_PIN_DRV_2_5_MA>;
> +	};
> +};
> +
> +&spi_11 {
> +	cs-gpios =3D <&gpp23 3 GPIO_ACTIVE_LOW>;
> +	num-cs =3D <1>;
> +	pinctrl-0 =3D <&spi11_bus &spi11_cs>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +
> +	touchscreen@0 {
> +		compatible =3D "samsung,s6sy791";
> +		reg =3D <0>;
> +		spi-max-frequency =3D <10000000>;
> +		spi-cpol;
> +		spi-cpha;
> +
> +		interrupt-parent =3D <&gpa9>;
> +		interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

I haven't looked at this in-depth, but noticed this one:
All pixel DTS files use interrupts-extended. Could you please
keep that style.

Cheers,
Andre'

=20
> +		pinctrl-0 =3D <&ts_irq>;
> +		pinctrl-names =3D "default";
> +
> +		reset-gpios =3D <&gpp26 0 GPIO_ACTIVE_LOW>;
> +
> +		vdd-supply =3D <&s2mpg10_ldo25m>;
> +		avdd-supply =3D <&s2mpg10_ldo26m>;
> +	};
> +};
> +
> +&usi11 {
> +	samsung,mode =3D <USI_MODE_SPI>;
> +	status =3D "okay";
> +};

