Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F29606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lzkLeoat;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8fO53Th
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+0nC2KIsYqS4hSvhytXXqSzu4eE0Yx6v9cpgo5fdQ/A=; b=lzkLeoatQSI4FmOnPK7RX/ykmT
	IK+M56nxnLBg6MA98p3BlSWzCsN5GEolVPm3FZdInCM+KQbO6FRXrVYHi3gfn3BdYfG2ihJae3OQs
	Vo+KNgkJ/Y97XN9N2AquOn35TgvbsSfhdvZvxllPj1oRk8C2jZn4ZU5utq7bP5U62jKutKF9Fx7M/
	0bfJq66/tGIJj54Ye9A0VW4a+0J6GJuqoIrSf7tpfxnCpSqX2sG2ihd2YZHk7a7Uy0XOhS9aQJmRa
	HoSkbiNVuNcgy+JA55zYQPe2kWD791FUCyLFYYWtJzOGe+twanZYjfs7kJHe3wSi6qEvdlJsnoIR2
	RLnaESdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDz6-000000062py-2sG8;
	Sun, 20 Dec 2026 10:17:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDz4-000000062pK-3Buu
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:17:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6653605E3
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:17:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FADA1F000D9
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761861;
	bh=+0nC2KIsYqS4hSvhytXXqSzu4eE0Yx6v9cpgo5fdQ/A=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=d8fO53ThheDGKivQT460WJWkSUZ2sBrebLRrfVCkK9YF5q51qmZ2S/0JE1wvsP3uZ
	 8gNmgve2k97PpOfBN0zghi8WyZDo+OvP6G5Uz7XI5ITyTv9uJgSqfH97IrX8Pjapm3
	 HWjK3Q8CM5hsSY/7ktVBxAyvk456Zsf2HiWDGPh5D3F+m3l5M84HUjspoAvNpXSa2W
	 3T2a8i4+YNrSmGJCbNQ+nOQgtwdWUdw2XuhtDCAqLQ315PIeWJE87cMuhA4rD/fFQx
	 MlB57EDxHO7o0Cfu3Y/kLBe1zhyQuepWdVLFvB+bWpnPrwFLdpr3OPikDCF/TKjMmP
	 lHG4jMQVkhLQQ==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3be8dc1fb92so7890141fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 02:17:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVh4kW0UQge1sBkxvfOT3NlT5BFfsyoypLtlIIhgE+cyrcH63sDldB7vuoY+UpGaJQW2wNEgPfD1XhUXIwFHKT@lists.infradead.org
X-Gm-Message-State: AB4q+uGJdgKF9jD7NY8qtKB66PpwCj9KnkqI4hETarNb9DKn1OdjWdU0
	EWXaDhaFhtpPdOzfIOCgkQ0dpgRPteTLijg1GFEDckZbdl1iR26TmiF683U5y3UaRix+gLi1DAL
	6DgxooUH0SEv4uNOk5p2NxP5GcwVxRH4=
X-Received: by 2002:a05:6512:a83:b0:5c5:7512:5857 with SMTP id
 2adb3069b0e04-5c580a46ac3mr702893e87.39.1797761859927; Sun, 20 Dec 2026
 02:17:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:17:27 +0800
X-Gmail-Original-Message-ID: <CAGb2v67FPtp3BrtBcZb6R-ESV07fkj7Qx1S1x+gdRuX-hC9EcQ@mail.gmail.com>
X-Gm-Features: Aa3M54po9YUzviC9IEUot3_8yKVV8OvX_Ga77nBuLG9QsXCOdTXg4Yml2FfhDXY
Message-ID: <CAGb2v67FPtp3BrtBcZb6R-ESV07fkj7Qx1S1x+gdRuX-hC9EcQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] arm64: dts: allwinner: a733: Add DMA and SPI support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, devicetree@vger.kernel.org, 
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 4:12=E2=80=AFAM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> This series adds the DMA controller and the SPI controllers to the A733
> dtsi, then enables the SPI-NOR flash of the Radxa Cubie A7A.
>
> The DMA controller is part of this series because the SPI controllers
> use it. The request lines of the UART and I2C controllers are described
> as well.
>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
> Jerome Brunet (3):
>       arm64: dts: allwinner: sun60i-a733: add dma support
>       arm64: dts: allwinner: sun60i-a733: add spi support
>       arm64: dts: allwinner: cubie a7a: add SPI-NOR support

Applied (with some tweaks) to sunxi/dt-for-7.6. This branch _will_ be
rebased after v7.6-rc1 is released.

>
>  .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  15 ++
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 154 +++++++++++++++=
++++++
>  2 files changed, 169 insertions(+)
> ---
> base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git =
sunxi/for-next
> change-id: 20261217-a733-dma-spi-ae52efab4a23
>
> Best regards,
> --
> Jerome
>

