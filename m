Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12849606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CdYQ3j3n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahn2luVn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ewQxtwtNNjvylc4wzdy1JJQkZhNRHCWPhd7IogfZmJc=; b=CdYQ3j3nEOpKR0I8l3CI01PVRS
	nZi7TjXxS4k3/s0S9Q7wRm4THhRiR05pMJxulpxtK5+lFOF8mB4/VCNL9Dyw/9/3wr38IKOq9zBWf
	+AOhwOMNZ/adR8NAQJAUtNhDDS9word+y8E+swM1vnhNFQHW848sZGtSgOqIHXg3YTXrbpyYr1if0
	c7T7QfPCNCg+MUprDM9126frzx3TCrXoYJtm9vurPdMF9sknUR+8OTk+7s4N2NmskBnE1GlZd0JKY
	tIj3A90D2oIT62Dp1sS7pcSIKSKF4OaWSnLx0VzG0DIFSn82d0VbDiNlLrKJhdZyv/93Hlmj6Pc4t
	lVCrqzrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad3u-00000006p3T-0Nuc;
	Mon, 07 Dec 2026 18:03:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad3t-00000006p2z-2dLG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:03:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0191741AD8;
	Mon,  7 Dec 2026 18:03:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BFD1F0093B;
	Mon,  7 Dec 2026 18:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666620;
	bh=ewQxtwtNNjvylc4wzdy1JJQkZhNRHCWPhd7IogfZmJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ahn2luVnJw7Pbdch++YOvQD17YZertzPKyfw2x5RfvRe6JpKNYLRuxK00v4sx15mn
	 F7uRKwRS0J/8Suz4iLtI7mtqLoA/ZA18CcraOvfRfxwL+T7Ndx+aCczC32rnpTBRXp
	 1GkXSyo4DZGiOYkOxZfpVmRWB336md670ikKiAvmgnnHQLSoX4IrEmcs2PX3vKsydM
	 55H3LEUGxux3iAvA3iqhAEY5Klz/es6yHhSwoycYoqI2QSew6ctc9Qpgx7Dsuh7T7j
	 fFLptXcRODVbKP0vfCZcp7uH8cO7QOpc7+MNo9DCe3G9JsXArIB0nxD728QKUJS+wG
	 jJ6G0gOdNs0+A==
Date: Mon, 7 Dec 2026 12:03:39 -0600
From: Rob Herring <robh@kernel.org>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: soc@lists.linux.dev, Magnus Damm <magnus.damm@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [GIT PULL 2/2] Renesas DTS updates for v7.5 (take two)
Message-ID: <20261207180339.GA1439594-robh@kernel.org>
References: <cover.1796654055.git.geert+renesas@glider.be>
 <cover.1796654059.git.geert+renesas@glider.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796654059.git.geert+renesas@glider.be>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 03:58:32PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> The following changes since commit df85c8ee22391046200bb057c85717eb906e464a:
> 
>   arm64: dts: renesas: rzg3s-smarc: Enable CAN-FD (2026-11-23 11:05:32 +0100)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git tags/renesas-dts-for-v7.5-tag2
> 
> for you to fetch changes up to 5eca4bca6022171c1e985373542996d17df498a6:
> 
>   arm64: dts: renesas: r8a78000: Add GPIO controller nodes (2026-12-03 17:33:12 +0100)
> 
> ----------------------------------------------------------------
> Renesas DTS updates for v7.5 (take two)
> 
>   - Prepare gPTP support for the R-Car V4H SoC,
>   - Add Input Video Control (IVC) and Arm Mali-C55 Image Signal
>     Processor (ISP) support for the RZ/V2H SoC and the RZ/V2H EVK and
>     Kakip boards,
>   - Add thermal (TSU), USB2.0, SD, eMMC, SDHI, and ADV7535 DSI-to-HDMI
>     and ITE6263 LVDS-to-HDMI overlay support for the RZ/G3L SoC and its
>     SMARC development board,
>   - Add ADC support for the RZ/V2H and RZ/N2H SoCs and their EVK boards,
>   - Add GPIO support for the R-Car X5H SoC,
>   - Miscellaneous fixes and improvements.
> 
> Note that this includes DT binding definition updates for the R-Car X5H
> SoC, which are shared by the clock subsystem and DT source files.
> 
> Thanks for pulling!
> 
> ----------------------------------------------------------------
> Biju Das (9):
>       arm64: dts: renesas: r9a08g046: Enable TSU
>       arm64: dts: renesas: r9a08g046: Add USB2.0 host/phy device nodes
>       arm64: dts: renesas: r9a08g046: Add USB2.0 function device nodes
>       arm64: dts: renesas: r9a08g046l48-smarc: Enable USB2.0 support
>       arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ADV7535 DSI-to-HDMI
>       arm64: dts: renesas: r9a08g046l48-smarc: Add overlay for ITE6263 LVDS-to-HDMI
>       arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and SDHI1 pincontrol on SMARC EVK
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2
> 
> Daniel Scally (3):
>       arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
>       arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add ISP and IVC nodes
>       arm64: dts: renesas: r9a09g057h48-kakip: Enable ISP and IVC nodes
> 
> Geert Uytterhoeven (7):
>       dt-bindings: clock: renesas,r8a78000-cpg: Add remaining PERW clocks
>       dt-bindings: clock: renesas,r8a78000-cpg: Add remaining RT clocks
>       dt-bindings: clock: renesas,r8a78000-cpg: Add all PERE clocks
>       dt-bindings: clock: renesas,r8a78000-cpg: Add all HSCN clocks
>       arm64: dts: renesas: r9a09g056: Move wdt1 node
>       arm64: dts: renesas: r9a09g057: Move wdt1 node
>       Merge tag 'renesas-r8a78000-dt-binding-defs-tag4' into renesas-dts-for-v7.5
> 
> Lad Prabhakar (10):
>       arm64: dts: renesas: r9a09g047: Drop GBETH filter properties
>       arm64: dts: renesas: r9a08g046: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g056: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g057: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g077: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g087: Drop GBETH filter properties
>       arm64: dts: renesas: r9a09g057: Add ADC node
>       arm64: dts: renesas: r9a09g056: Add ADC nodes
>       arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
>       arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Enable ADC
> 
> Marek Vasut (1):
>       arm64: dts: renesas: r8a78000: Add GPIO controller nodes

This adds warnings:

      1 gpio@c9b00910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c9b00110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c1081110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c1080910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c1080110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0800910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0800110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0401910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0401110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0400910 (renesas,gpio-r8a78000): "gpio-ranges" is a required property
      1 gpio@c0400110 (renesas,gpio-r8a78000): "gpio-ranges" is a required property

Please adjust the binding or add "gpio-ranges". Clearly not required if 
working.

Rob

