Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23F3606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kl+ROLyJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb+o0Uzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PIPFnv8yLmUdZ5KvXvSDroRiJymy9GNtQFJrAOmRfdM=; b=Kl+ROLyJQji7f1wwDZE88SZ+qr
	9lWZDi0H94LO7f22ZyVxy8W8Fsfg6IMkPF+ELZr7NQ8f4iaI1NRJ4BCuLPuHAkWvo7fABLpIcry+b
	HMTMir8rqv+20GO1B+bDb5QGClOY2CIU/j9Q64NaUaHzxPsQ5YEAkj+NDUr/3E/ggcgoToMwwiQo1
	D6EYzjL4a9Cmt0+hbn3kR+cMg96JNL4ONifPC2FM1ckGlB4aBlUu6HSPVeZP+4xoLNiKMJ50/hNfV
	MxN6c0/v602VXze2Gj+J73YwcJLjVfjzYyUMi/mpgl97iOHsrMwIft44fWOiRfYYYnccC28Xr2SHm
	4FGg1Enw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayHV-00000009gHp-3qbi;
	Tue, 08 Dec 2026 16:43:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayHR-00000009gGg-1viJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:43:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0206B45289;
	Tue,  8 Dec 2026 16:43:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A049B1F00A12;
	Tue,  8 Dec 2026 16:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748184;
	bh=PIPFnv8yLmUdZ5KvXvSDroRiJymy9GNtQFJrAOmRfdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xb+o0Uzd0IW1TobZhEF+T6pHAq5L21kRq5KvOI+8HCwev2Zbgesy9e/EDaGdzS4hw
	 8PIXdWU5Z6wbe77ZQvdxvTYYH8oJdN6mMb3dprzp0HSDGQAos5MO4XGnwlMU4dgf01
	 OGhv8+adlHABgsueFFyYF3zbhwY41KlYr1R8wJhCxPfjTQC+FQdOlKYIw9DQvNVHBC
	 LzOMJ3KRBqzDAg+0QIKqo+OsuM3TZnF1vZ1CU9Nl/x05wAr1Zr/gs0sHy0x42e8jcI
	 TGGueANk2Vsd7C+jkoMJOmGqZ/WW7GbruYHwGBz8QD9W4Ti9Rrpree+qFdUEk3DYgs
	 f8sa/y3hSAUKA==
Date: Tue, 8 Dec 2026 10:43:02 -0600
From: Rob Herring <robh@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
Message-ID: <20261208164302.GA923456-robh@kernel.org>
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
 <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:18:40PM +0100, Christophe Kerello wrote:
> The 4KB size of the MMIO memory window is only required for the PrimeCell
> ID registers to be read, so that the device can be discovered. When the
> arm,primecell-periphid property is set, these registers are not read, and
> the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x400
> bytes long.
> 
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
> ---
>  Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> index 8d62be4355a0..8f2db8f0d3e4 100644
> --- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> +++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> @@ -89,10 +89,11 @@ properties:
>      maxItems: 1
>  
>    reg:
> -    description: the MMIO memory window must be exactly 4KB (0x1000) and the
> -      layout should provide the PrimeCell ID registers so that the device can
> -      be discovered. On ST Micro variants, a second register window may be
> -      defined if a delay block is present and used for tuning.
> +    description: the MMIO memory window. Unless arm,primecell-periphid is

s/the/The/

And move the start to the next line.

But really, this applies to *every* primecell peripheral so why are we 
potentially duplicating this description everywhere?


> +      set, it must be exactly 4KB (0x1000) and provide the PrimeCell ID
> +      registers so that the device can be discovered. On ST Micro variants, a
> +      second register window may be defined if a delay block is present and
> +      used for tuning.
>  
>    interrupts:
>      description: The first interrupt is the command interrupt and corresponds
> 
> -- 
> 2.43.0
> 

