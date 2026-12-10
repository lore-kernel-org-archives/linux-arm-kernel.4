Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68E7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nAy1A4Ht;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOhi7FO7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HjfvrAIQfE6aRD9nnBZ2FWEPYr80HRFLyVWT+n/1sMA=; b=nAy1A4HtZXDhqgF+W/V3D7ETB+
	e6iytASS1XjPiH1C7ZVKVcHMjxpejueJt3QjdxDw+A/tYYImF76mUCvz9Sqwrf7dswH34o6gDWFIc
	gNMmA3K1dwreGMytL43eAUYQU17QBPIXef6EQa/49+0jbhuX1eIFtXgbCfCbvvy6fx4ttdXvKtz0C
	K9ErT+SGh2bcOe9gF7Iu8KVx7tNhsR6+iMwyHtf+s+3n7EIzwqgnHPgkEgiShfjp3zVWG7YZj9Fpy
	aTMvr6u07JOoFIk/a4wkVfidOJXKcKal0v1C8Yhsw2wzs6DTpPgkTfhqrj0WMwDGh4R50MTY/xuty
	elIbzYNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaUb-0000000EN7l-1mp7;
	Thu, 10 Dec 2026 09:31:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaUa-0000000EN7G-2DNq;
	Thu, 10 Dec 2026 09:31:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D80B943F06;
	Thu, 10 Dec 2026 09:31:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D831F00936;
	Thu, 10 Dec 2026 09:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895071;
	bh=HjfvrAIQfE6aRD9nnBZ2FWEPYr80HRFLyVWT+n/1sMA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cOhi7FO7ytPNiGISz9xsp83yEQQX803VQpZ/g3FgbsIrqVBqKpyuwfZYPi3W+rHpT
	 zknSEI3Y2u0ehCZMYUZfbXbq4ahFZNk98P6l4p8W3tpH8tvkuAZ8iBcVYWOrsjDKg5
	 dhfkjiSE2YCzitEkoUGcpgV65oopXccFo7kSB4tGQmgM0r8tT84TGE/6zzRxrf8Kqg
	 FVRihuu8eP2itEzq5zi5OQKwcmzmW+T+sc/th3knm/44MW71ey6NvfCunYVouMVTyR
	 zlJ0RgkKqRMRTN1GxjB+Bl9z/loPaKeQWU6uJHjD2/SOgKY4VynXCxJLTw9uOFi0CZ
	 NsMvQpzsCL4/A==
Date: Thu, 10 Dec 2026 10:31:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Ondrej Jirman <megi@xff.cz>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Message-ID: <20261210-melodic-versed-centipede-fbdceb@quoll>
References: <20261203122416.682071-1-weihong.guan@gmail.com>
 <20261203122416.682071-2-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203122416.682071-2-weihong.guan@gmail.com>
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

On Thu, Dec 03, 2026 at 12:24:11PM +0000, Weihong Guan wrote:
> The RV1106 OTP controller works as the RK3568's, behind six clocks and
> six resets: the RK3568's four (otp, apb, phy, sbpi), the arbiter's
> the RK3588 also has (arb), and CLK_PMC_OTP / SRST_PMC_OTP (pmc), as
> Rockchip's own RV1106 device tree lists them. The RV1103 has the same
> block.
> 
> Allow up to six clocks and resets, and add the compatible with its
> clock and reset names.
> 
> Assisted-by: Claude:claude-opus-5.5

Drop.

Please run scripts/checkpatch.pl on the patches and fix reported
warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
patches and (probably) fix more warnings. Some warnings can be ignored,
especially from --strict run, but the code here looks like it needs a
fix. Feel free to get in touch if the warning is not clear.

> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  .../bindings/nvmem/rockchip,otp.yaml          | 38 +++++++++++++++++--
>  1 file changed, 34 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> index 7e4d5e1c4..0db99a365 100644
> --- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> +++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
> @@ -19,25 +19,26 @@ properties:
>        - rockchip,rk3568-otp
>        - rockchip,rk3576-otp
>        - rockchip,rk3588-otp
> +      - rockchip,rv1106-otp
>  
>    reg:
>      maxItems: 1
>  
>    clocks:
>      minItems: 3
> -    maxItems: 4
> +    maxItems: 6
>  
>    clock-names:
>      minItems: 3
> -    maxItems: 4
> +    maxItems: 6
>  
>    resets:
>      minItems: 1
> -    maxItems: 4
> +    maxItems: 6
>  
>    reset-names:
>      minItems: 1
> -    maxItems: 4
> +    maxItems: 6
>  
>  required:
>    - compatible
> @@ -174,6 +175,35 @@ allOf:
>              - const: apb
>              - const: arb
>  
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - rockchip,rv1106-otp

No such compatible...

> +    then:
> +      properties:
> +        clocks:
> +          minItems: 6
> +        clock-names:
> +          items:
> +            - const: otp
> +            - const: apb_pclk

That's apb, no? Why are you changing the names?


> +            - const: phy
> +            - const: sbpi
> +            - const: arb
> +            - const: pmc
> +        resets:
> +          minItems: 6
> +        reset-names:
> +          items:
> +            - const: otp
> +            - const: apb
> +            - const: phy
> +            - const: sbpi
> +            - const: arb
> +            - const: pmc
> +
>  unevaluatedProperties: false
>  
>  examples:
> -- 
> 2.47.3
> 

