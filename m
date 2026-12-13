Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE56F606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xcgs0xfR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmw13EjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IdK948JNX6O6SwNlmysipQ2vgEUApSbdTMR5IOqfjbw=; b=Xcgs0xfRrkBL7M
	tsey9cj9OoAcVvpy+z6RNaSnGrTcNNVAL1LJcZBP89AiinRvUPwlRyGWrZb2wpiCpVwtvLv3ctx/1
	dqmGQiX+NggDoSHL8MGE4S/x20CLSXoV32W8sdODXrj2hYhmqHIWdVeeGxGerX6OAn2KKsQVdfc96
	U9Tv63M/yBHrMtJhnSemLKSXCQVpM1KLMK40wyqQbkxScQVke3hv/b9RFxedPHGHMkOdSwWKmZpPh
	XUkMynrXQrOUNyX68mJUZ/DaN+5e6ZxuVMjwX/e/+vsOSJddD+nYm4HUHeYdNswra5ks4yj/o8c3a
	5M9PO6bJ69GQLLq6uz5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfxF-00000004RKf-2hjw;
	Sun, 13 Dec 2026 09:33:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfxD-00000004RIZ-3EdU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:33:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 769AE44001;
	Sun, 13 Dec 2026 09:33:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD8E1F01562;
	Sun, 13 Dec 2026 09:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154395;
	bh=IdK948JNX6O6SwNlmysipQ2vgEUApSbdTMR5IOqfjbw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kmw13EjPBt4+NIRNxyhFMwAR56hKkovNGCf9fLRgoYQch//E+XjvmBNL2AVX7AWyu
	 gHIqSlDaIwcva1DhVXfisagrOTVx7IIr8IPhUDvDSkiCrN3t1aL/8FsmuG49KDp/za
	 BwmiopiSRSpEWRECuO1yNjp31C/6XtGxxStSeyzll9T8JZlJKyTqP7IG36rRQhIXpj
	 P5Nc+jRqTm9CeeznTd0g+0+EpCukeftHspKRMQkWRGLxv4rXKdjVKnMHUwxhICSALc
	 k8ARvW6+epkuqrN74lgCbFrJieVvCsBJjepbEu934FuRfnvXb/7DRgfw3enSrI/eO2
	 ZwJpeflHW1SNw==
From: Chen-Yu Tsai <wens@kernel.org>
To: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
 Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Cristian Filipescu <filipescu.cristian@gmail.com>, 
 Norman Herms <dockseed@proton.me>, Daniel Golle <daniel@makrotopia.org>, 
 Alastair D'Silva <alastair@d-silva.org>
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
Subject: Re: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie
 A7 support
Message-Id: <179715439119.448095.3496145853804964874.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:33:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 11:24:50 -0500, Enzo Adriano wrote:
> Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
> A7S and A7Z support. V7 collects the v6 review, including the LPDDR5
> VDD2L (ELDO1) range, the eMMC PC0/PC1 pins and the DTS coding style.
> 
> Base: sunxi/for-next (e100b2aed274024be7608900fafdc59a386edb3e).
> V6: https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/5] dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
      https://git.kernel.org/sunxi/linux/c/0c98115d5393
[2/5] arm64: dts: allwinner: add A733 SoC description
      https://git.kernel.org/sunxi/linux/c/87267954416b
[3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
      https://git.kernel.org/sunxi/linux/c/fcb1d7216142
[4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
      https://git.kernel.org/sunxi/linux/c/bfe1c1a87372
[5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
      https://git.kernel.org/sunxi/linux/c/05186677bce8

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


