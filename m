Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643BE606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f83I/LvD;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=u4BmoWIW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aTcpbX8JQ/fKxhhx1zLvfUoKv7wskUp0iMxJLSyi/sI=; b=f83I/LvD5blIZR8PBIB6lQ+L5v
	2mXXDUfurrO4quWg81Aet2bVYHQJCDxWIV+T4Zmcw//bxg6HMTnTLO83ibOjRcBlSXXrLdgKewKUc
	8lpedSh2HzBpErsuBZ0Lkm44uo3wq1VIV1Po9RJMW2M+Fmtu7YBjz34eQG2B5y1xPTe0/GRel0nTN
	frtdpXfpRBestXDcNDSEexPGEYL17SZr29NRMWvMGCyVt/AKn56wqy4b4vS6pSupo84+dcZzexfMB
	T66yTJYc7R79ZlQR/51jcnI/1iRb+9C909nDggcA85UYggzpcN9kZyZ3SAiTQq1rL3B6E02GqNkJ+
	oMUws9yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7sp-0000000GFLy-3QRT;
	Thu, 17 Dec 2026 09:34:43 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7sn-0000000GFKZ-0ktz;
	Thu, 17 Dec 2026 09:34:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=aTcpbX8JQ/fKxhhx1zLvfUoKv7wskUp0iMxJLSyi/sI=; b=u4BmoWIW9FXkdqY5qXRug+t32w
	7iWKtWlHwZAEqk8cSnLN6F10VfdKNEdSQxQwdnuiFC1zW9VHak5bfe2LlTF2s+MdT2vBQYLaB8CMr
	z28SQ2YTw94oPfjvQzYWEEp9bS8uTQ6c3Fh13vmWW6lLRCAcz2UqfSbQrjL5nDARjeVL2emvdvmDJ
	q5DqPSATwJxbuaLuv7gxuxfYCcu0xkLbAvkahClYAvkBNzUAeGwGTMHaV+TqlMgiXHg/SydImHXeH
	ROwblmroomAezryj+7oZIirlktanowBKxPJ9pj7Iew7cdSy/WHNjFAaF9RnZGXLQ4EiBSMSkRG9H4
	NbRTqSgg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Weihong Guan <weihong.guan@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
 Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 Weihong Guan <weihong.guan@gmail.com>
