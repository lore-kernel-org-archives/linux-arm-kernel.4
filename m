Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFEF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0P+oRWBW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6YS/i50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v943qVkj4v2/YnWAfDke15OuQtMtBF0P/ZfTSud7otE=; b=0P+oRWBWZKvle90X2goe/rHhyj
	1SqkyvwAoXzIKVYK9OiiDrjFsS71p6/+4pNF2C6kpAdfi7JcfHm/jQDWHGvsQqT43+5YZztfj54Zl
	BsI2amt965p6RFxmBJa/2+xpXorJHuDI/efEpFupcRAoJQiITVEgG3GIvKIELh4T9CuW/JwbCPlv4
	cMtj5x+4UIGcNOETVlofBfOgU9dLkUVyivSKmGro4poCqWPU+4BuYyUiM1xkwZnDV8mDNtpTaNefh
	Eq+uDRcUIrFXR6Gy9k1Qb0uTNrkvcBXxECHJ56eAHReXZAsZV3MRUiwXLaEC9ydGB+425qoLng8Ij
	Wktmp6xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafkS-00000007IAd-46lD;
	Mon, 07 Dec 2026 20:55:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafkP-00000007IAW-2gJs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:55:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02CD660CE2;
	Mon,  7 Dec 2026 20:55:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF121F00936;
	Mon,  7 Dec 2026 20:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676944;
	bh=v943qVkj4v2/YnWAfDke15OuQtMtBF0P/ZfTSud7otE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i6YS/i50YjncyXUV//8vhSFwVp3xOXIoigaTgNyDNbaX2bPDYkuzgtqyic9Eauuhc
	 AAK/JycEPXSH8BAy98hdye+5S3RpoNpiUXNXBkVrR200aVV3jmN1pyo6rkfsHAzNgG
	 uPyVWqsvJb5gJXln830FrIN4lwqwuAf1JbrbgMYKcK4pX5gfHcUZH+qNqWy0XHnkRF
	 ex4ZiRbqNZcwUUCguMKh5I/MZIDmoZmREWwzBDSv+n19k6nr+D5McFnbiM0u1pdbcL
	 7+i5hZyj9tX8xG8Ob5gYRdxypdnTACJgpXxwK8YmrIymRXlq8LrD6qNRp6elWVS4ng
	 LAVb3nD2Z4kTA==
Date: Mon, 7 Dec 2026 14:55:42 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 2/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add
 A733 MSI-Lite0 clocks
Message-ID: <20261207205542.GA3317366-robh@kernel.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
 <20261130013002.3513695-3-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130013002.3513695-3-alastair@d-silva.org>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:29:57PM +1100, Alastair D'Silva wrote:
> On the Allwinner A733 SoC, GMAC0 sits behind the shared MSI-Lite0 bus
> fabric, which is gated by ahb-msi-lite0 and mbus-msi-lite0. Without
> consumers holding references to these gates, clk_disable_unused() shuts
> down the shared fabric and breaks GMAC0 link-up and DMA.
> 
> Allow ahb-msi-lite0 and mbus-msi-lite0 as additional clocks on
> allwinner,sun60i-a733-gmac210 so masters behind MSI-Lite0 can reference
> them directly instead of marking the clocks critical in the CCU driver.

As mentioned elsewhere, these look like bus/interconnect clocks, not 
clocks that go to the h/w block.

Rob

