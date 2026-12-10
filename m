Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556CC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dtOysY8i;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Epb2Au8v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AY1tWGvcQwKdGFs3JatVGT0t2rF4P0qjXAnoM4cQVZI=; b=dtOysY8iMpizDuJylidvYo0tn0
	RJk5KEUdlS6E9eklPbboASefCquQjMGOmoG6OZprCJf0tquluremQRnxuCSBtm64SNsRUVtZo9wh4
	8v6SfFDHLEN3cpDocEgIF24qcMxwt3gpjH0UvaQCiyvhQAh34FvmWSAa9tMCapY5JNH99kJ4NGIK1
	EHAs3/4k0Xa84fKhpTPtzp9b4Hw6gVBZcwfY3DC0alK+3Z6G/xsw8wY4qq5jBad/CjDxozDGhcu/l
	LnibgL6tuQO6WDggQ6nA4q4yUsNvx8Hmm6NVoBMrsl0VBw8eZ/csXGbcUoWSS63g5tdbda4xdd/Gw
	UC55D6xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl4t-0000000Gad9-1c2U;
	Thu, 10 Dec 2026 20:49:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl4s-0000000Gacv-0mNc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:49:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9936345983;
	Thu, 10 Dec 2026 20:49:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42CD21F0092B;
	Thu, 10 Dec 2026 20:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935761;
	bh=AY1tWGvcQwKdGFs3JatVGT0t2rF4P0qjXAnoM4cQVZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Epb2Au8va8Mxnz/4BdLIxeC0gtpsGxYHt1qMu680QK+5LUWwUr/vIw2zXDjpkE4GD
	 oujqYCUQZg+t6+GeEoczeaZtH+ZrnMbuDOWUNqndGX/UvqVZsmJucYZx1c7OShoB2L
	 HhmpjiEQkP6T7xlmCdxjLCmc53Q3uEhduU38zPfi+Wlf9j616fv/ubT3wyOt5Lm2+G
	 j8Ug6dWIRIpYK4VKzyScseqhlclAzbNtc+eUk7zQEfRgtLKJZSb59mvLmzHdjqjZk8
	 JqNXLjf/BkdQDEnax//L8ArrVRGRaljRHMq2zSq5wVRGAqxwBmM2f8LfL+XQmplDDI
	 nXpCfY+kKta4g==
Date: Thu, 10 Dec 2026 14:49:19 -0600
From: Rob Herring <robh@kernel.org>
To: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Simeon Marijon <simeon.marijon@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 02/10] dt-bindings: arm: stm32: allow TAMP nvram child
 node for syscon
Message-ID: <20261210204919.GA1880963-robh@kernel.org>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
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

On Tue, Dec 08, 2026 at 03:13:20PM +0100, Patrice Chotard wrote:
> The STM32 TAMP node (compatible "st,stm32-tamp", "syscon", "simple-mfd")
> exposes its backup registers through an nvram child node described by
> nvmem/st,stm32-tamp-nvram.yaml. That requires the TAMP node to carry
> "#address-cells", "#size-cells", "ranges" and an "nvram@..." child.
> 
> st,stm32-syscon.yaml uses "additionalProperties: false" and disallowed
> these properties for the TAMP variant, so wiring the nvram provider into
> the DTSI made "make dtbs_check" fail on every STM32MP TAMP node:
> 
>   tamp@46010000 (st,stm32-tamp): 'nvram@46010100', 'ranges' do not match
>   any of the regexes: '^phy@2[48]00$', '^pinctrl-[0-9]+$'
> 
> Allow "#address-cells", "#size-cells", "ranges" and the nvram child on
> the TAMP node, without making them required since the nvram child is
> optional. The other syscon variants stay strict: "ranges" and the nvram
> child are only allowed on TAMP, and the addressing properties only on
> TAMP and on the STM32MP23/25 syscfg, which keep requiring them.
> "#size-cells" may be 1 or 2: the STM32MP21 soc bus uses two size cells
> while the other STM32MP SoCs use one.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  .../bindings/arm/stm32/st,stm32-syscon.yaml        | 37 ++++++++++++++++++++--
>  1 file changed, 34 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> index a559f8b03b84..b1fed82540f8 100644
> --- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> +++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> @@ -43,13 +43,19 @@ properties:
>      const: 1
>  
>    "#size-cells":
> -    const: 1
> +    enum: [1, 2]

You have more than 2^32 worth of nvram? Use ranges to go from 2 
parent cells to 1 cell.

> +
> +  ranges: true
>  
>  patternProperties:
>    "^phy@2[48]00$":
>      type: object
>      $ref: /schemas/phy/st,stm32-usb2phy.yaml
>  
> +  "^nvram@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/nvmem/st,stm32-tamp-nvram.yaml
> +
>  required:
>    - compatible
>    - reg
> @@ -76,6 +82,9 @@ allOf:
>                - st,stm32mp23-syscfg
>                - st,stm32mp25-syscfg
>      then:
> +      properties:
> +        "#size-cells":
> +          const: 1
>        required:
>          - "#address-cells"
>          - "#clock-cells"
> @@ -84,11 +93,33 @@ allOf:
>          - phy@2800
>      else:
>        properties:
> -        '#address-cells': false
>          '#clock-cells': false
> -        '#size-cells': false
>          phy@2400: false
>          phy@2800: false
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: st,stm32-tamp
> +    then:
> +      properties:
> +        ranges: false

Are the phy nodes MMIO? If so, then 'ranges' should have been present 
there.

Rob

