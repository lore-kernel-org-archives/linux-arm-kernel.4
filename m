Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9643606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vRgpHXhK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXbV+9u/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nx5ceanFTCNlyfb2SNv9qrFz+PVUN3//jATyHppXJEw=; b=vRgpHXhKqC+pmXQjctSxXsujSd
	x1W6KVnX7yeikYQD7nnix2hzpAs6qPatlqSp9fL8smzenulpuj3Q/JTY9NuUVYA3maJ4UQ73SW5vj
	INzl3/wHXQUthU6jqqGRhN82jN3fVpyM2waaOWHnlzown7XUgIoxkw3CJT4sI5NUcl3UQm0CnYbKt
	4l2LqBWJ21tFW1z0Wr4ckjfDEMBT1fo38LYbiVrGGKvcibPhBX/Ds2Mlg4KWt3RaJU3XDbhAkji18
	sch3ssyt4Pzsokz+YGPqLX/gIDUg2Q+1mnsNEjczvbk5s5YM5kh/lPKsPnlHQDWb6QElTDZMWbnMq
	YP+touTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafiw-00000007I1X-04k6;
	Mon, 07 Dec 2026 20:54:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafit-00000007I16-1jRe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:54:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2E1144817;
	Mon,  7 Dec 2026 20:54:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C831F0093B;
	Mon,  7 Dec 2026 20:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676850;
	bh=nx5ceanFTCNlyfb2SNv9qrFz+PVUN3//jATyHppXJEw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RXbV+9u/vgLCJh4yh03hRQRNTn4Q7MzKe8MEn8v5DbuzuGZJ8Mi2CUDPN8wug2U2e
	 Ud+eZ5BtsjK20F4K2K3paOotlXAJNF+j14RofoSTRBfGC/eWkCalW+QUll+j1NInJr
	 Ueiv3eKUIEP7Lr8jMaGhXhWZ5FSUJZgNJUNK3TpgkzwRy2qgpFh2LkMWN/+AHkQUts
	 0Ur4FEZABx4HcE1tHNptCqpyEttojaBN8naMF6AV3IYZ9P8abEdufraFiKXgCGicJL
	 XYWlBnWYBhqPEufCzqtmxQo+YZTnoymulTTmk0y17L2PnBimx32zyDZzN/fyhCbHRt
	 q8tvAu5MoRuXg==
Date: Mon, 7 Dec 2026 14:54:08 -0600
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
Subject: Re: [PATCH v2 1/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add
 allwinner,rgmii-clk-ext
Message-ID: <20261207205408.GA3303510-robh@kernel.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
 <20261130013002.3513695-2-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130013002.3513695-2-alastair@d-silva.org>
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

On Mon, Nov 30, 2026 at 12:29:56PM +1100, Alastair D'Silva wrote:
> Boards such as the Orange Pi 4 Pro wire the external PHY's 125 MHz
> CLK_OUT to the MAC's RGMII TX clock input rather than using the MAC's
> internal GMII TX clock, and stall on 1 Gbps TX unless the glue register
> selects external GMII clocking.
> 
> Add the boolean allwinner,rgmii-clk-ext property so boards can select
> the external RGMII TX clock while preserving internal GMII clocking as
> the default.
> 
> Assisted-by: LLM
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml  | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
> index fa28df89b48e..7ff467dbeab9 100644
> --- a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
> +++ b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
> @@ -104,6 +104,12 @@ properties:
>      description:
>        Internal RGMII PHY RX clock delay chain value in ps.
>  
> +  allwinner,rgmii-clk-ext:
> +    type: boolean
> +    description:
> +      Use the external 125 MHz RGMII TX clock provided by the PHY instead
> +      of the internal MAC GMII clock.

We already have rmii-clock-ext, starfive,tx-use-rgmii-clk, 
and st,ext-phyclk properties as well defining a 'clocks' entry as the 
clock from the phy (fsl,fec). Can we define something common here.

Rob

