Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E18606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W5ngi2xz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwfzKPcr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o14Xkdmd6/YQtp2M6Tn4YEG21vTNhIjMsY95DzSu6Dc=; b=W5ngi2xzTl0h5EnYpsMbCEcrpq
	GIAcK20XDAXt+1YNw9yJBaj/cAhrFDIba8OYWkgNY+xka2i0DBp9vZ48eQAuDyudH3xAa24l4OFje
	QJYh1pAA2FtKF81CmLOcAwBM+pf3cE1pURII6mDEIjFhgpyAgTZZrDexVdq9ZQriUtAZfTWiAOuMP
	KEXppFbUBLPRkqPpcfdtGImCBeQKwgnbCN1ey5QK7Ha5NXCd8DRu+MWRY6DZVUUBfSXuLhAfXxIMe
	fP16gtoiEI/5E9v54R1x0oFafZtAoGEe/8i8ouWpW3oTbF5WvIKoZXKgg6NfucXnCKye3dVm17zUV
	kDXyUWDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafIV-00000007EJL-0OiS;
	Mon, 07 Dec 2026 20:26:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafIT-00000007EId-11aw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:26:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AEF5260A9B;
	Mon,  7 Dec 2026 20:26:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330D91F00936;
	Mon,  7 Dec 2026 20:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675212;
	bh=o14Xkdmd6/YQtp2M6Tn4YEG21vTNhIjMsY95DzSu6Dc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IwfzKPcrCX1BhApy7WcdXf+wUk1dcqBKim+PtyrivLclDHBRjI+u4Jp3uz/jApTRC
	 kSBNCv9ihrvE3hNftLGKvH1zwsQ0CYsv4J/lNKX4VrOWYewMpMa5+zRC0egTVDIhis
	 QhSgrKLph3FtY29127Uga+U8xCUqkZtaKqT/FQGQw64USrMdjQezyY6+8cCCKLfLsi
	 r5xDtQvLGPNuOcBvWOqkrK1y/XH+TnqmdZZ05dAJbTsY92hvt3SO2HbACoY5FHsUX1
	 pJAXwDFD4/UTiFdJu5hlhK1RAoh0cUyMhrVeAUOqnkyjZyHw6GvPYRpdVmGTs28atu
	 Wd8M+3ZwMeBEg==
Date: Mon, 7 Dec 2026 14:26:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Samuel Holland <samuel@sholland.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-kernel@vger.kernel.org, Chen-Yu Tsai <wens@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733
 compatible string
Message-ID: <179667521020.3273303.18158291259821725279.robh@kernel.org>
References: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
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


On Sun, 29 Nov 2026 23:21:18 +0700, Nguyen Minh Tien wrote:
> The Allwinner A733 SoC has a watchdog compatible with the one in the
> A523: the control, configuration and mode registers sit at the same
> offsets, with the same key fields and timeout encoding, and the same
> choice between a clock derived from the high-frequency oscillator and
> the 32 kHz one.
> 
> Add the A733 compatible string, with the A523 one as a fallback. The
> A523 entry is already in the list of IPs with two clock inputs, which
> the A733 watchdog has as well.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> ---
> 
> Notes:
>     Tested on an Orange Pi Zero 3W (A733). The sunxi_wdt driver from
>     next-20261127, built as a module for the board's vendor 6.6 kernel,
>     bound to the watchdog at 0x02050000 through this compatible pair, and
>     keep-alive, magic close and the expiry reset all worked.
> 
>     WDT_CFG bit 8 was measured on the same board, in interrupt-only mode
>     with a 4 s interval: it fired after 3.906 s with bit 8 = 1 (the
>     32.768 kHz clock) and after 4.094 s with bit 8 = 0 (about 31.25 kHz,
>     from the 26 MHz DCXO side). That is the A523's assignment; the A733
>     user manual (V1.00) describes this bit the other way around.
> 
>     The node will follow on top of the A733 .dtsi under review:
>     https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/
> 
>  .../devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml  | 3 +++
>  1 file changed, 3 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


