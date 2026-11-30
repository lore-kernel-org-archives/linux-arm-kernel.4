Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE426606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=unxwd0pQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V06P3PlG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rwNQa5shV5bka1sNMgt4RZFU8YpBmzFjjGTa1ct2ZCc=; b=unxwd0pQoqW+0+ucjD3dkbZ/5S
	E5r0mlVC6UIWwCLxQXWaiA4XC+y1gJ+JdYwguPbN/M3KWSefzbGA01St44jIRHEwVKSnoghb/BbqP
	8HQDp7Lc28ceZcAFVgwFC2pMJR49k/Prum3yIQVMnyqvsYJQA6OcSXJQJyhleqKwNb9P7f9QMnhtu
	uNiGjnAwdsiQQ/Ycqqz/3ch4NyokWG2lRPWVQNBmv5YW5L4mbMvi/wh1lZNefox9BO0hHfsh1+Efs
	VXoI9P0XPMsreh3280RoA4w09NXJP95lXIf35mdHLLCD/D9iEsOoFokfAbL1WjhxrRqEA4J4eZ/0V
	zgJIRUiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2VL-00000004uxI-3SHq;
	Mon, 30 Nov 2026 14:37:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2VK-00000004uwf-3X4E;
	Mon, 30 Nov 2026 14:37:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3663A40C3F;
	Mon, 30 Nov 2026 14:37:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A86F1F0089B;
	Mon, 30 Nov 2026 14:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049437;
	bh=rwNQa5shV5bka1sNMgt4RZFU8YpBmzFjjGTa1ct2ZCc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V06P3PlGnxdeD4ey1CSzS+F0i2KE3gmc0taehBYcpFfXtYxNr5zXlie4++qh1kM+G
	 LwZGuAxUejMqxhFVlAJTKofgmS8yd+kQ2zqex7UFXwUGjRr2V9LelwkgbrmYzSjKXt
	 YowG/z2MhanUlhKx+1Qclz5ALbrn/4Forwlb/JWsZZk9alq17HyLHAXqa7lUiloyVr
	 jvnr0obdQwH3PuQ8E5pBq5kEItRFeCF86L+YDMWwGNsRD4Sep20ES9smoh7tXGKvT2
	 npqF+c4cnFaMNckiD/k8kekfbS0vIT/ZUwZtEfN7dGnrjFWWHKuSqLMFKY3dN5cjWr
	 A0EIH5ee1H61w==
Date: Mon, 30 Nov 2026 08:37:15 -0600
From: Rob Herring <robh@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 02/12] dt-bindings: phy: amlogic: document the Amlogic
 Meson HDMI TX PHY
Message-ID: <20261130143715.GA412731-robh@kernel.org>
References: <20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr>
 <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 04:27:03PM +0100, Ronald Claveau wrote:
> Add a YAML binding for the HDMI TX PHY found on Amlogic Meson SoCs.
> It covers the GXBB, GXL and G12A variants, which are described by
> their own compatible strings:
> 
>   - amlogic,meson-gxbb-hdmi-tx-phy
>   - amlogic,meson-gxl-hdmi-tx-phy
>   - amlogic,meson-g12a-hdmi-tx-phy
> 
> The PHY is a child of the HHI system controller.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/phy/amlogic,meson-hdmi-tx-phy.yaml    | 33 ++++++++++++++++++++++
>  1 file changed, 33 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
> new file mode 100644
> index 000000000000..c5dd1036c375
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
> @@ -0,0 +1,33 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic HDMI TX PHY
> +
> +maintainers:
> +  - Ronald Claveau <linux-kernel-dev@aliel.fr>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - amlogic,meson-gxbb-hdmi-tx-phy
> +      - amlogic,meson-gxl-hdmi-tx-phy
> +      - amlogic,meson-g12a-hdmi-tx-phy
> +
> +  "#phy-cells":
> +    const: 0

You have no resources here. Make the parent node the phy provider. You 
can use a auxillary device if you need a separate driver.

Rob

