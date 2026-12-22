Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABFA606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L7HgJ+YW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKgiQSdX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bVRtQA2qVpIsgtLfe6Cv7Sxeo3I/OVXdmqLDZQVNWNQ=; b=L7HgJ+YWTnokcP8gd8InoFFrOH
	zfgUg575jcHIPSHrRbgD6HmHgxZCwOaIQG7IqXuaKRVbSbANQWb2uIUFeIj5pa08sYA//cSgdWH71
	CfbLYMlPqY+/XUMPte/SVqBa/916qUP8T6SJheQeTyC+Qafuav+SqNm6qBmNf2bu6oYGTfHq+24kF
	DbaqIDM6CSisl3Rz+97af2yp45YzRaEJ80czguTsHSZ13+nA22cHKQsTJLnJSkr8qrq61a9ZVN5mN
	FquY0pjmCHKOd0mrLR6pEWlKCcPhcfIBj+TQ59W3PuuBocEgOqdZPdCxGFlPv5CTmkuGwYX5olUT/
	EimQQd6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzkO-0000000AjiR-2Klt;
	Tue, 22 Dec 2026 13:17:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzkN-0000000AjiD-21tb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:17:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4164E43B1C
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 13:17:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264921F000DC
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 13:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945463;
	bh=bVRtQA2qVpIsgtLfe6Cv7Sxeo3I/OVXdmqLDZQVNWNQ=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=BKgiQSdXEAS2pDy0jySGc6b2Wo0QmFd3PnoyX+9SOvFu8atN6GCbR4wYxZ6Bvckll
	 3KzRBPSswN0W2Sjk/2xupYRloZDkF2/o4tZNb7Mf1ROKQrnqc/ZSRNUHPKiT+PZYHx
	 8me4bCnKiV7GbYKBzxn+Fn4WEQNyBmZEnV/WwcFY5RrIczhM8IWp2Ygr5BydV/ODeS
	 b5nVVpJc0OCr0ZDBOzOYGFZ0Fe5znyU2p+KCis6A6k4OmGCCE6y60M2DTs/uIiWxLG
	 ltiRbzEJT0UDoFMNxeIYCTi9PwaZ2JPOI2NOVgGwi54TspRea6f94TBrnmw40Vguop
	 Ryhb8XYwYuOKw==
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7db17787a16so202217137.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:17:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHgY6HuWFdrESxJIKL6tGQ4mLeLZUJqm0y4HMvaFX54Co36tMprmOsNBfRrGFvk/MLDx0S71sHYlPZqQsuVgsAd@lists.infradead.org
X-Gm-Message-State: AB4q+uGU//whzr/TShHvE58uNC7upcp/EPjk6hzh0kWGO8IFrluKp4DY
	siE157G0Yp4gIdjXsxnUrLbkG8m2PjTMMcxFYUnZRmEV3ZHwKywt7kaJiK182nRRAP1KsMk+6o5
	7+e0BrpxCKGN5gBXCCeauaCKf8HhFfzY=
X-Received: by 2002:a05:6102:919:b0:7db:58dd:b9cc with SMTP id
 ada2fe7eead31-7ddc00f7dc9mr536229137.31.1797945462295; Tue, 22 Dec 2026
 05:17:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com> <20261219203215.343285-2-alexander.sverdlin@gmail.com>
In-Reply-To: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 22 Dec 2026 21:17:30 +0800
X-Gmail-Original-Message-ID: <CAGb2v67KxcvjwX7t09qL24gO5owmhp6nKA04usqpTqeBu+XhGA@mail.gmail.com>
X-Gm-Features: Aa3M54pNFVgRE0Pkq4HPEqdc5M195H_na6_Nhf8vqZKTGf6nqpaR-jZwK33OtSU
Message-ID: <CAGb2v67KxcvjwX7t09qL24gO5owmhp6nKA04usqpTqeBu+XhGA@mail.gmail.com>
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 4:32=E2=80=AFAM Alexander Sverdlin
<alexander.sverdlin@gmail.com> wrote:
>
> The audio codec embedded in the Allwinner A100 and A133 SoCs contains its
> own playback and capture FIFOs, serviced by the DMA controller, two DACs
> feeding a stereo headphone amplifier and a mono line output, and two ADCs
> with differential microphone inputs.
>
> Expose the FIFO interface as DAI 0 and the analog codec as DAI 1. The lin=
e
> output can be wired single-ended or as a differential pair, which is
> described by a property.

