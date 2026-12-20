Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F00606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mVh2532v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+zzwy1k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9cH+hvydHKXKfJI2SDZUNaEFq5RvQyBGQO+ulJwQ+9g=; b=mVh2532v8EoF8Ys+yGiXhUgdA0
	EtaFDr5iK9stEEbdP0f4XT07stI4HTJYzns4y1eDwkqTBvdI0N9mwmfIOJPjiQMqtZTlZvyojDFMe
	dTpb3RFkA5v56xQ2BRFvAaT7sfo4i5OH5kWDQF6Ifp3jxrafLe1GIYGjv/Iamv0WSGrwOCMf4z21a
	NWp4mNQcP4uN8FCDny3oOk1i1VfVNcPLr5ESPf+TYN4ihRlBU3U+H4IRHIO3C/aJgRyuqKbyD+cld
	w6eH4JCEE36ExG3/jhlYYHEACh+2lXmjmdQW6ii4rfxtrgDjbkRi47eJATrr+vSJqJzaalTI/jhJM
	c1tuunlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCl-00000006GwL-1dqi;
	Sun, 20 Dec 2026 13:44:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHCj-00000006GvC-14Xo
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 13:44:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 53B436175B
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 13:44:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1331F000DA
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 13:44:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774240;
	bh=9cH+hvydHKXKfJI2SDZUNaEFq5RvQyBGQO+ulJwQ+9g=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=c+zzwy1kL8rFq3uJIwyXIhnPR4PtY5Swn6r9kjkbl5119U+4LUXOI6/+kr4MvBC0O
	 ceUAZKKF7k/SifGMQB32/Ej8P3QFD230ozw/aN5X2lGkNDl5wZbX1L0PRNycKrt/vg
	 vqDxre9XjYD1XLwC8iz3W3i6Bcf8hyeSjMinHkkI2uJMqqq/YglQfc35vD/UmKvfqt
	 Xwfn2+PZZKqDeVdk5kGe85umBhoX3C75GNGAkZT4IDFxE55d+w4Tr/RmPhWF41S11t
	 gLXGFSxY3a5QieknH+zF3qyyLEawwC4zwF+xIOfVB4TC4OeBlybtXK7MMyPazp0bgE
	 MEWiBZzeDIs0A==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3be058bbc73so9766591fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 05:43:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGyDkvMIkJPMzq5ZzJfbIXU0WammjWSI8FvvMDkkW4fMMgDl5ZebhnrhOjEbZK1kGLHG21I2leAvO9vS8/0lA68@lists.infradead.org
X-Gm-Message-State: AB4q+uG+kTEz6PTLQLqNCcVe0m5tVtKotUOD5GbAatCoGCQRc/zlm1vv
	+TnYLfrn8r2IGmqTsU3mw4WWVBIg5WLkmLo/uEh8lRueeT6onZw3/++BDoKBV+nfvu845u1Ooqo
	5GLu+gcqT/8niYW46Q9I9Ebz94kgiV50=
X-Received: by 2002:a2e:be23:0:b0:3bd:b2ea:c545 with SMTP id
 38308e7fff4ca-3be6f6d184emr10548241fa.1.1797774238278; Sun, 20 Dec 2026
 05:43:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214221138.17409-1-paulojjj@gmail.com>
In-Reply-To: <20261214221138.17409-1-paulojjj@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 21:43:45 +0800
X-Gmail-Original-Message-ID: <CAGb2v67-d+2k11nQyZtAuozQfg_pzPOX+w5nvCRQxLFkn0hb8g@mail.gmail.com>
X-Gm-Features: Aa3M54ojLEe_cstC3vuZJWDTzNOD-dhkqJbMX2NtLJAEkQdUXRO_lu7o9TFZQO8
Message-ID: <CAGb2v67-d+2k11nQyZtAuozQfg_pzPOX+w5nvCRQxLFkn0hb8g@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: allwinner: sun60i-a733: Add watchdog node
To: =?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, 
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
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

On Tue, Dec 15, 2026 at 6:11=E2=80=AFAM Paulo Jos=C3=A9 Rolim Braga Filho
<paulojjj@gmail.com> wrote:
>
> Add the watchdog at 0x02050000. The address and interrupt (SPI 106) come
> from the vendor BSP device tree. The vendor driver programs this block
> with the same register layout as the A523 watchdog (control 0x0c, config
> 0x10, mode 0x14, key 0x16aa), so the A523 compatible is the fallback.
>
> Tested on a Radxa Cubie A7A: systemd's runtime watchdog drives it, the
> board keeps running while the watchdog is pinged with a 10 s timeout,
> and it resets 9-10 s after the pings stop.
>
> Signed-off-by: Paulo Jos=C3=A9 Rolim Braga Filho <paulojjj@gmail.com>
> Assisted-by: Claude:claude-opus-5-5 [Claude Code]
> ---
> The compatible was added to the binding by Nguyen Minh Tien's patch,
> applied by Guenter Roeck for the watchdog tree:
> https://lore.kernel.org/r/20261129162118.4157045-1-tien.nguyenminh@embedd=
edlinux.blog
> Without it, dtbs_check reports the compatible as undocumented; with it
> applied locally, dtbs_check shows no warning for this node.
>
> The same node (address, interrupt, clocks) is in the A733 dtsi of
> Alastair's U-Boot series, so Cc'ing him in case he planned to post it.
>
> Tested on v7.4-rc6 + sunxi/for-next (c9700803), with the A733 series
> this board needs. Patch based on sunxi/dt-for-7.5.

Applied locally on sunxi/dt-for-7.6. This branch will be rebased after
v7.5-rc1 is out.

>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index e22223797..1bb30bd6d 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> @@ -214,6 +214,15 @@ ccu: clock-controller@2002000 {
>                         #reset-cells =3D <1>;
>                 };
>
> +               wdt: watchdog@2050000 {
> +                       compatible =3D "allwinner,sun60i-a733-wdt",
> +                                    "allwinner,sun55i-a523-wdt";
> +                       reg =3D <0x02050000 0x20>;
> +                       interrupts =3D <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH 0=
>;
> +                       clocks =3D <&hosc>, <&rtc CLK_OSC32K>;
> +                       clock-names =3D "hosc", "losc";
> +               };
> +
>                 uart0: serial@2500000 {
>                         compatible =3D "allwinner,sun60i-a733-uart",
>                                      "snps,dw-apb-uart";
>
> base-commit: 2f8e02bf2c902f1cd995dbd770c6c13ee8e65349
> --
> 2.54.1
>

