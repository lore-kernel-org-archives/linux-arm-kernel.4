Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6390F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4p9YCJCo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl7eZbQl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=; b=4p9YCJCoVKfMkA
	5zcKPm746aELmqRGW/TIf3YT35kkUXg1oKBM1eFJqWiNq/s1ekx7PU+PyQaV8qcg42dDitBuSh702
	mF3quuQwA7Otw/pX9CqG2GAE/5Pj/D/Vpb4y5YT4lL9apENrjtMz2mH2rn2M6mRXrHALmCj+Fwmwx
	9CaINE16zIWhcKOHjcLkY4YwjUaIb3wWHlutiYHERqRuYpCaBynpJhFaHmxN3z45KQBBfsyInYKdC
	+Ii4jL37x1tXKLardzgIoVb9uG4ndNeQVCVbipRwKcVHtHocpnK2ASc+rOsYbF6ct5EYrGyI4oFIk
	H/59yVCl9VS1fmiRHE6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7PK-0000000G9uE-1EoU;
	Thu, 17 Dec 2026 09:04:14 +0000
Received: from mail-ua1-x930.google.com ([2607:f8b0:4864:20::930])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7PG-0000000G9tM-28AN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:04:11 +0000
Received: by mail-ua1-x930.google.com with SMTP id a1e0cc1a2514c-9a1861ba29dso324068241.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498249; cv=none;
        d=google.com; s=arc-20260327;
        b=TIM2I/srKa7lqSwwN4B7WMeBvyQpQ5dgGcrs5MWO/6Jz6FvT2D45N+cMpafpG8RwD4
         EAOJe5pmVdWmL8zvd6VlaD2UbcZk1TYOgILdKGPRbiizYDdXMzCV5cy5HMcokbqoK482
         cSbiOsSqJLyONHDoREopvoxKzRTY9737k/7qUZh6qOcmV8f1n+Rw/lA2Zwju51bYJ5/H
         2ysIBSurLFFCsSZw5+gB2zNuTXZwjjpbsdvlAwYymju7iUYMs0f/xmmOfVn+EyYgsTT4
         YUH38RbW1nBtiG0PjT7wPaU+CTrWFVMB+hpn573BNdqDdxoVoRfwnP4o3yDmC8MrTif4
         uO/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        fh=ErB0woTx/soGLS/osz6UxTfVk2M/jbUlAi/oyFiGyZg=;
        b=IpSh9OiNqM1MBzvKjghmOrfnR34IEMgy7iI6wsw/jzUIPYBUqiedQ4ZOM2+/JPsvya
         JGobBUp7zu2YufVpFIBRKdEtb6ndmxVfrrqlfwbW6YNYlEC4MbnFtVUyQBWL5jh70FLH
         afCDsMzmPGzntG/B1cF+rdmCWCuN1XZgSJr5CfLCrUeWpX0ZOkDvsBmHfBU1yYAzt7yc
         MYIPYjT7DKsPIv4aZti5XwnrsyBienibkxKBkQ2f0e83im3FhfkFRPMGk1PYadfBHNoh
         /+epsgGhNobb1aSQaZhel0Gr+dQAvpUZgO2iPQAAf0H851+uUTRCqTmy3WQjPHEtxIG2
         fONg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498249; x=1798103049; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=Nl7eZbQlHAiGdIIWeVQ1Cwy1TR9l4KcCMobqvrq3eUZCDGYvhxlW4gHPaVG+CCjJsq
         eLpFZFFmoKMwl0ZKg+gUZM5XTqh1B5TbCs/vatizvhTNwbKNAyIYRVQ0oElViyY9QTTa
         Z4APJTl7Net0H7Fu7/LPJUs2SNz/REFguyOdE4Sy0M7ajRkCYfDh9VJk2My4kVmtWf66
         X9rX/KFnf9E/pMTHpzbWmA+fyT/gEZjwTN773iiXMq2tBPegGBG/zKFSnPlEWfgP8W+9
         N0hMOaEFvihfSZYNsXGyivw/eIEe86CsAZgcb9g9hdxXDPrK5W0KETm3OGz4UKrMQJrs
         u5HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498249; x=1798103049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=rA2O5b6v/wGf79DiSi/1On9MAR8x31XYapAXUm+/Sikl7jhUKMvhY4FI8qwmq/feSZ
         /q6uIp37+kkIVKx1befo/I1GVbe3a9LwYyfVsjElAoLhtyidLqA03SWX1O4/NbtG4EIB
         yfwMnL6QJ5kNZNQ78tUXXFazF/Cvy/r2iCNM5PMJIBjP9c93HovfVHk24zvLY9XeGVk4
         oMshvvEjqBXdtXZLul36Ajv82c4Kq55qPTVUos3/Lvw4lHrvZd7ixx57IizSfmEbOK8q
         Mb6wi/yPCqU/om4oFx0dIi38dJxv/JToeK1RSjdRVTqhwmKWPKTUm5SWVvG62cZM/fGB
         27pg==
