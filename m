Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032ED606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uhgt6zyo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQ17fSnk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pBPCSvO70ljTPJAl0iQG5xxJ8HVrMcKJLsQic9TGuTI=; b=uhgt6zyoE8+sml
	D9N32dPpO51Oh5lLy7wNtmmhjA93t+oPJZubpkM3L/SNCfvhFFInrcecu1opZQgrPSzB+GrhMW/wz
	i00utIEJHTk+rbjKplyiIe3AL28dIBcRoHLjAxyZEbJqGUr8BqneX/R/TlovZXZkV2gMigFFP1yRw
	tNXy5nvvrbx6u2rTeDDhj/Mzdx2Paip+kosJf856A3VjmpY4lbezK4Ov0HMS7BGcEtjFh0nAL9S3X
	NCHe0b/pO8XlFgSXxpdS7ssX9y+Q+FVlYxsnv5slvQuJ0JeBynLsTBBYQiUhQEce5wOhh+S2avZzM
	DGKzX1bHTsIAswFMdVfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5QQ-00000001msB-0Dzu;
	Mon, 28 Dec 2026 07:45:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5QP-00000001ms2-3WLW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:45:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C35F404D1;
	Mon, 28 Dec 2026 07:45:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7AC1F000DA;
	Mon, 28 Dec 2026 07:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443945;
	bh=pBPCSvO70ljTPJAl0iQG5xxJ8HVrMcKJLsQic9TGuTI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IQ17fSnkairlTXleZVIbrAfI6BkcNp3lkqWlxcD/O8EVWAPFcE3nbpgPKvXhBituU
	 u0pSXqEfbqEZi1ZMENtChHZy4xnkruNbKTjulEDGHj7KsTGVo7VThNvuWC22Nsgiqy
	 5WA56TJqyDb35Jdf6NHoNGvGoZlxccpZV8ohUFjJep2y9lwuxRX3irnWviXW7YC/F3
	 f6o8nQmuvVYahLMOqaAP+WJTnJSKyai2euFQQUUxDiXZSBhmSed+cA+N/6U0YJS+tB
	 1h8i0+LwBwwCyjSSeG20o7AvucyXFWjHggztFthG5OadmZkEUZnfK1NUQGFjSeCR4T
	 82IdEoq2T6EIQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: regulator: add Intersil ISL6271A
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xingjian Du <xingjian.du97@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
Date: Mon, 28 Dec 2026 08:45:39 +0100
Message-Id: <179844393957.57310.2559403621799116898.b4-reply@b4>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-27 23:38 -0500, Xingjian Du wrote:
> Add a YAML Device Tree binding schema for the Intersil ISL6271A I2C

Yuo hit combo... all possible name redundancies. Just "Add a binding for
for the Intersil...".

> voltage regulator used with Intel/Marvell PXA27x SoCs.
> 
> The chip provides one programmable core buck converter (core-buck,
> 0.85 V to 1.60 V in 50 mV steps) and two fixed LDO outputs (ldo1 at
> 1.1 V and ldo2 at 1.3 V). Also add a MAINTAINERS entry covering the
> binding and driver.

Drop last sentence, pretty pointless to explain what you did here.
Especially if it is not correct - you should not add here maintainer
entry for driver because driver does not even exist.


> 
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
> ---
>  .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
>  MAINTAINERS                                        |  7 ++
>  2 files changed, 81 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
> new file mode 100644
> index 000000000..9f344a7f1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/regulator/isil,isl6271a.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Intersil ISL6271A Voltage Regulator
> +
> +maintainers:
> +  - Xingjian Du <xingjian.du97@gmail.com>
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

> +  The Intersil ISL6271A is a single-phase buck regulator with two fixed LDOs
> +  intended for Intel XScale PXA27x core voltage scaling over I2C.
> +
> +properties:
> +  compatible:
> +    const: isil,isl6271a
> +
> +  reg:
> +    maxItems: 1
> +
> +  regulators:
> +    type: object
> +    additionalProperties: false
> +
> +    properties:
> +      core-buck:
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description: Core buck converter (0.85 V to 1.60 V in 50 mV steps).
> +
> +      ldo1:
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description: Fixed 1.1 V LDO regulator.
> +
> +      ldo2:
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description: Fixed 1.3 V LDO regulator.
> +
> +required:
> +  - compatible
> +  - reg
> +  - regulators
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        pmic@c {
> +            compatible = "isil,isl6271a";
> +            reg = <0x0c>;
> +
> +            regulators {
> +                core-buck {
> +                    regulator-name = "vcc_core";
> +                    regulator-min-microvolt = <850000>;
> +                    regulator-max-microvolt = <1600000>;
> +                    regulator-always-on;
> +                    regulator-boot-on;
> +                };
> +            };
> +        };
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5e41ccac..5c80195c8 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14101,6 +14101,13 @@ L:	linux-iio@vger.kernel.org
>  F:	Documentation/devicetree/bindings/counter/interrupt-counter.yaml
>  F:	drivers/counter/interrupt-cnt.c
>  
> +INTERSIL ISL6271A VOLTAGE REGULATOR
> +M:	Xingjian Du <xingjian.du97@gmail.com>
> +L:	linux-kernel@vger.kernel.org

No need to mention LKML. That's completely redundant.

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
> +F:	drivers/regulator/isl6271a-regulator.c

Path does not exist.


Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

