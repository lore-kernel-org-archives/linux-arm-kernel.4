Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FC7606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZwnMV+Hs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG7xDZq0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vauidakwivAOm60dO1+iSEDVX4k5rJ4d5nvKGGCZaCo=; b=ZwnMV+HseIghlBWiojRAQ1AluC
	MajyIixGKITQce5daFbtu7YZ92iaft3+8DVGV6S46t/P1Gb4ZGTY8L5D5xCZ6LPP4OSnWCjfCWoiR
	Y2gpgRhpTp0W9OOG+dbEhYKcv3FFktkA6xyVkFcgNPuBVa8nxCdrdTDJmPq/+tXPrCU3ZwWjMxJph
	h+ByT+GhSD8AHYyEkYKTswAJmcXRZxDeXJeUVpe9SQpNShsPiI/QP9kNYIPLMBCTdY/eplYkHkq5T
	d4Lxnyt33C5xJrhWFqHGa5HFZx9B2tyIC0GGDEDIC+2EfEVOjpRiIF5jPTLFNw3F24EIpU/K5mEY3
	MlxVUahg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSJh-00000003aDI-34SO;
	Tue, 29 Dec 2026 08:12:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSJg-00000003aD1-0Rbt;
	Tue, 29 Dec 2026 08:12:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18381602C3;
	Tue, 29 Dec 2026 08:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646A71F000D9;
	Tue, 29 Dec 2026 08:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531938;
	bh=vauidakwivAOm60dO1+iSEDVX4k5rJ4d5nvKGGCZaCo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nG7xDZq08mgI85tcLFr+7axNxEVsKZSLkEVBliKBKOh2dIhhR/2dpNpAzBSJkiSy6
	 B0yLz5usJTO7mumg+xJFj0gTMmpoZQW0gQOHGqHG3ZW8qhbP35BoiTDCRmSCGxECja
	 BBI3TJhqI1uVOdfLOa0fOpy8KjFnE+a+FErTSaeJuaKqa0dzSqQuIEMAIx/3FKjz2N
	 4GJ+jLkgimEjZzKvBQ6DPlDdqpJD3Ibqairz2BbK0T1KfFcE8TxoK3q5RraoD8fZxy
	 tprmNNnmHDZKGhX6IKaPCvC1jU5L+ynaMANO4Ka9jsrjtypksITwagpNWU6QXYey0P
	 thZ0+EnGVHO7A==
Date: Tue, 29 Dec 2026 09:12:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and
 G12A HDMI TX PHY
Message-ID: <20261229-jade-curassow-of-development-bb9ae6@quoll>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 06:28:39PM +0100, Ronald Claveau wrote:
> Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
> found on the GXBB, GXL and G12A SoCs, using the following compatible
> strings:
> 
>   - amlogic,meson-gxbb-hdmi-tx-phy
>   - amlogic,meson-gxl-hdmi-tx-phy
>   - amlogic,meson-g12a-hdmi-tx-phy
> 
> The PHY is a child of the HHI system controller.
> 
> Since the binding is no longer specific to the Meson8 family, rename it
> to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.

Filename must match compatible.

> 
> Also remove the "clocks" property and drop it from the examples as it is
> managed by the VPU.

I don't understand how this is relevant and related. You add new device,
so old/existing device loses clocks? Really, how?

Best regards,
Krzysztof