It's one contained block, and the DAI's don't go anywhere outside the block=
.
There's no need for this. Please see

> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
> ---
>  .../sound/allwinner,sun50i-a100-codec.yaml    | 125 ++++++++++++++++++
>  1 file changed, 125 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun=
50i-a100-codec.yaml
>
> diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a10=
0-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a10=
0-codec.yaml
> new file mode 100644
> index 0000000000000..a4e0aa56a3eb5
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec=
.yaml
> @@ -0,0 +1,125 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/sound/allwinner,sun50i-a100-codec.yam=
l#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A100 Audio Codec
> +
> +maintainers:
> +  - Alexander Sverdlin <alexander.sverdlin@gmail.com>
> +
> +description:
> +  The audio codec embedded in the Allwinner A100 and A133 SoCs. It conta=
ins
> +  the playback and capture FIFOs as well as two DACs, two ADCs, a headph=
one
> +  amplifier, a line output and two microphone inputs.
> +
> +allOf:
> +  - $ref: dai-common.yaml#
> +
> +properties:
> +  compatible:
> +    const: allwinner,sun50i-a100-codec
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Bus clock
> +      - description: DAC module clock
> +      - description: ADC module clock
> +
> +  clock-names:
> +    items:
> +      - const: bus
> +      - const: dac
> +      - const: adc
> +
> +  resets:
> +    maxItems: 1
> +
> +  dmas:
> +    items:
> +      - description: RX DMA channel
> +      - description: TX DMA channel
> +
> +  dma-names:
> +    items:
> +      - const: rx
> +      - const: tx
> +
> +  "#sound-dai-cells":
> +    const: 1
> +    description:
> +      The cell selects the DAI, 0 for the FIFO interface and 1 for the
> +      analog codec.
> +
> +  avcc-supply:
> +    description: Analog supply
> +
> +  cpvin-supply:
> +    description: Headphone amplifier charge pump supply
> +
> +  allwinner,lineout-differential:
> +    type: boolean
> +    description:
> +      The line output is wired as a differential pair (LINEOUTLP and
> +      LINEOUTLN) instead of single-ended.

I believe this is a toggle in the registers. You could model it as
a mixer control, or even expose it as separate pins for the routing,
and set the register value based on how the routes go.

I don't think there is a reason to have a separate property.

> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - resets
> +  - dmas
> +  - dma-names
> +  - "#sound-dai-cells"
> +  - avcc-supply
> +  - cpvin-supply
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sun50i-a100-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/sun50i-a100-ccu.h>
> +
> +    codec: codec@5096000 {
> +        compatible =3D "allwinner,sun50i-a100-codec";
> +        reg =3D <0x05096000 0x330>;
> +        interrupts =3D <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&ccu CLK_BUS_AUDIO_CODEC>,
> +                 <&ccu CLK_AUDIO_DAC>,
> +                 <&ccu CLK_AUDIO_ADC>;
> +        clock-names =3D "bus", "dac", "adc";
> +        resets =3D <&ccu RST_BUS_AUDIO_CODEC>;
> +        dmas =3D <&dma 7>, <&dma 7>;
> +        dma-names =3D "rx", "tx";
> +        #sound-dai-cells =3D <1>;
> +        avcc-supply =3D <&reg_aldo1>;
> +        cpvin-supply =3D <&reg_eldo1>;
> +    };
> +
> +    sound {
> +        compatible =3D "simple-audio-card";
> +        simple-audio-card,name =3D "sun50i-a100-audio";
> +        simple-audio-card,widgets =3D "Headphone", "Headphone Jack";
> +        simple-audio-card,routing =3D "Headphone Jack", "HPOUTL",
> +                                    "Headphone Jack", "HPOUTR";
> +
> +        simple-audio-card,cpu {
> +            sound-dai =3D <&codec 0>;
> +        };
> +
> +        simple-audio-card,codec {
> +            sound-dai =3D <&codec 1>;
> +        };
> +    };

It's one contained block, and the DAI's don't go anywhere outside the block=
.
There's no need to use simple-audio-card.

ChenYu

