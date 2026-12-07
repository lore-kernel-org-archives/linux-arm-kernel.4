Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57C0606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iMN747xp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJCNcWKv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p6Emh/eP40C2l3uvHC2e9y/KifqFpXhpLyrAUf0OxeU=; b=iMN747xpCRuF4+aG0FAqUh6Qt5
	ac9qjVDZM9ktK/mjxJPxxEcfqhro7Mogeh+WyAvJPSKp82YluP88848VLo7NMmMH4saxdg9H62ohM
	wg+Un8c0bhqzmhLU2FJdgOMw8GV3YvmeJ8IJ+UzyJY0aX9Hj9O3TyTXYIvfzvQ0PHwwSkhTfKB/vz
	Jc+SQxI3cpENp/FeL77gw24Ivqt/inYAU/yTcH9SFJzFKuT6gWLz8IlblwwtayvPs2S4YD7yC+R2p
	kxoNCrGMlry2l5qxG7KBhvY/ZaOFJZVpdz0vtst2fP6WjNk86qItaOqnY2EGFcECyJby/Z02ae8qv
	ZNawvlhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafYh-00000007G9n-1iAF;
	Mon, 07 Dec 2026 20:43:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafYg-00000007G9c-1UFm;
	Mon, 07 Dec 2026 20:43:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81D9462295;
	Mon,  7 Dec 2026 20:43:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643E31F00936;
	Mon,  7 Dec 2026 20:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676217;
	bh=p6Emh/eP40C2l3uvHC2e9y/KifqFpXhpLyrAUf0OxeU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oJCNcWKvylwNGZJJYquhL2fXZaD6DInBfScbQQFYMty0vWT194oWuOE4l6H70OuAI
	 MT/rpW1Ua7jKSbgfDEXnI7isF05DdR1l24yUKFE4VUbZFYbdLcZxZMsq7g3v+Vqbvr
	 dmiODXnBAph8lvQyRc1Rz+9fAxaNvRXbGw1RbliC1QsENtG5blcXe6Wt57UZnyhBfd
	 eDzfiOI4hIAdvDpPrp9RWY172OubnjBB0MTWNcD+K285F+V/GbmR1VqsLxyXERnlDD
	 JKCwjh0IChrxhnnZy2y3J028B8z9VVntuu+nSZsS5M7bvdLPE8POqGzS63b+dzAA4Y
	 98Z/4EmHD6Njg==
Date: Mon, 7 Dec 2026 14:43:33 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/9] dt-bindings: usb: generic-{ehci,ohci}: Add
 Allwinner A733
Message-ID: <20261207204333.GA3292921-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
 <20261130011623.3475209-3-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130011623.3475209-3-alastair@d-silva.org>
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

On Mon, Nov 30, 2026 at 12:16:16PM +1100, Alastair D'Silva wrote:
> Add the Allwinner A733 EHCI and OHCI compatible strings to the generic
> EHCI and OHCI bindings.
> 
> The A733 EHCI controller requires 5 clocks (bus EHCI, bus OHCI, OHCI
> module, AHB USB SYS, and MBUS MSI-Lite2) and the OHCI controller
> requires 4 clocks. Constrain the clock counts for the A733 compatibles.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../devicetree/bindings/usb/generic-ehci.yaml   | 17 ++++++++++++++++-
>  .../devicetree/bindings/usb/generic-ohci.yaml   |  5 ++++-
>  2 files changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/usb/generic-ehci.yaml b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
> index 908b02d9175e..ae376b8d7c04 100644
> --- a/Documentation/devicetree/bindings/usb/generic-ehci.yaml
> +++ b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
> @@ -21,6 +21,7 @@ properties:
>                - allwinner,sun50i-h616-ehci
>                - allwinner,sun55i-a523-ehci
>                - allwinner,sun5i-a13-ehci
> +              - allwinner,sun60i-a733-ehci
>                - allwinner,sun6i-a31-ehci
>                - allwinner,sun7i-a20-ehci
>                - allwinner,sun8i-a23-ehci
> @@ -98,7 +99,7 @@ properties:
>  
>    clocks:
>      minItems: 1
> -    maxItems: 4
> +    maxItems: 5

No, add your own schema and drop 'generic-ehci'. This binding has no 
constraints on the clocks and we don't want to add more. And 
'generic-ehci' is useless because it alone won't work for you. Most of 
what's here we inherited from before having schemas.

Rob

