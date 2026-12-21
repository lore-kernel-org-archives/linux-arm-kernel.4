Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FEB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c+ETvBE2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1YGendT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ugZ/bk1zh4L5aFJQeDv4Iu3HvV53+Cm7EvKy2zi0p2Y=; b=c+ETvBE2MZxduP
	Y/VzqMNknOJYKyvtcmhHV2ehITTYGQn1b7yE53A/8RasCQWg4tL86C1q8tNUEU07duFDAigOVXmWO
	yMTBaWmBBnaYa5bB7AgK90NKC7jxgZQuD42qSxyLrwDHWKZERdam6tgIWogVcE2IGQ4/37Rn3s/fm
	5P/hEZB6rjch/vrc7V7D7xdz5DJu6egMR/KrdUjtghafch7eVaWxKD7mkvKGaPqMp4Im5jd6AKq2y
	zzF4f8eO9mJ40PAi4PcWRnA+pQVoaUgoqLyWnCot5RfxEBPvgN+t7ywicVJt3sgtXy366llPbYjda
	1ptOql/GGYtqZ3Na2ZHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj3X-000000096ZG-0jaX;
	Mon, 21 Dec 2026 19:28:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj3W-000000096Z6-0pD3;
	Mon, 21 Dec 2026 19:28:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FFDA42445;
	Mon, 21 Dec 2026 19:28:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D041F000D9;
	Mon, 21 Dec 2026 19:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881301;
	bh=ugZ/bk1zh4L5aFJQeDv4Iu3HvV53+Cm7EvKy2zi0p2Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=e1YGendTGeiPxcg43uUVTkjgOz+3+696rzrBGZL0gOOdA2sMl7Ibe/C9awYfZ9cyV
	 fFatxPqxAr5tEOIbPvmp7Bt1rCGJ41AOGcyn+f3wsb9CqufVNVQGkvhOOM37CtTV/Z
	 7y6zD0/i25HIuxVWK/rZK30tLxDHirZmlgYeIXz4VH4VGGfinjuofVEv2YJSA75XKj
	 uRvDj4ePMzlny0CwmmDf3iYdx2ReqJTDpHOmoK9AwHHAKuM0+wiueHoRL/ZXdaiiBH
	 0ICgPhucgj/qI6fmMFFJEuwMPDhK9p0xZQkrF5jR5C/r4Wy/2jGBO9z2Oz14Bp4Xtn
	 upyW4lcsllsnQ==
Date: Mon, 21 Dec 2026 19:28:08 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Philip <dieselnutjob@tuxtab.com>
Cc: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>,
 Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, Jessica
 Zhang <jesszhan0024@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 5/7] dt-bindings: iio: accel: Add MEMSIC MXC4005
 and MXC6655
Message-ID: <20261221192808.0eafbe56@jic23-hlaptop>
In-Reply-To: <20261220223720.483103-6-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
	<20261220223720.483103-6-dieselnutjob@tuxtab.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 22:37:18 +0000
Philip <dieselnutjob@tuxtab.com> wrote:

> The MXC4005 and MXC6655 are listed as trivial devices, which rules out
> the mount-matrix property that the mxc4005 driver already reads and that
> boards need to describe how the sensor is mounted. Move them to a
> binding of their own that allows it, together with the optional
> data-ready interrupt and the supply.
> 
> Both parts have a single supply pin, VDD; the I2C bus level (VIO) is
> set externally by the pull-ups. The supply is optional so that existing
> device trees without it stay valid.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
This AI tool use section now belongs under the --- 
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Sign off needs be a recognisable name. Whilst it doesn't have to be a ful
legal name, there are a lot of Philip's in the world. 
It does seem that with your email adddress / dieselnutjob is easy to
associate with you. So maybe that's enough.

> ---
>  .../bindings/iio/accel/memsic,mxc4005.yaml    | 56 +++++++++++++++++++
>  .../devicetree/bindings/trivial-devices.yaml  |  4 --
>  2 files changed, 56 insertions(+), 4 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
> 
> diff --git a/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
> new file mode 100644
> index 000000000..d652fa534
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
> @@ -0,0 +1,56 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/accel/memsic,mxc4005.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: MEMSIC MXC4005 and MXC6655 3-axis accelerometers
> +
> +maintainers:
> +  - Philip <dieselnutjob@tuxtab.com>
> +
> +description:
> +  3-axis I2C accelerometers with selectable +-2G, +-4G and +-8G ranges and
> +  an optional data-ready interrupt.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - memsic,mxc4005
> +      - memsic,mxc6655
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  vdd-supply: true
> +
> +  mount-matrix:
> +    description: an optional 3x3 mounting rotation matrix.
> +
> +required:
> +  - compatible
> +  - reg

We'd normally require vdd-supply whether or not the driver
actually turns it on, or fallbacks can be used.

Otherwise this looks fine to me.

Jonathan

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        accelerometer@15 {
> +            compatible = "memsic,mxc6655";
> +            reg = <0x15>;
> +            interrupts = <12 IRQ_TYPE_EDGE_FALLING>;
> +            mount-matrix = "-1", "0", "0",
> +                           "0", "1", "0",
> +                           "0", "0", "1";
> +        };
> +    };
> +...
> diff --git a/Documentation/devicetree/bindings/trivial-devices.yaml b/Documentation/devicetree/bindings/trivial-devices.yaml
> index a8b2b9dea..49de805f5 100644
> --- a/Documentation/devicetree/bindings/trivial-devices.yaml
> +++ b/Documentation/devicetree/bindings/trivial-devices.yaml
> @@ -265,14 +265,10 @@ properties:
>            - memsic,mmc5603
>              # MEMSIC 3-axis magnetometer (Support I3C HDR)
>            - memsic,mmc5633
> -            # MEMSIC 3-axis accelerometer
> -          - memsic,mxc4005
>              # MEMSIC 2-axis 8-bit digital accelerometer
>            - memsic,mxc6225
>              # MEMSIC 2-axis 8-bit digital accelerometer
>            - memsic,mxc6255
> -            # MEMSIC 3-axis accelerometer
> -          - memsic,mxc6655
>              # Menlo on-board CPLD trivial SPI device
>            - menlo,m53cpld
>              # Microchip differential I2C ADC, 1 Channel, 18 bit


