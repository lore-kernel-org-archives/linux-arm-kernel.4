Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C558606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=475KJ3De;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIiFl36n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=04RNIxLcFzbxTL338YUijkIhvMAMsxULcf72Z/i0R6w=; b=475KJ3DesNjjH8
	2/kCy6//ej/dM5cW4SWdkRRNC+Fb9Cmatu4kc8mPPzlCFV1avDouBz2eYIQffgwa5uS/Ji8UUHZfX
	rMjc/0+56gseoi5XpGHfsFm8vpLH2NqGPAedTAozvYKSKiv2vKlDuXSIHN436a7hDet0iaP0tVBvL
	WIkynWWZ1LqwPujYSuQ8uojbIzVF6jalvFXwlRx+5bn8ka2v0sg1fUwQHk5nXTSiz9OIOzVj0Jd+e
	LZmDXBcol+TPf8HSxl3cGwOK6HPeiPVTORzmvNGxbG8XgzsGnhSKfqutAf5b3PRJwLUPFly2Q60lP
	vl8jYXu42KsTTwE4AwYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRsF-00000004gkI-455V;
	Mon, 07 Dec 2026 06:06:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRsE-00000004gkC-2dt2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:06:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C3A041229;
	Mon,  7 Dec 2026 06:06:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1631F0093B;
	Mon,  7 Dec 2026 06:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623614;
	bh=04RNIxLcFzbxTL338YUijkIhvMAMsxULcf72Z/i0R6w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fIiFl36n85CB1Q7/UFjpcDl9cWnlqEEqxa0CjPIi/5Uv8MSBwHsSXfSS0Bh8lDc/h
	 wwlfsYTQHFtRS3Fn90zb5csywG3dfPQny0AsNTPuwowDNY/QWttjOyMVwKtw0jCW0y
	 OWMCeFoVqwBalPBMSlXdSjN1VyU4M3qA+HsIWx20yP6KCz0jajzAHUw7krCXDvh4g7
	 im2NPXLuH00mVqIHRN8F2lMZplpQKQZ/G/HmOgdcv157E8Jm2OgG6f1NTdaQ08YFGR
	 3CfUmsB5cPjqcq968LCQ4cvgNWy7IJJe8fffZKKmISEq0CI6u+vyN65uZpiGmlQKjd
	 g+KuNmO1MnfmQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] dt-bindings: thermal: Add Apple T7000 die
 temperature sensors
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
 j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, 
 towinchenmi@gmail.com, konradybcio@kernel.org, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204074328.3741080-2-jeroen.trappers@gmail.com>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
 <20261204074328.3741080-2-jeroen.trappers@gmail.com>
Date: Mon, 07 Dec 2026 07:06:50 +0100
Message-Id: <179662361004.586375.3793944469141549035.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 08:43 +0100, Jeroen Trappers wrote:
> The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
> nodes of Apple's device tree, in two independent blocks with their own
> register pages and layouts: two sensors in the power manager (PMGR) and
> three in the CPU complex (TCC). Describe each block as its own thermal
> sensor node, with a compatible per block and the sensor within the block
> as the cell.
> 
> The binding was drafted with an LLM coding assistant and reviewed by me.

Drop sentence. It should not be in commit msg, but changelog.

> 
> Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
> ---
>  .../bindings/thermal/apple,t7000-thermal.yaml | 57 +++++++++++++++++++
>  MAINTAINERS                                   |  7 +++
>  2 files changed, 64 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
> 
> diff --git a/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
> new file mode 100644
> index 000000000000..1d969a8fbab2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/thermal/apple,t7000-thermal.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple T7000 (A8) die temperature sensors
> +
> +maintainers:
> +  - Jeroen Trappers <jeroen.trappers@gmail.com>
> +
> +description:
> +  The Apple A8 (T7000) has two blocks of die temperature sensors, each with
> +  its own register page and layout. The power manager (PMGR) block has two
> +  sensors; the CPU complex (TCC) block has three. Each sensor accumulates
> +  samples between a start and a freeze of its control register; the result
> +  is a signed fixed-point temperature in degrees Celsius, converted with the
> +  calibration the boot chain programs.
> +
> +$ref: thermal-sensor.yaml#
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,t7000-pmgr-thermal
> +      - apple,t7000-tcc-thermal
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#thermal-sensor-cells":
> +    const: 1
> +    description:
> +      The sensor within the block, 0 to 1 in the power manager block and
> +      0 to 2 in the CPU complex block.
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#thermal-sensor-cells"
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    thermal-sensor@e02b000 {
> +        compatible = "apple,t7000-pmgr-thermal";
> +        reg = <0x0e02b000 0x1000>;
> +        #thermal-sensor-cells = <1>;
> +    };
> +
> +  - |
> +    thermal-sensor@2230000 {
> +        compatible = "apple,t7000-tcc-thermal";
> +        reg = <0x02230000 0x1000>;
> +        #thermal-sensor-cells = <1>;

Drop the second example. It's the same as first one.

> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 84cb98ef4c49..667f9f37b824 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2140,6 +2140,13 @@ L:	linux-hwmon@vger.kernel.org
>  S:	Odd fixes
>  F:	drivers/hwmon/applesmc.c
>  
> +APPLE T7000 THERMAL DRIVER
> +M:	Jeroen Trappers <jeroen.trappers@gmail.com>
> +L:	asahi@lists.linux.dev
> +L:	linux-pm@vger.kernel.org

You do not need linux-pm here, most likely.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

