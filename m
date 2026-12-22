Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE96606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbBu1/jq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9ySLDs1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SsT8sLY1w7yQnqPguyFShodKwU3eS//8CUmtoiy8uRs=; b=hbBu1/jq1GRssMGwJQKArVdKk6
	yW8e1LurokY6eU2rVUSJcoqteuHtwYkP93q1bvDHv0Oic3ezaECluG6qhSCvlFbyygtGBN0LiH9lD
	mD/NL2Kv6q1/zW7E4Vlt+eCAvfMCJYLeoYHKSKAUmwZvsKhnG4acs6f7B4hr9XDE/FRQXcgH7MRg0
	MttiHQESd3kvYf4Gr7QprS4arTZR/r33NvKNBkp0D1wn0d8oeZd6aAC+iK9nUgCClduhxqO5hafqp
	mOoraMTFu2C4+zubRRyCzb/vn5JIhk2Sp1mJFoQPtGACEckJsRjiKl3IRSHJHtUj1LZXYIl//Pnnj
	OUXKoSiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy5E-0000000AVKe-28h5;
	Tue, 22 Dec 2026 11:31:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy5C-0000000AVKN-3GMJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:31:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 751914124D;
	Tue, 22 Dec 2026 11:31:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A824B1F000D9;
	Tue, 22 Dec 2026 11:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939066;
	bh=SsT8sLY1w7yQnqPguyFShodKwU3eS//8CUmtoiy8uRs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P9ySLDs12syAyVq9g2K0rf6n/R1cdoF3N62threQ2DPScLQV/OwBQcR2wWZZv0/O3
	 R1JLBvI7GnGSb7CQrilkqRnRdltZUD9bqMhRwL/ho+ok7DfZBvZ6ZM1wja4CU+7iRA
	 mCPyXJUkKm8c3+4nAp8XBEy14Q3S9Auumx9JkMebNwKEH1WmJWQA3GxSfEO0kYYi4q
	 nw4nUGCe3G0fdbaUpFXgxZmBr7DtYuoFiW/dQjD3DBqqtn7KCmD2Zyx74G0vXuqaO9
	 wlTvOaZsyFeBXgj9G7B2UZdAm+1rGxR3OU7Yd+O4COx4P16p9oFHfCT2HfFveEEpOe
	 LRxL9RYIBrNGg==
Date: Tue, 22 Dec 2026 12:31:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
	krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe
 Exynos7420
Message-ID: <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 09:05:25AM +0000, Jiang Tianyou wrote:
> Exynos7420 has a single LPASS TOP resource. Use the audio DMA and SRAM
> bus clocks during reset. Keep the two register ranges and the sfr0_ctrl
> clock required on Exynos5433. Child devices describe their own
> registers.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  .../bindings/mfd/samsung,exynos5433-lpass.yaml     | 58 +++++++++++++++++++---
>  1 file changed, 50 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
> index f154103..264391e 100644
> --- a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
> +++ b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
> @@ -14,3 +14,5 @@ properties:
>    compatible:
> -    const: samsung,exynos5433-lpass
> +    enum:
> +      - samsung,exynos5433-lpass
> +      - samsung,exynos7420-lpass
>  
> @@ -20,7 +22,8 @@ properties:
>    clocks:
> -    maxItems: 1
> +    minItems: 1
> +    maxItems: 2
>  
>    clock-names:
> -    items:
> -      - const: sfr0_ctrl
> +    minItems: 1
> +    maxItems: 2
>  
> @@ -32,3 +35,3 @@ properties:
>    reg:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 2
> @@ -57,2 +60,30 @@ required:
>  
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: samsung,exynos5433-lpass
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          items:
> +            - const: sfr0_ctrl
> +    else:
> +      properties:
> +        reg:
> +          maxItems: 1
> +        clocks:
> +          items:

You miss PCLK (sfr0_ctrl)


> +            - description: Audio DMA controller bus clock

And DMAC looks like you merged DMA controller here.

> +            - description: Audio SRAM controller bus clock
> +        clock-names:
> +          items:
> +            - const: dmac
> +            - const: sramc
> +
>  additionalProperties: false
> @@ -67,2 +98,3 @@ examples:
>          reg = <0x11400000 0x100>, <0x11500000 0x08>;
> +        ranges;
>          clocks = <&cmu_aud CLK_PCLK_SFR0_CTRL>;
> @@ -72,3 +104,2 @@ examples:
>          #size-cells = <1>;
> -        ranges;
>  
> @@ -99,4 +130,4 @@ examples:
>              #clock-cells = <1>;
> -            pinctrl-names = "default";
>              pinctrl-0 = <&i2s0_bus>;
> +            pinctrl-names = "default";
>              power-domains = <&pd_aud>;
> @@ -112,4 +143,4 @@ examples:
>              clock-names = "uart", "clk_uart_baud0";
> -            pinctrl-names = "default";
>              pinctrl-0 = <&uart_aud_bus>;
> +            pinctrl-names = "default";
>              power-domains = <&pd_aud>;
> @@ -117 +148,12 @@ examples:
>      };
> +
> +  - |
> +    audio-subsystem@11400000 {
> +        compatible = "samsung,exynos7420-lpass";
> +        reg = <0x11400000 0x100>;
> +        ranges;
> +        clocks = <&dmac_clk>, <&sramc_clk>;
> +        clock-names = "dmac", "sramc";
> +        #address-cells = <1>;
> +        #size-cells = <1>;

Quite incomplete.

Best regards,
Krzysztof


