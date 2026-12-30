Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F8D606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ka5fZ3my;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEVI0La6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ojakhitNUzAyFexOz+AlaTeoonnQfgJuuzPHrBd8OfA=; b=Ka5fZ3myMg2n33Cc2g7XZ4AWsl
	lu7TkELGLO+AK5Eoh7FWULQq0E7WAYiu0/lLBByIPRafk7WAtnyFof91n1einK+MB/DVM6UzZqdsl
	7FTie7ORIMyJhC0G0ViiieTmr8u8isgCiD0HQlBESG5bfaJD5vaDkyh+YZljFEsDJfwz4llGidm7C
	FLd4UW1pXprbZ5c1l6PZrocnblPrzb2meEKxjU/gcfnrx4eUTOiZU8DEQizfRyEbMi/idVDTrF3XR
	Z2uKyAuwl26IQrq3BHXpOofXV96qYQt1e1N5ZIyc5amZtDZwMTeeJnfJUlcPxVMg/HWGwqZInHFvY
	ExYMLSfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipEu-00000005EqA-1OuC;
	Wed, 30 Dec 2026 08:40:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipEs-00000005Ept-4B66;
	Wed, 30 Dec 2026 08:40:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 77E3341A5A;
	Wed, 30 Dec 2026 08:40:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE00C1F000D9;
	Wed, 30 Dec 2026 08:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620054;
	bh=ojakhitNUzAyFexOz+AlaTeoonnQfgJuuzPHrBd8OfA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mEVI0La6JOFXB+BxLMJpB1SNkkWnrAe+51Z/1gMwHdIh0Y82HEqExDpUGfOuf8Av5
	 nCrOA3efpPEvHTPSqW7bziw9+YjZGKI/X5Te2T5W9Duq1cgWL371TxJ9qNv1wCtMQr
	 rqmwWFrBzokn6aOTKhI4wpl9yRFaxCvTkhax4rLGA8buoLjAymUUeGyDidswFI1U+6
	 0U8QTVolnDJO6w/O7ud2NhlzHrLv6IgsNeek6JIAQu6tY4GVrTwxa43Gf6BFco5i7z
	 /MKQbe/3xr9BKju12e8GcHhTIZRbgxLZT9cTNfgELa8SlB4e/G5m4o7BEQdg/a6AUh
	 PRoCfif9T2F8w==
Date: Wed, 30 Dec 2026 09:40:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v3 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
Message-ID: <20261230-imperial-delightful-seal-fef4ff@quoll>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-cvbs-community-v3-1-04e920cf14ea@amlogic.com>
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

On Tue, Dec 29, 2026 at 08:50:34AM +0000, Cheng Li wrote:
> From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> 
> Amlogic Meson SoCs embed a Composite Video Baseband Signal DAC. Add the
> bindings for this IP.
> 
> The VDAC clock is part of the VPU clock tree and is currently managed
> by the DRM CVBS encoder through the VPU node, so this binding does not
> describe a clock for the PHY.
> 
> Also declare the compatible for the S4 SoC, which uses the G12A
> programming interface, with its registers in a standalone ANACTRL block.
> 
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Cheng Li <cheng.li@amlogic.com>

I see half of the issues still not resolved...

> ---
>  .../bindings/phy/amlogic,meson-cvbs-dac.yaml       | 65 ++++++++++++++++++++++
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 29 ++++++++++
>  2 files changed, 94 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> new file mode 100644
> index 0000000000000..fffaf816d543d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-cvbs-dac.yaml
> @@ -0,0 +1,65 @@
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
> +  On Meson8, Meson8b, GXBB, GXL, GXM and G12A SoCs the CVBS DAC node is a
> +  child of the HHI system controller described in
> +  Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +
> +  On S4 the CVBS DAC registers are located in the ANACTRL register area
> +  which is not modeled as a syscon. The CVBS DAC node is then a standalone
> +  node with its own reg property describing the VDAC registers.
> +
> +  GXM reuses the GXL programming interface and is therefore described using
> +  the amlogic,meson-gxl-cvbs-dac compatible.

Do not write schema in free form text.

> +
> +properties:
> +  compatible:
> +    enum:
> +      - amlogic,meson8-cvbs-dac
> +      - amlogic,meson8b-cvbs-dac
> +      - amlogic,meson-gxbb-cvbs-dac
> +      - amlogic,meson-gxl-cvbs-dac
> +      - amlogic,meson-g12a-cvbs-dac
> +      - amlogic,meson-s4-cvbs-dac

What happened with the fallback compatible? First you claim ALL of these
were compatible. Now you claim NOTHING is compatible.

This is just confusing and with several comments unaddressed I am
assuming you just send us slop.

Best regards,
Krzysztof


