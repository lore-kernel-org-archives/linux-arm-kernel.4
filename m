Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E1E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=02rrA7i2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBmPlrP2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XfgN6mc7ilY5bFaswQAj91X2iINvClCNQnGlVAkQ1ss=; b=02rrA7i2EY/2+QQhTachkDXQEB
	KAR5KWPBNWdM57W9SpCpma+/QUOCJ2VJ//ErmOGm2hcOznmYM2vJa8hXV3R3sjzjTHIOwAbdLAgrd
	zS+Wlbn50QHdeL/GESR8rKl0Ptr6nQOOqt/lNNdHzApiB7JzDr8IZaeAASDtLa42jLhxI+ahCCIC7
	Tp6u852FsFkKtBTOFCGQ+YgIS0MHIj8Dh3WZtsGxx3Zf0aTTOWfzPONRNJOLzmvxS/4yYaIbiEBph
	pajf71lKMT741i5oG1s5t0sr9MzjWsRsHR7imKDGnWd8QasAddS33ZOdpo8/Z2SETn0W7K60nlELD
	BL5KaKYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE7O-000000063L4-0NTd;
	Sun, 20 Dec 2026 10:26:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE7J-000000063Jq-0AZY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:26:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12A6260CC8
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:26:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBD01F000E7
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762371;
	bh=XfgN6mc7ilY5bFaswQAj91X2iINvClCNQnGlVAkQ1ss=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=HBmPlrP2zWYWFYr1VrLFscOuuahGlwYVkBDSfOiQU5RjTMi6gbfqycy0cz/Bh9DAW
	 EbPV8ncVSiJ26v5GRw++wtVe1Y+d0m+g6WaedRu06Mv+aNEuOv7hEnu3mu0x37HQx3
	 kmNwOQXL38YUIS8Sp9Jq5KIxB/eNqvugB7x3y630hpRbTiuXF2T8p2tlA4Dp1LA/OD
	 Xn0uhG1KA2TSdufF37ZcxYn42GkpCLUgpRFlLdAOM39wsEQH/pMnxqzITjxhXCZs8+
	 ybHbM4W5OWnxHMg50kvJiupcQ/0Ycvk4xpVsW+doiLtdY9A34hM72aSChiXUNbbGF4
	 +vdlTgpulys6A==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so27690761fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 02:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZA9JwwztgUNaTNwLey9mHQ45y0pA6+zPGp5sLFkvXsRwQJk7ghXKV0gpGVFSHizVY329lEAH53srrlHQ4c3Oe@lists.infradead.org
X-Gm-Message-State: AB4q+uHZB6CpAsvigBS/bm1H1LyPZKjnUekOz66gftCFVTHSwHaXnmqt
	tRBJMIgPjiy1Gzk0I+bAK6q6/3uvqSgnFQLg2qkaNoM3fO46e3/QGHfD+r4uKTdzchzN8kI9tFN
	jPmW33VjYaI7mtC1/SVQxQzC43RVokqc=
X-Received: by 2002:a2e:bc05:0:b0:3b0:2508:20bc with SMTP id
 38308e7fff4ca-3be7261bea4mr7860751fa.15.1797762370141; Sun, 20 Dec 2026
 02:26:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130020253.3574516-1-alastair@d-silva.org> <20261130020253.3574516-4-alastair@d-silva.org>
In-Reply-To: <20261130020253.3574516-4-alastair@d-silva.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:25:56 +0800
X-Gmail-Original-Message-ID: <CAGb2v67kPe2R6vHJ=-308-o9eWrdLbg4B2zdumVTaySs_6wUkw@mail.gmail.com>
X-Gm-Features: Aa3M54pqbsL5SR5vkWs-pDZiaDuaypjonpuHYhwGuKVumUDyaGIo6Saq0M-KKPE
Message-ID: <CAGb2v67kPe2R6vHJ=-308-o9eWrdLbg4B2zdumVTaySs_6wUkw@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] arm64: dts: allwinner: sun60i-a733: Add Crypto
 Engine node
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	Olivia Mackall <olivia@selenic.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-crypto@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:03=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:
>
> Add the Crypto Engine v5 node to the Allwinner A733 SoC dtsi.
>
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index e062b08006da..bb0556ddee76 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> @@ -546,6 +546,18 @@ mmc2: mmc@4022000 {
>                         status =3D "disabled";
>                 };
>
> +               ce: crypto@4603000 {
> +                       compatible =3D "allwinner,sun60i-a733-crypto",
> +                                    "allwinner,sun55i-a523-crypto";
> +                       reg =3D <0x04603000 0x1000>;
> +                       interrupts =3D <GIC_SPI 168 IRQ_TYPE_LEVEL_HIGH 0=
>;
> +                       clocks =3D <&ccu CLK_BUS_CE>, <&ccu CLK_CE>,
> +                                <&ccu CLK_MBUS_CE>, <&hosc>;
> +                       clock-names =3D "bus", "mod", "ram", "trng";
> +                       resets =3D <&ccu RST_BUS_CE>;
> +                       status =3D "disabled";

The crypto engine is internal without any external connections. There is
no reason to have it disabled by default and then enable it per board.

> +               };
> +
>                 r_ccu: clock-controller@7010000 {
>                         compatible =3D "allwinner,sun60i-a733-r-ccu";
>                         reg =3D <0x07010000 0x250>;
> --
> 2.53.0
>
>

