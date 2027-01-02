Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219C8606A685
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UCNkhPHL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkGfIPp8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Whc1ZMFKI7cpzU/tiUtcPHu2s5jaV9nP+EZiLPrS44=; b=UCNkhPHLr/scLI1WIHLrn0NP/v
	SMZmTWu5ZuhQnOp0jEItKBYo2Nxly1mHUg1zCRh+bpar5qYk7SDZKBvgOgJgeoHD7G9fFAwF+gFBj
	RJeg9l3SMHUh8MNDg7dNkJsTEFzUMgkqYTi//iY4uqrki4hZ1sbLIW/oYt1TRxkkXfZP8qh1HYSk4
	YOQ8tZSEKc7ewY1llRxs49InVDtlcNcWwga01KWdYpu3qurQyVOvnFHSld7DUjrnHlMJ8t3SnSccW
	kn2BKDw3r+3JTRqtydWurGBaq9UMOsh5afKACwFiRnXtHiQVrgAh2AtaLs8vumiTS3YE4fn8klX/Z
	VIXuH5sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvqV-00000002JKP-2kqK;
	Sat, 02 Jan 2027 09:56:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvqT-00000002JKD-3ETy;
	Sat, 02 Jan 2027 09:56:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E720860E1B;
	Sat,  2 Jan 2027 09:56:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9591F000C4;
	Sat,  2 Jan 2027 09:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883776;
	bh=3Whc1ZMFKI7cpzU/tiUtcPHu2s5jaV9nP+EZiLPrS44=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XkGfIPp8yqZRTv801UugEBU75UgTvR3ez9oGMzkVez8VhKsUMro2vckbZySt4SwIA
	 jhAcm2s1p32f4WnXC/TPKMu0fVKpnGsdLv/xQZeEYQ0QXg2WzSZfUjqObJ4PDmzdYx
	 jCkBFwqXjtUHAjdIVzIRJYBbf61qt0xfnbxyyoqnPs1Hle0t2Wy9oLATsVo5OCK9ZN
	 W2G4JRDDjsXRYzqE1WCXX5flaO018GQrCj63LOhCpX1wyRSzm+1sCPWDQEvEfUY5W6
	 Eq9TPggcZX33s00oDeJ5acqC2foxPL9t8GycMr/+nFsjtzq+tAUNho3V9Mh+ocUwk0
	 YqEKIfXtxcHaQ==
Date: Sat, 2 Jan 2027 10:56:12 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Sandy Huang <hjc@rock-chips.com>, Zhang Yubing <yubing.zhang@rock-chips.com>, 
	Frank Wang <frank.wang@rock-chips.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: phy: rockchip: usbdp: Reference
 common PHY polarity properties
Message-ID: <20270102-rare-agile-mosquito-e3fe3d@quoll>
References: <20270102022628.832120-1-damon.ding@rock-chips.com>
 <20270102022628.832120-2-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20270102022628.832120-2-damon.ding@rock-chips.com>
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

On Sat, Jan 02, 2027 at 10:26:27AM +0800, Damon Ding wrote:
> Reference phy-common-props.yaml so boards can describe DisplayPort TX
> lane polarity using the generic tx-polarity and tx-polarity-names
> properties.

But why? What exactly in the hardware are you describing? Does your
hardware simply change the lanes instead?

> 
> Use unevaluatedProperties: false so properties from the referenced
> schema are accepted while unknown properties remain rejected, and
> update the example accordingly.

Don't paste LLM reasoning here.

> 
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> 
> ---
> 
> Changes in v2:
> - Replace the vendor-specific rockchip,dp-lane-polarity-inverse
>   property with the generic tx-polarity/tx-polarity-names properties
>   by referencing phy-common-props.yaml. (Sashiko)
> - Switch additionalProperties to unevaluatedProperties so properties
>   provided by the referenced schema are allowed while unknown
>   properties are still rejected.
> - Update the example to include phy.h and use
>   tx-polarity/tx-polarity-names.
> ---
>  .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> index 89efaf005a7b..5595582b43b6 100644
> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
> @@ -10,6 +10,9 @@ maintainers:
>    - Frank Wang <frank.wang@rock-chips.com>
>    - Zhang Yubing <yubing.zhang@rock-chips.com>
>  
> +allOf:
> +  - $ref: /schemas/phy/phy-common-props.yaml#
> +
>  properties:
>    compatible:
>      enum:
> @@ -147,11 +150,12 @@ required:
>    - reset-names
>    - "#phy-cells"
>  
> -additionalProperties: false
> +unevaluatedProperties: false

Your device does not allow rx polarity, so this should stay as was and
list only applicable properties with :true.

>  
>  examples:
>    - |
>      #include <dt-bindings/clock/rockchip,rk3588-cru.h>
> +    #include <dt-bindings/phy/phy.h>
>      #include <dt-bindings/reset/rockchip,rk3588-cru.h>
>  
>      usbdp_phy0: phy@fed80000 {
> @@ -173,4 +177,6 @@ examples:
>        rockchip,usb-grf = <&usb_grf>;
>        rockchip,usbdpphy-grf = <&usbdpphy0_grf>;
>        rockchip,vo-grf = <&vo0_grf>;
> +      tx-polarity = <PHY_POL_INVERT>;
> +      tx-polarity-names = "dp";
>      };
> -- 
> 2.34.1
> 

