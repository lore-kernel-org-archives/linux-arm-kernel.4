Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8388606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oyw86/Y7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aspffp4t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y9ScWhoEpnQ3ywADly2tSopNuWd1iqFZJof06WKfrNc=; b=Oyw86/Y7l0uPp9s6EhrrJnh0UF
	MookJ/2BSpUaA1bLDhayjyVq5fGhR1VzbIs3di4odpIvL74KdFjPwinYsQckPJ05fn50j3r5V7IsH
	TQH7KuQQOD3KbNq5JT199Hb7W0Q3ixd7qm7TfyTkScJtczuWmqPLcm9sK0+ob29yhwDa199mPx6H5
	3TF17OPxgANhuhAjtMzqcsdilCSAvrt6/atXluEAEH60FF2KXPmjlIaumS0VgP/tM/44gspo7sIUp
	pkQP8u3GMhY4AUscmx0rkYQo1GS8mgWVSsOvrXJZAWQoafW8cb8AKPI2ktrdUMDKW4SH/6GkNN2VW
	4o+3Yd3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHUU-0000000CmNc-2vqd;
	Wed, 23 Dec 2026 08:14:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHUT-0000000CmN6-3R0c;
	Wed, 23 Dec 2026 08:14:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B63944749;
	Wed, 23 Dec 2026 08:14:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DF791F000D9;
	Wed, 23 Dec 2026 08:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013669;
	bh=y9ScWhoEpnQ3ywADly2tSopNuWd1iqFZJof06WKfrNc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Aspffp4tF3Ey8xiJ4t5uxC4PG20kkH8j04TXBocqxeL0CJFuQWemUldEKWGkeRK0g
	 0Z939fj6Tlvode0HaDmK2qxPlm798f70lQ1MSSGhUtVtdv8kD2QGR5Eyu9OmAMwra9
	 jIAdYXJyFAunh9ouqTWNnPUWYJLNNgnDhcEivLQukJbAuzkGh3XJM+gOfwdGy2JRE0
	 FJykSsdPJrVY7zF4MvjHaITTxmQtjFMnyzHzjV9ekRXwHmyGA8x3R2ko9qDezOqt2o
	 CLmM4nfdnBeascOCgqr80gYjgaDcnAsAx/tWdNFpsK2UGP4K86RzgaoZQ+S0LLWlYP
	 EpPFajw2KJRQw==
Date: Wed, 23 Dec 2026 09:14:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ao Xu <ao.xu@amlogic.com>
Cc: David Airlie <airlied@gmail.com>, Rob Herring <robh@kernel.org>, 
	dri-devel@lists.freedesktop.org, Neil Armstrong <neil.armstrong@linaro.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Simona Vetter <simona@ffwll.ch>, Maxime Ripard <mripard@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 05/20] arm64: dts: amlogic: add RDMA interrupt to VPU
 nodes
Message-ID: <20261223-soft-cuddly-tanuki-6fa58a@quoll>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-5-f693ed1dc1d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-meson-vpu-pipeline-v1-5-f693ed1dc1d9@amlogic.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 13:47:56 +0000, Ao Xu wrote:
> The Amlogic VPU has a Register DMA (RDMA) that can automatically replay
> register writes on VSYNC events. The RDMA completion interrupt is routed
> to GIC SPI 89, separate from the VENC VSYNC interrupt on SPI 3.
> 
> Add the RDMA interrupt to the VPU nodes for G12 and GX SoC families and
> name both interrupts, so the DRM driver can request the RDMA interrupt
> by name when RDMA support is enabled.
> 
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
>  arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 4 +++-
>  arch/arm64/boot/dts/amlogic/meson-gx.dtsi         | 4 +++-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





