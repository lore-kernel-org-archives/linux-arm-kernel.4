Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997A8606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rox/hOTl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDXJOp+8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gl++RR2K3R+VbYoVvJvOMg7/zRMgpNjSrkU/x8sSgtc=; b=rox/hOTl+PHkB3gl14HZKAE/DO
	gCmwyBMWBC/rCTSmB69Td+1JSyLO6+FB6Qcyt3WmLq3/whC/AEEKwMP2Omf2LdaXFU0JpqGmZHftR
	1tJXfcywn53zWb49tzIrHbXqJ13VLgWh4yf3dxHImxdvq3kw83PzfrywND89KJVwSJ/6/L1tPD6Nk
	ZxHbVfAB3MN9Go/nLarlFtbLXuqmMx/Mrg7TsTMecHPLabvwTK/27sEzYL8S7OLh4DWt00fu9OCpY
	gEZzITrZpdhScskiSgt6TQ1qzjxL2efPne7VfTaUu5ylom06aKXGl4n7zOTsIsv5f/j6eZcIs03L7
	tIZUKujA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7K8-0000000EqTi-2D1i;
	Thu, 03 Dec 2026 13:58:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7K5-0000000EqR0-2R2S
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:58:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C83FA4182B
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 13:58:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD421F0089B
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 13:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306288;
	bh=gl++RR2K3R+VbYoVvJvOMg7/zRMgpNjSrkU/x8sSgtc=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gDXJOp+8TmZ463RNTIJIBX7YUq3KtEkWZPPqRCHIvRmNZrPL56LLHVue/Th8HaZbk
	 x5VhBhiNvzed6XeA5vAJU+RQdcvEBhOrNA+jVhLPW6noPhEKxYFGuNbASEyvRWSh8+
	 VTJYEWnvyzr+SLf/tenmlhnWhVIEmNFZcyMkNuTjptFCVLcJ4u9fa0y0Mk4VYjnSDZ
	 MELc92l/PAy6U28+Pz/lIoJKeZNcQEtWTh8rddnijAEfIRtQIQN959rbnhU8SxIopd
	 90ni+hoRhbxiZDxfsHt/1K5EkcU7sDW5mDTlXohodL8Cp0vXyjBaURCpmgm+ltPTW8
	 U40ZE3HNZswPw==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so5940831fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:58:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH46I6z5z1PTb9rInDMBrkO7w53mVC6YhexD751KRuD5Pm00AVIEGqQQ9flVsmeIdQOnpNCa9Z1vIJ0uuIzbptJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/ApOGSD0Fx/v/lZ/PkyWFjQ/RTW31vVO6C52HivJ4Y/QBNXBLB
	VRs84We+zvlMUrmsyODk6HHb41T/SseTLaxJJWS4SMhKW5GmNvvQTyGJDnzlJHUaWU8R5NZKVyY
	z+1srEFDo5DehoJ//IfGyFKU1DpaBnaw=
X-Received: by 2002:a05:6512:1107:b0:5bf:c17e:a63a with SMTP id
 2adb3069b0e04-5c1bc7fb7a7mr11971840e87.28.1796306287107; Thu, 03 Dec 2026
 05:58:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261001022415.913959-1-iuncuim@gmail.com> <20261001022415.913959-4-iuncuim@gmail.com>
In-Reply-To: <20261001022415.913959-4-iuncuim@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:57:55 +0900
X-Gmail-Original-Message-ID: <CAGb2v67XbFm4AbxLouQ4YBuq-XJe_1cYgEpQgRMTHHS0cDZGSg@mail.gmail.com>
X-Gm-Features: Aa3M54p9vnyQ1KIRoo01iV-VUUn9m0duFydJGk7vFvNOXYSPRBSFYQMQwLfsdHI
Message-ID: <CAGb2v67XbFm4AbxLouQ4YBuq-XJe_1cYgEpQgRMTHHS0cDZGSg@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] arm64: dts: allwinner: sun55i-a523: add I2C0 and
 I2C1 pin groups
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Andre Przywara <andre.przywara@arm.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Oct 1, 2026 at 11:24=E2=80=AFAM Mikhail Kalashnikov <iuncuim@gmail.=
com> wrote:
>
> Add the pin groups for the I2C0 (PH0/PH1) and I2C1 (PH2/PH3) controllers
> that used on some A523 boards.
>
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> ---
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/=
boot/dts/allwinner/sun55i-a523.dtsi
> index 85ef492ff..0ec5d19f7 100644
> --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> @@ -147,6 +147,24 @@ pio: pinctrl@2000000 {
>                         interrupt-controller;
>                         #interrupt-cells =3D <3>;
>
> +                       /omit-if-no-ref/
> +                       i2c0_pins: i2c0-pins {
> +                               pins =3D "PH0", "PH1";
> +                               function =3D "i2c0";
> +                               allwinner,pinmux =3D <2>;

> +                               drive-strength =3D <10>;
> +                               bias-pull-up;

Drive strength and pull-ups are board level properties. One board might
have external pull-ups and thus don't need or want the internal ones.

Please move these two properties to the board level.

> +                       };
> +
> +                       /omit-if-no-ref/
> +                       i2c1_pins: i2c1-pins {
> +                               pins =3D "PH2", "PH3";
> +                               function =3D "i2c1";
> +                               allwinner,pinmux =3D <2>;
> +                               drive-strength =3D <10>;
> +                               bias-pull-up;

Same here.


ChenYu

> +                       };
> +
>                         /omit-if-no-ref/
>                         i2s2_pi_pins: i2s2-pi-pins {
>                                 pins =3D "PI2", "PI3", "PI4", "PI5";
> --
> 2.55.0
>

