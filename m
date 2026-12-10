Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE8B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u+TFnwyG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L86OCjZu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CDMPJDsjCt5fz9kI4KQjCt84as5C1IGy5JmHvNRJJac=; b=u+TFnwyGMWmlMYUb2tlHJOXjke
	E2CKN/cn6QuliIFAt2L4uc/q3Mg1v/Ze/0AdyYFxjvQdQdnnYTfMxZ629TqsqBYLnKhmS5iYTVpES
	au2jslt0SZO1UGbHxDhFzvLu4L1ylrx3gGHaTVwC70EfP9Gi/KubgNCLK4QVV4O7rvX11XU7RX6Kh
	yqxaTc0FdRlMfmI114eE9Y855woGb/kJFab8OE3LUsnz7Ia7UwZVKIbR+W7bkGSaAQef8MZrQB98y
	z0XbLocqxGaHY+OxyE223EouuC+rH/34Jdhiq0nA97LMiPVLRVak1HQr6lIllAJsmtNE+wVkl1vai
	G4iXrvsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaOd-0000000EKxu-0Vfb;
	Thu, 10 Dec 2026 09:25:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaOa-0000000EKvu-3zhq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:25:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 230D062452;
	Thu, 10 Dec 2026 09:25:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1311F0092B;
	Thu, 10 Dec 2026 09:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894699;
	bh=CDMPJDsjCt5fz9kI4KQjCt84as5C1IGy5JmHvNRJJac=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L86OCjZuk+PmGH9BeZSTXjgi41g2N3ploI+tEWn+XtvDT1m+QOgD7k8AFeLcKH/H3
	 96+7VE+xWwJEuYb5Lmr0FBtMvNyynYncpC74O5/KGBcaOVnf10VLlHpO0r9zDfT4hL
	 w/4WbcHv3a5BxB/wuswBfPlp1SSARX5RukoAfPgw5hX4zG8t/DJqmwCPxRT3kAGT8u
	 sT+2FbBvY+1Qbtb7+MHO6UMCQABiwlgnyX66kmB0eoH/DgWw0TrYmDcELJMPY4dOVd
	 1qTHokINhpWHs9UxR95y22bXXepe8QwuitZykKsXhDWCj9B0YsSI77HI9BTfnBjqmL
	 UE4dHHG5YHAAw==
Date: Thu, 10 Dec 2026 10:24:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Christoph Stoidner <c.stoidner@phytec.de>
Cc: linux-arm-kernel@lists.infradead.org, Kr.Struzyna@phytec.de, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: freescale: Add PHYTEC phyFLEX-i.MX 93
 support
Message-ID: <20261210-arrogant-wine-skylark-0b1dea@quoll>
References: <20261203083529.22273-1-c.stoidner@phytec.de>
 <20261203083529.22273-2-c.stoidner@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203083529.22273-2-c.stoidner@phytec.de>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:35:29AM +0100, Christoph Stoidner wrote:
>  imx93-lino-verdin-dev-nau8822-btl-dtbs += imx93-lino-verdin-dev.dtb imx-tdx-nau8822-btl.dtbo
>  imx93-phyboard-nash-jtag-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-jtag.dtbo
> diff --git a/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi b/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi
> new file mode 100644
> index 000000000000..61e675aaebdd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/freescale/imx93-phyflex-fpsc-g-som.dtsi
> @@ -0,0 +1,722 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Copyright (C) 2026 PHYTEC Messtechnik GmbH
> + * Christoph Stoidner <c.stoidner@phytec.de>
> + *
> + * Product homepage:
> + * https://www.phytec.eu/en/produkte/system-on-modules/phyflex-imx-91/93-fpsc/
> + */
> +
> +#include <dt-bindings/leds/common.h>
> +
> +#include "imx93.dtsi"
> +
> +/{
> +	model = "PHYTEC phyFLEX-i.MX93";
> +	compatible = "phytec,imx93-phyflex-fpsc-g", "fsl,imx93";
> +
> +	aliases {
> +		/* FPSC alias definitions */
> +		/delete-property/ ethernet0;

Why is there invalid alias in the first place?

> +		ethernet1 = &fec;
> +		ethernet2 = &eqos;
> +		/delete-property/ i2c0;

All these IMX boards are simply wrong if they add fake aliases which
they need to remove later.


Best regards,
Krzysztof