Subject: Re: [PATCH 4/4] arm64: dts: rockchip: Add YourLand CodeBook
Date: Thu, 17 Dec 2026 10:34:34 +0100
Message-ID: <sLQQKxCCQ_iefslWSo6VZw@sntech.de>
In-Reply-To: <20261216135757.2179563-5-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-5-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_013441_219117_79163806 
X-CRM114-Status: GOOD (  23.17  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 16. Dezember 2026, 14:57:57 Mitteleurop=C3=A4ische Normalzeit =
schrieb Weihong Guan:
> The YourLand CodeBook is a 14-inch laptop built around the Rockchip
> RK3588. Add a devicetree for it, covering:
>=20
> - two RK806 PMICs on SPI2
> - CPU DVFS, the GPU and the NPU
> - 1920x1080 eDP panel on eDP1 with PWM backlight, HDMI0 with audio
> - NVMe on PCIe 3.0 x4, eMMC, microSD, SPI NOR flash
> - AP6275S Wi-Fi (SDIO) and Bluetooth (UART1)
> - ES8326 audio codec: headphones, speakers through an amplifier,
>   internal and headset microphones
> - an internal USB 2.0 hub on USB host 1 for the keyboard, touchpad and
>   both USB-A ports; the camera on USB host 0
> - HYM8563 RTC, lid switch, 12 V jack detection, charge LEDs
>=20
> The PMICs' rails are Rockchip's dual-RK806 setup, as on the RK3588
> EVB1; the machine's vendor devicetree takes them from the same file of
> Rockchip's BSP (rk3588-rk806-dual.dtsi).
>=20
> The eDP panel's 141 MHz pixel clock needs V0PLL at 2256 MHz: from the
> CPLL the VOP gets 136.36 MHz, a 58.08 Hz refresh.
>=20
> The battery charger, fuel gauge and USB-C PD controller are left for
> later.
>=20
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  arch/arm64/boot/dts/rockchip/Makefile         |    1 +
>  .../dts/rockchip/rk3588-yourland-codebook.dts | 1394 +++++++++++++++++
>  2 files changed, 1395 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook=
=2Edts
>=20
> diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/=
rockchip/Makefile
> index 175c788e69..a740bb42e1 100644
> --- a/arch/arm64/boot/dts/rockchip/Makefile
> +++ b/arch/arm64/boot/dts/rockchip/Makefile
> @@ -237,6 +237,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-toybrick-x0.d=
tb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-turing-rk1.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-vicharak-axon.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-vicharak-vaaman2.dtb
> +dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-yourland-codebook.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588-youyeetoo-yy3588.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588s-armsom-sige7s.dtb
>  dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3588s-coolpi-4b.dtb
> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts b/=
arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts
> new file mode 100644
> index 0000000000..57e1d1632d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts
> @@ -0,0 +1,1394 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * YourLand CodeBook, a 14-inch laptop built around the Rockchip RK3588
> + */
> +
> +/dts-v1/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/input/input.h>
> +#include <dt-bindings/input/gpio-keys.h>
> +#include <dt-bindings/leds/common.h>
> +#include <dt-bindings/pinctrl/rockchip.h>
> +#include <dt-bindings/soc/rockchip,vop2.h>
> +#include "rk3588.dtsi"
> +
> +/ {
> +	model =3D "YourLand CodeBook";
> +	compatible =3D "yourland,codebook", "rockchip,rk3588";
> +
> +	aliases {
> +		mmc0 =3D &sdhci;
> +		mmc1 =3D &sdmmc;
> +		mmc2 =3D &sdio;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial2:1500000n8";
> +	};
> +
> +	backlight: backlight {
> +		compatible =3D "pwm-backlight";
> +		enable-gpios =3D <&gpio4 RK_PB5 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&bl_en>;
> +		pwms =3D <&pwm15 0 25000 0>;
> +	};
> +
> +	/* The charge indicator by the power jack, white and green */

please drop comments that don't add value.
The nodes below contain all the necessary information the comment
provides.

> +	charge-leds {
> +		compatible =3D "gpio-leds";
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&led_charging_pin>, <&led_full_pin>;
> +
> +		led-charging {
> +			color =3D <LED_COLOR_ID_WHITE>;
> +			function =3D LED_FUNCTION_CHARGING;
> +			gpios =3D <&gpio3 RK_PD4 GPIO_ACTIVE_HIGH>;
> +			default-state =3D "off";
> +		};
> +
> +		led-full {
> +			color =3D <LED_COLOR_ID_GREEN>;
> +			function =3D LED_FUNCTION_CHARGING;
> +			gpios =3D <&gpio3 RK_PD3 GPIO_ACTIVE_HIGH>;
> +			default-state =3D "off";
> +		};
> +	};
> +
> +	/*
> +	 * The 12 V jack: it powers the system and charges the battery on a
> +	 * path of its own, beside the USB-C's charger. Its detect is GPIO0_D1,
> +	 * low.
> +	 */

in contrast, this provides additional information, keep it

> +	dc-in {
> +		compatible =3D "gpio-charger";
> +		charger-type =3D "mains";
> +		gpios =3D <&gpio0 RK_PD1 GPIO_ACTIVE_LOW>;
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&dc_det>;
> +	};
> +
> +	/* The lid's hall sensor: low with the lid shut */

again not providing additional information

> +	gpio-keys {
> +		compatible =3D "gpio-keys";
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&lid_switch>;
> +
> +		switch-lid {
> +			label =3D "Lid";
> +			gpios =3D <&gpio0 RK_PD2 GPIO_ACTIVE_LOW>;
> +			linux,input-type =3D <EV_SW>;
> +			linux,code =3D <SW_LID>;
> +			debounce-interval =3D <20>;
> +			wakeup-source;
> +			wakeup-event-action =3D <EV_ACT_DEASSERTED>;
> +		};
> +	};
> +
> +	hdmi0-con {
> +		compatible =3D "hdmi-connector";
> +		hdmi-pwr-supply =3D <&vcc5v0_hdmi0>;
> +		type =3D "a";
> +
> +		port {
> +			hdmi0_con_in: endpoint {
> +				remote-endpoint =3D <&hdmi0_out_con>;
> +			};
> +		};
> +	};
> +
> +	/* VBUS of the internal USB camera on USB host 0 */

again not providing additional information - you get the idea,
so I'll not comment on the rest :-)

Rest of the dts looks ok.


Heiko



