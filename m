Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A47F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 12:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NB/I+ReV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG9dkXQS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ffi965sPsB4EKcRp4W+cMV873m/zWweU0N/6AosB44E=; b=NB/I+ReV6WIajT
	ZOOaaaAskPWDqN11y3o6C8eS2cOqOfvutIhTj9wV2brgKVAsC11d2pZuEThtiVyBFPifmyTgB1vUQ
	pkp/M2+tPLahouWDpINcyj+/jDO8a9k6E9K29lADmdkCbN34ZKkdNmNxSORBcnillPdhmabNq46Uu
	7uLdcCoZx0pEfooPQvfy6eLrfsDRhVymQq8Zl4bX6+sq5dXy8dH7zFyO7ahvqBTxnNtFp4vzVi+ZB
	1VgkqTr0P4HSqs7jjAXz3vXCByQLrNivmRy1ASaAAQJbU0kK9FGA6a8ESRe27t2gMiD3NhCv7mY4l
	0XDP6mt9eOf/h30QnWzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAFp-00000002Fi2-2Gsx;
	Mon, 28 Dec 2026 12:55:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAFo-00000002FhO-0fUB;
	Mon, 28 Dec 2026 12:55:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AF6343843;
	Mon, 28 Dec 2026 12:55:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0C61F000DA;
	Mon, 28 Dec 2026 12:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462507;
	bh=ffi965sPsB4EKcRp4W+cMV873m/zWweU0N/6AosB44E=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NG9dkXQSRZgUVeUBEh1EXXdMkZ/gJOYw2RZ1ud/lEBmeaETQV8bPUCKXA40VrUKiJ
	 6NyH4cfGu4hiamTRrJLRDFXEbt+M5fTuv1EAOc+T8x4m08v3bmLy9m/bwXmQBf4EiU
	 3BmayKtDYuK/6Hjlq6h83g1im+4Q8Xgr0cnuk2fJMfMR4wdNsiXiJsvzQ4BowuDaJ/
	 fJbB3HQGCbwyD+WCDwTK9ZYn5+bTfObShHQjeTaSsq6xZRNNzm2+Bvkc7rb4ehTolI
	 lDxiOGKXxgkYWMVTwvAQTDCtDDklaIkEY8icwTQGHgLKhH2awmoTEQyvM/cW0noj77
	 HhkyDyp34CfGg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 khilman@baylibre.com, jbrunet@baylibre.com, 
 martin.blumenstingl@googlemail.com, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
Date: Mon, 28 Dec 2026 13:55:03 +0100
Message-Id: <179846250314.103090.3795572184682660547.b4-reply@b4>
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

On 2026-12-28 05:11 +0000, Cheng Li wrote:
> From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> 
> Amlogic Meson SoCs embed a Composite Video Baseband Signal DAC. Add the
> bindings for this IP.
> 
> The VDAC clock is part of the VPU clock tree and is currently managed
> by the DRM CVBS encoder through the VPU node, so this binding does not
> describe a clock for the PHY.
> 
> Also declare the compatible for the S4 SoC, which shares the same
> programming interface.
> 
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Cheng Li <cheng.li@amlogic.com>
> ---
>  .../bindings/phy/amlogic,meson-cvbs-dac.yaml       | 90 ++++++++++++++++++++++
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  |  9 +++
>  2 files changed, 99 insertions(+)

This needs a lot of fixes...

> 
> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> new file mode 100644
> index 0000000000000..e759890563f0c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> @@ -0,0 +1,90 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +# Copyright (C) 2026 Amlogic, Inc. All rights reserved
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/amlogic,meson-cvbs-dac.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic Meson Composite Video Baseband Signal DAC
> +
> +maintainers:
> +  - Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> +
> +description: |+
> +  On Meson8 and Meson8b SoCs the CVBS DAC node should be the child of a
> +  syscon node with the required property:
> +
> +  compatible = "amlogic,meson-hhi-sysctrl", "simple-mfd", "syscon"

Not relevant

> +
> +  On GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is the child of a
> +  syscon node with the required property:
> +
> +  compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon"

Not relevant

> +
> +  Refer to the bindings described in
> +  Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +
> +  On S4 the CVBS DAC registers are located in the ANACTRL register area
> +  which is not modeled as a syscon. The CVBS DAC node is then a standalone
> +  node with its own reg property describing the VDAC registers.
> +
> +properties:
> +  $nodename:
> +    pattern: "^video-dac@[0-9a-f]+$"

Drop

> +
> +  compatible:
> +    items:
> +      - enum:
> +          - amlogic,meson8-cvbs-dac
> +          - amlogic,meson8b-cvbs-dac
> +          - amlogic,meson-gxbb-cvbs-dac
> +          - amlogic,meson-gxl-cvbs-dac
> +          - amlogic,meson-g12a-cvbs-dac
> +          - amlogic,meson-s4-cvbs-dac
> +      - const: amlogic,meson-cvbs-dac

You should use proper SoC-specific compatibles.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

