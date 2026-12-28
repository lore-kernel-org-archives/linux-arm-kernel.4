Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1F5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 01:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p/0pVgu3;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=NEhkik8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wXw1+Job1lU7cm/ksNIPlK1tVsHoQkpNaRU8wmbziEc=; b=p/0pVgu32mqy0q
	8bXlY9SL4sazW/yjRh05gXpVEzRAXsq6dAu97tLEy7rj8j9jl6SJegGiq6cdlhOM8wEn+wBaQC76L
	aS5RE3aXpRvbQ53t5y6xx2nkka59bqLg4oW2x1RcTZw+NWm2sY2WpEi4gYjoBkb0aChNWXeIX4Z9H
	aNev8Vq1YbVODwKz62KaV9ikNL4pcsM6I1z30IyeUJvFf9+vUXryiqIC5Ucpl33v07IXs1JdsBmCc
	I4z7RDiKRwYWJFLLgtDK0CwODKgrTPf85N+IGbXkJpQvJsjamqhehMpLpinaKUa8jgfxzNsnYWXBu
	YaxNuOzKd5/ZC9ppoy6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzOs-00000001P6V-1Vlw;
	Mon, 28 Dec 2026 01:19:46 +0000
Received: from mail-m16023653152.xmail.ntesmail.com ([160.236.53.152])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzOn-00000001P4S-2A0X;
	Mon, 28 Dec 2026 01:19:44 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7263de813;
	Mon, 28 Dec 2026 09:19:29 +0800 (GMT+08:00)
Message-ID: <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
Date: Mon, 28 Dec 2026 09:19:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: brad@danga.com
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Damon Ding <damon.ding@rock-chips.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Shawn Lin <shawn.lin@rock-chips.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2ba3b2a9903a7kunm3f46647fbeebdf
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTx5DVkNDQxkYHh1JS00fQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	tNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=NEhkik8uvBC5vWVJrfjyiMiBg/GdyLYeX0aHWu7+2GDamT+aRAwRcDf49rRrfAxcpqX3LR5iDiE1GWrg0sGuIxi+GpfgSp33a+jeeYVj+FJnuDW74K0MDtzgyiOP9tOwI19tTgyz5H95t3T9olujbMHFdwX4j+5xsC77AIsp46M=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=wXw1+Job1lU7cm/ksNIPlK1tVsHoQkpNaRU8wmbziEc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_171942_212649_6F728683 
X-CRM114-Status: GOOD (  19.49  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brad,

On 12/28/2026 12:14 AM, Brad Fitzpatrick via B4 Relay wrote:
> From: Brad Fitzpatrick <brad@danga.com>
> 
> The reg of an endpoint under a VOP2 video port is the output interface
> id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> parses it to decide which interface mux to program, and id 0 is not a
> valid interface.
> 
> The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> reg = <0> instead of the interface id. It passes dtbs_check, but at
> runtime the interface mux is never programmed and the real cause hides
> behind "Invalid interface id 0 on vp0" followed by port mux done
> timeouts and flip_done warnings that look like a VOP2 timing bug.
> 
> I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> a vop2.
> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---
>  .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> index 93da1fb9adc47..4805b4a49e7f7 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> @@ -112,6 +112,24 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
>  
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              Connection to one of the VOP2 output interfaces. The reg
> +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> +              defines from dt-bindings/soc/rockchip,vop2.h, and not an

> +              endpoint index: the rockchip DRM code parses it to decide
> +              which interface mux to program. Interface id 0 is not
> +              valid, and a missing reg parses as 0, so both leave the
> +              interface never enabled behind a misleading port mux
> +              timeout.

Please drop these comment.

You don't need to explain what happens if an incorrect value is entered.

> +            properties:
> +              reg:
> +                minimum: 1
> +            required:
> +              - reg
> +
>      required:
>        - port@0
>  
> 

-- 
Best, 
Chaoyi


