Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAFA606A695
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LV+xiAYd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZcQ6AbK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nP8bWgVlznalckJWJyDLr3sL3d8D1NZIPPzOh2G3m8M=; b=LV+xiAYdDsE6lJ3OTXdkWUpzDo
	dwPGPw81QS5ykjjnGF6Yb8kPY7N0GHa8Lyuk5fWODmAAAXWC3mF1ukyruCDUzki+eMfDwCVeSZqq9
	eGBx3A8LTfVpE0J6ZTuf/qit7P6ex/opueTxAgpAhPdNkRcWFX/x1pHHdxp6l0MYbgean46iZklHq
	IE8MGazt4a1Du3OXqaOq150dRSsUu7HBua0tNI/Tc58Tk+pTtql9YzrmGr2WZzdM9V/P106svF5Hi
	akw5eIXxAmGY2eZ+5GMAocoSKS464HoCje7DXx3F33E0FCQHpAlF0oxF6olOirckDPfTYb6tTpbRg
	Swxz/+Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayJ0-00000009gaL-17WI;
	Tue, 08 Dec 2026 16:44:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayIx-00000009ga8-2Y55
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:44:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC4FF60A79;
	Tue,  8 Dec 2026 16:44:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F621F0092B;
	Tue,  8 Dec 2026 16:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748278;
	bh=nP8bWgVlznalckJWJyDLr3sL3d8D1NZIPPzOh2G3m8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VZcQ6AbKdEjD+o+MYPPYIMUxEXIL3Bu6KHeUKY14K+nt6l0Mjh83Y0jZmH3xDiV+R
	 7x3843bUvpaGTFJUloauSYotkRYYFnj2akqOzGCw6864mfZoLGimshTQzP6HBeY8km
	 7z25IBiZDU2OW5QOvIXvjJtAi03//V6fU4hiFgiCCLeMOkgVIM3A3qrs8mxIs3gb+e
	 RyTV86fbTsHCFxdIHYeauRQ29Y1Ia2E/0DcCC3m0nURbJXaCOev3+TXSTyDlLjTd5A
	 qWcdvql5F1sYM/vqvGcW2uwDw/ghWFR5hvqh5xW8JQvFrYmsm1/vK/gklVP+mgFRF8
	 tqDNGNAZsf9SQ==
Date: Tue, 8 Dec 2026 10:44:36 -0600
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
Subject: Re: [PATCH 2/6] dt-bindings: mmc: mmci: Add STM32MP21 compatible
Message-ID: <20261208164436.GA927644-robh@kernel.org>
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
 <20261201-stm32mp21-sdmmc-remap-v1-2-950e0f9abb43@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-2-950e0f9abb43@foss.st.com>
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

On Tue, Dec 01, 2026 at 05:18:41PM +0100, Christophe Kerello wrote:
> The SDMMC block found on STM32MP21 is the same as the STM32MP25 one, but
> its SYSCFG area additionally embeds an address remapping register (ARCR).
> 
> On STM32MP21, the DDR starts at 0x80000000 while the SDMMC only issues
> 32-bit addresses. With ARCR enabled, the SDMMC addresses are relative to
> the beginning of the DDR, so that the whole 4 GB of the DDR can be
> reached. That offset is described by the dma-ranges of the STM32MP21 SoC
> bus.
> 
> Add a dedicated st,stm32mp21-sdmmc2 compatible to identify the presence
> of ARCR, falling back on st,stm32mp25-sdmmc2 as the rest of the IP is
> the same.
> 
> ARCR is part of the second "reg" range, along with the delay block
> registers, at offset 0xc. As ARCR is always present on STM32MP21, that
> range is required there, whether or not the remapping is used, and must
> be at least 0x10 bytes long to cover ARCR.
> 
> Also describe the two "reg" entries.
> 
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
> ---
>  .../devicetree/bindings/mmc/arm,pl18x.yaml         | 29 ++++++++++++++++++----
>  1 file changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> index 8f2db8f0d3e4..055fa97d2d39 100644
> --- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> +++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> @@ -19,6 +19,15 @@ description:
>  allOf:
>    - $ref: /schemas/arm/primecell.yaml#
>    - $ref: mmc-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: st,stm32mp21-sdmmc2
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
>  
>  # We need a select here so we don't match all nodes with 'arm,primecell'
>  select:
> @@ -60,6 +69,12 @@ properties:
>                - st,stm32mp25-sdmmc2
>            - const: arm,pl18x
>            - const: arm,primecell
> +      - description: Entries for STMicroelectronics STM32MP21 variant of PL18x.
> +        items:
> +          - const: st,stm32mp21-sdmmc2
> +          - const: st,stm32mp25-sdmmc2
> +          - const: arm,pl18x
> +          - const: arm,primecell
>  
>    clocks:
>      description: One or two clocks, the "apb_pclk" and the "MCLK"
> @@ -89,11 +104,15 @@ properties:
>      maxItems: 1
>  
>    reg:
> -    description: the MMIO memory window. Unless arm,primecell-periphid is
> -      set, it must be exactly 4KB (0x1000) and provide the PrimeCell ID
> -      registers so that the device can be discovered. On ST Micro variants, a
> -      second register window may be defined if a delay block is present and
> -      used for tuning.
> +    items:
> +      - description: the MMIO memory window. Unless arm,primecell-periphid

Same formatting comments here.

> +          is set, it must be exactly 4KB (0x1000) and provide the PrimeCell
> +          ID registers so that the device can be discovered.
> +      - description: Delay block registers, or SYSCFG area dedicated to the
> +          instance embedding them and, on STM32MP21, the address remapping
> +          register. On STM32MP21, it must be at least 0x10 bytes long to
> +          cover the address remapping register. ST Micro variants only.
> +    minItems: 1
>  
>    interrupts:
>      description: The first interrupt is the command interrupt and corresponds
> 
> -- 
> 2.43.0
> 