X-Forwarded-Encrypted: i=1; AL+hErGadxalha7HJgjSjeR0Kji0a8xoFuWLuXhWBVrnrjcSnzNxZm7a7Go4GXGj/fpnERnPxpu9qXkfAQMsSAesMSB6@lists.infradead.org
X-Gm-Message-State: AB4q+uFHdITkgVIyF5egDTEjLwmdzwuqe6YRNNIQoAtHFMmyXenNzs5m
	M7mlTjNtQO5UmvCxN6n3s/w399RKFJy8FuKj/qAqlItTnyPg4dkTMyMGeF8a7l/Xgrobjia/j4y
	aD+DGQOWjB7BfKZc4BMh46XavnZGMhFM=
X-Gm-Gg: AZFdTZdBMN7YGEvQWFpl0NPHNZbAzzZNYkzpHwZfBM2UxQMBB2WcVI57sNvGie4dsY2
	Bb97xE9f95ailZmxjmo7EO4P7sDD3tt2LA77ycbCbRxk6tySJcSf6FCLRMEpAxp9gQdboETgGN2
	jeLRuda4i2DBDoCW/GKKNmwmVnwC07NKoTRBdh+pMIacF8r5+HOuRRbW6BSHp+QO3nKkaNQp91S
	JXFMG3LI0GexMoHfIGJ+sIRiq3TpATb87kbY78uR/ZfcI9UG8fXx4Qd/9LJQGNa2Nui3rmc/nTh
	cbupkoDRebn5cMhltn2nFx3dCdmHmgSdk88+CUDXrSNMSiM0ZNDifmm5SQJ7/KZqpTn2ZoChpY8
	0jH1XUZgxZtRg+e50jJk6HQrg0JJRCwUXTy3Bzdq8SN4uV2UfmhZCDdX7QJ1CfqvoYUz7XC3wXZ
	clS9S/j/7kDiw3n4w7sgHaGobVkdO88GIvseoI/hJlfi1Y5c5Kn3tVcGp1UKy6JEZICbhSwt5pf
	86nWmlnOoL88KSPbZ1QuLksD5vNGGt3ywph+lWdn+zAMaTFgzIO
X-Received: by 2002:a05:6102:3747:b0:7ba:b5ea:c4b8 with SMTP id
 ada2fe7eead31-7dd6bed8a48mr194683137.1.1797498249219; Thu, 17 Dec 2026
 01:04:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:03:58 -0700
X-Gm-Features: Aa3M54q_tB1UXvTN-tb4cMDQM2OvQG8qEL_VAF00MnD6NYJxOx3YPnvT7mgE5no
Message-ID: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010410_560155_D83E764A 
X-CRM114-Status: GOOD (  18.51  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 1:43=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
> register, so the FIFO size and the features can't be read from the
> hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
> UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
> fallback.

This seems like it might overlap with what this series of mine does?:
https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b2=
15cfdb@gmail.com/T/

>
> The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.
>
> With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
> auto flow control and DMA.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/ris=
cv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> index 13b1e57166040..ab023fd1b26f8 100644
> --- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> +++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> @@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
>                 };
>
>                 uart0: serial@2500000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -334,7 +334,7 @@ uart0: serial@2500000 {
>                 };
>
>                 uart1: serial@2500400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -347,7 +347,7 @@ uart1: serial@2500400 {
>                 };
>
>                 uart2: serial@2500800 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500800 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -360,7 +360,7 @@ uart2: serial@2500800 {
>                 };
>
>                 uart3: serial@2500c00 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500c00 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -373,7 +373,7 @@ uart3: serial@2500c00 {
>                 };
>
>                 uart4: serial@2501000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -386,7 +386,7 @@ uart4: serial@2501000 {
>                 };
>
>                 uart5: serial@2501400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> --
> 2.53.0
>
>

