Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F80606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxQmiJAR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC4X8zuw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JjiDeir0sJ/0X9nEx9Ay4KUcCqX1Xe1mjYtrFVW8NK4=; b=kxQmiJARzRfaiu6n4SJUJkkc8y
	lYW1AiGmeFRlakkb/KXSqSY4O2lQa0ZSDwqAC6PtHqiN7I4+KDYFvXACGrPBWCW/NCwogpwxJE8iJ
	0vE8BNTUSLjE579u3QoiIxeEN50EBZTmOA6a/1x94z6Yl9OYaAEgRMoj8l3ieRoRH49VsIMW33P4c
	lc8fh7LMmAwef+9Rbx7vvaUcP4WRtAx/jmescMTSEA/pakbtl8/mIQTnh4/WxHVFcE4IOATftkmDl
	Rs6Nd2tsJoD+/SCR1rawF0g6NZvfAikhaw6iSQSp//RExfrSm4xkXsydPP50LNntu16P5y5PyPzQB
	b9n5B0yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi5V-0000000G9R1-0itu;
	Thu, 10 Dec 2026 17:37:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi5T-0000000G9Qu-3y17
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:37:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 046B9605CF
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:37:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C5A1F00A11
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924266;
	bh=JjiDeir0sJ/0X9nEx9Ay4KUcCqX1Xe1mjYtrFVW8NK4=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=VC4X8zuwUGtsUtGTLyV6BnvngU9u1ioIdIA3Yizx1J+mGpQQb9abiHsJPn8JTHfvT
	 +HitjdC3nDbESeaF2iodYGEV8BxQr6T1H2xPtCFiKgtbW2chBfnEfvQ62BzLbjIZHs
	 fp/Yshw1HctUudqlmvAbzhhSWKOh/DqEgQ+WSz3IdZIk6gWTZAxtRi+d1atlKF+OXp
	 7DHQq4DaDLT/YvVfz45+P3Em5xFOo3F2ueoeiWUD9VSayJbgp/Az8C5acEbFzDUWBl
	 yAnoGd6wGi3vWnGDhneiBYPZTrEPESO+t2AV4QsMSIAatvXhIoYSU/cOqY9uLRKWdb
	 TrGZKa8D4jayw==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b2069b8551so717191fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:37:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnFOtFOM8/4KUFY8Bpa1MfaFceZ2ZQYAIz0d0kBZDo7FHgf9fYO1mYnQ4mIXyZGWX7D0WtLQqWg7RA8G+Wb45c@lists.infradead.org
X-Gm-Message-State: AB4q+uHv+JNGIO2M7i6EzxZGrAHwDdKiTCBIKleRuvdDx72UzxOBpYo/
	Oot1sYRABMVO/PP1H0RqwHXRs9LZ2fHHiptmWVP4yqdiyZDZ35TJy0ErWc1OnH3zCxJCzKl5VeE
	Pl/h2n75/NQu0HWTeb07YlprMK8x/k6A=
X-Received: by 2002:a2e:a99b:0:b0:3b0:2810:8c63 with SMTP id
 38308e7fff4ca-3b0447fd125mr15219921fa.13.1796924265138; Thu, 10 Dec 2026
 09:37:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210152926.355111-1-pmazzini@gmail.com> <20261210152926.355111-4-pmazzini@gmail.com>
In-Reply-To: <20261210152926.355111-4-pmazzini@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 11 Dec 2026 01:37:30 +0800
X-Gmail-Original-Message-ID: <CAGb2v64f8h56SH2D5JrpdHiczDy1q4=CUW4cyNHeKVT3_P+zEA@mail.gmail.com>
X-Gm-Features: Aa3M54qePlwOLV0hn080-CwwQ7yzzANRWqwwEDfrnHiW9jEfRpCfGByDq7ZaE3c
Message-ID: <CAGb2v64f8h56SH2D5JrpdHiczDy1q4=CUW4cyNHeKVT3_P+zEA@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
To: SoC Team <soc@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Andre Przywara <andre.przywara@arm.com>, Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, Pablo Mazzini <pmazzini@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear soc maintainers,

On Thu, Dec 10, 2026 at 11:29=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com>=
 wrote:
>
> The binding now lists one interrupt per implemented IRQ bank, and the
> A523 has no PA IRQ bank. Drop its interrupt.
>
> Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO inter=
rupt")
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Could this patch go through the pinctrl tree together with the two other
patches?

This series is a DT ABI breaking change, so the three patches need to land
in the same release. As we're close to the release, having this one go in
through a different tree adds coordination delays, raising the risk that
we actually release a broken DT.

I have no other fixes for the current cycle.


Acked-by: Chen-Yu Tsai <wens@kernel.org>

> ---
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/=
boot/dts/allwinner/sun55i-a523.dtsi
> index 85ef492ffeae..fc4d714a96ea 100644
> --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> @@ -129,8 +129,7 @@ gpu: gpu@1800000 {
>                 pio: pinctrl@2000000 {
>                         compatible =3D "allwinner,sun55i-a523-pinctrl";
>                         reg =3D <0x2000000 0x800>;
> -                       interrupts =3D <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
> -                                    <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> +                       interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
>                                      <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
>                                      <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
>                                      <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
> --
> 2.53.1
>

