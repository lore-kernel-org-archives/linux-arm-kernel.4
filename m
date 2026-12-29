Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CA9606A692
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vwy9dQRu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrAPKdUY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=64c+xya5f95CSOpJAyM9+lkbZRFurOGDJg3fr7wGfoo=; b=vwy9dQRudO4i2HwUsW3jwTut9w
	VbWkxeMfGok4qBqniTyfm7A60du5M+8L+g0LCfATeSaG4ldLv7jRDI3cjmlBuwaGyMQizEX5P1mfp
	9mIBqd+UrVHq0pTrCJG4fri4rDzXp9pfncCXxeqD3+U1L50kgsaYT0Epz4YLlHfl38U/jKVuteCsE
	eW3fsinbLHWWahgccSxNWqQulYNnx/oF3xaoi3wfyfOAS2kjGofNdcDDfuzykhFb4uI6/GqBZyzzO
	477AhCV1VZ+oUlozc6zdeGNsK43RdI41FsAI96KNJn3vcw+kTBwXKZu/B94NkXk/W/EZKqppyVLLH
	3p9RKFsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSLI-00000003aO9-0KwX;
	Tue, 29 Dec 2026 08:14:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSLG-00000003aNq-3UTE;
	Tue, 29 Dec 2026 08:13:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A71844288;
	Tue, 29 Dec 2026 08:13:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82EB1F000DA;
	Tue, 29 Dec 2026 08:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532038;
	bh=64c+xya5f95CSOpJAyM9+lkbZRFurOGDJg3fr7wGfoo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nrAPKdUYmjSnjAYyVhbdpucgETmtlsm7/IpOobybPGRsvKALMJmhJjQUmQesXgCe6
	 0HS7IaxHXAEYx92rRWOsV00Vc/QKe6/uEziVs69TM8cVW6zlaIKCqYzPNnl4NdXFOF
	 A36fHE29iMW46xY1fODe7IUxplA2Yea6tgON4ST5C9B4Geigle/umHA1T+dn0IMkKh
	 eSjE0BRwJuSqXdT3zhUn44vC5RG+zTe0RqMVK9r9+0T/uWMy+pWN8Tzm0BRnGLO1rB
	 3JcS5f9HzdFMBGV+AaFZQmOYMuz5VYGWwrk0JXzucuXJba1Ph4rHLrnDSZ6Oso91cN
	 d+/RkOT2zyEeg==
Date: Tue, 29 Dec 2026 09:13:52 +0100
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
Subject: Re: [PATCH v7 03/11] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add hdmi-phy child node
Message-ID: <20261229-scrupulous-wondrous-markhor-e4ef17@quoll>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-3-69cab331c28c@aliel.fr>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 06:28:40PM +0100, Ronald Claveau wrote:
> The HDMI TX PHY found on Amlogic Meson SoCs is a child of the HHI
> system controller.
> 
> Add an optional "hdmi-phy" child node referencing the
> amlogic,meson-hdmi-tx-phy binding, and add it to the example.
> 
> Also add "#address-cells" and "#size-cells" properties needed to
> describe its "reg" property.

Drop sentence. You should explain here why, not what.

> 
> The node is forbidden for the other system controller variants.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 23 ++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> index 285edac4c082..137d3b6aad9f 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> @@ -36,6 +36,17 @@ properties:
>    phy:
>      type: object
>  
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^hdmi-phy@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/phy/amlogic,meson-hdmi-tx-phy.yaml

You have already children without MMIO, so don't introduce
inconsistency.

Best regards,
Krzysztof


