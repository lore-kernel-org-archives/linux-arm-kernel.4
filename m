Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65376606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tebjLQ+Q;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SOCHI8LN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=77qCDvzQ4+32n4FI+YA66PMAUhT7x2dkE14Vh1MozsI=; b=tebjLQ+QibB9oM
	npNWjisWkjA8pvWtssoQyPvymHAo7iIanKjSUYRAGTl0+HZb1VvxzbNBlQc2A3Yk5VFOzUPwVD4zS
	mtH4rl1KfGJftIvaUJlqlvfA+w6Uxtcw8blX8WxLhnZRS5RP5UqtpTkuYkgQKYnIyLvPj5Wz2aSon
	B0w7g2kY4NR2lCDTgl+Yuk+SvuuwpSUEuPFe4Rkm2HZXBmIpAZMhI18znICUsjVfB2MKiCMKbDeE5
	JG1nWzc0SKe80JVZDybV9ZsVdVYwyXNdkvUqxyhrGhAt5F5dHQwJff7YPiYZ2jU3WBV01iplwvEVm
	FalwOWBloCdD8KC23E9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9D8-0000000FDMA-3H2R;
	Thu, 03 Dec 2026 15:59:06 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9D5-0000000FDLb-3eV2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:59:05 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E24AE1477;
	Thu,  3 Dec 2026 07:58:59 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 86F693F99C;
	Thu,  3 Dec 2026 07:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796313542; bh=YK1wS9tQaVF2cAVCPoDryvY5pGg+7J24l3plDfQXV1I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SOCHI8LNyIyMDAX9gF9sJhmonvFJf8mU7VsKROo9Hq2M1Ufafnw9AexDDj8c09BxP
	 AiIZTmZGRnl065RUp5AP5jWWWRYSXfmNGNAqqqyBiYRrh6Pcwe97PxuVB/cbN5l40M
	 stdm0C+in+mEJWnb0sT7PUtRmISvaoGcYV0Ogbw0=
Message-ID: <143a6606-266c-4778-ae21-4289054d2e40@arm.com>
Date: Thu, 3 Dec 2026 16:58:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
To: wens@kernel.org, Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 jernej.skrabec@gmail.com, samuel@sholland.org,
 Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>,
 Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>,
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>,
 Lukas Schmid <lukas.schmid@netcube.li>,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 Norman Herms <dockseed@proton.me>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
 <20261126-a733-cubie-a7s-dt-v6-5@gmail.com>
 <CAGb2v667t-rGNaJJP5vS=EPryjOQ08nJ+XWpu3jjsODv+p26Eg@mail.gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <CAGb2v667t-rGNaJJP5vS=EPryjOQ08nJ+XWpu3jjsODv+p26Eg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_075903_989307_264CC3B6 
X-CRM114-Status: GOOD (  29.08  )
X-Spam-Score: -4.4 (----)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

thanks for devoting some of your precious time on this!

On 12/3/26 16:30, Chen-Yu Tsai wrote:
> On Fri, Nov 27, 2026 at 5:36 AM Enzo Adriano
> <enzo.adriano.code@gmail.com> wrote:
>>
>> From: Andre Przywara <andre.przywara@arm.com>
>>
>> The Radxa Cubie A7A is a single board computer using the Allwinner A733
>> SoC. It features:
>>    - Allwinner A733 SoC (6*Arm Cortex-A55 + 2*Arm Cortex-A76)
>>    - Imagination BXM-4-64 MC1 GPU and 3 TOPS NPU
>>    - 2-16 GiB LPDDR5 DRAM
>>    - AXP318W PMIC
>>    - eMMC and UFS socket
>>    - single lane PCIe 3.0 via FPC connector
>>    - microSD card slot
>>    - bootable SPI NOR flash
>>    - HDMI 2.0 and MIPI-DSI connector
>>    - MIPI-CSI camera connector
>>    - GBit Ethernet socket, with optional POE support
>>    - unknown Bluetooth and WiFi
>>    - USB-C 2.0 OTG port (also primary power supply)
>>    - USB-A 3.1 host port
>>    - 3* USB-A 2.0 host ports (via hub)
>>    - 40 pin GPIO connector
>>
>> Add initial support for the peripherals we have DT bindings for so far,
>> including UART, PMIC, SD card, some EEPROM and an external RTC chip.
>> The PMIC rails assignment has been determined by the schematic.
>>
>> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
>> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
>> ---
>> Changes since the DT series v5:
>> - Add Andre's posted Cubie A7A board patch. It now gets its R-I2C1
>>    pin group from the common DTSI. The board DTS is identical to the
>>    posted version. The Makefile context includes the A7Z entry.
>>
>> Link: https://lore.kernel.org/r/20261126172253.1097838-3-andre.przywara@arm.com
>>
>>   arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>>   .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 385 ++++++++++++++++++
>>   2 files changed, 386 insertions(+)
>>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
>>
>> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
>> index 62fab1d727d0..cdeb966031ee 100644
>> --- a/arch/arm64/boot/dts/allwinner/Makefile
>> +++ b/arch/arm64/boot/dts/allwinner/Makefile
>> @@ -69,5 +69,6 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-a527-cubie-a5e.dtb
>>   dtb-$(CONFIG_ARCH_SUNXI) += sun55i-h728-x96qpro+.dtb
>>   dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-avaota-a1.dtb
>>   dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-orangepi-4a.dtb
>> +dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-cubie-a7a.dtb
>>   dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-cubie-a7s.dtb
>>   dtb-$(CONFIG_ARCH_SUNXI) += sun60i-a733-cubie-a7z.dtb
>> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
>> new file mode 100644
>> index 000000000000..9017cadf6c6a
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
>> @@ -0,0 +1,385 @@
>> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
>> +/*
>> + * Copyright (c) 2026 Arm Ltd.
>> + */
>> +
>> +/dts-v1/;
>> +
>> +#include "sun60i-a733.dtsi"
>> +
>> +#include <dt-bindings/gpio/gpio.h>
>> +#include <dt-bindings/leds/common.h>
>> +
>> +/ {
>> +       model = "Radxa Cubie A7A";
>> +       compatible = "radxa,cubie-a7a", "allwinner,sun60i-a733";
>> +
>> +       aliases {
>> +               serial0 = &uart0;
>> +       };
>> +
>> +       chosen {
>> +               stdout-path = "serial0:115200n8";
>> +       };
>> +
>> +       leds {
>> +               compatible = "gpio-leds";
>> +
>> +               power-led {
>> +                       function = LED_FUNCTION_POWER;
>> +                       color = <LED_COLOR_ID_GREEN>;
>> +                       /*
>> +                        * The LED is connected between VCC and GND, so it
>> +                        * turns on as soon as the board gets power. But a
>> +                        * transistor allows to pull down the anode to GND,
>> +                        * so the LED can be turned off.
>> +                        */
>> +                       gpios = <&pio 9 26 GPIO_ACTIVE_LOW>; /* PJ26 */
>> +                       default-state = "on";
>> +               };
>> +
>> +               status-led {
>> +                       function = LED_FUNCTION_STATUS;
>> +                       color = <LED_COLOR_ID_BLUE>;
>> +                       gpios = <&pio 9 27 GPIO_ACTIVE_HIGH>; /* PJ27 */
>> +               };
>> +       };
>> +
>> +       osc32k: osc32k-clk {
> 
> Name needs to be changed to match the current expected pattern, and
> then the node moved accordingly.

Sure, Enzo did this already (at least the rename).

> 
>> +               compatible = "fixed-clock";
>> +               #clock-cells = <0>;
>> +               clock-frequency = <32768>;
>> +       };
>> +
>> +       /* discrete SY8089A DC/DC step-down regulator */
>> +       reg_vcc2v4: regulator-2v4 {
>> +               compatible = "regulator-fixed";
>> +               regulator-name = "ldo-input";
>> +               regulator-min-microvolt = <2400000>;
>> +               regulator-max-microvolt = <2400000>;
>> +               regulator-always-on;
> 
> regulator-always-on on an uncontrollable fixed regulator can be dropped.
> 
>> +               vin-supply = <&reg_vcc5v>;
>> +       };
>> +
>> +       /* board wide 5V supply from the USB-C connector */
>> +       reg_vcc5v: regulator-5v {
>> +               compatible = "regulator-fixed";
>> +               regulator-name = "vcc-5v";
>> +               regulator-min-microvolt = <5000000>;
>> +               regulator-max-microvolt = <5000000>;
>> +               regulator-always-on;
> 
> Same here.
> 
> [...]
> 
>> +&mmc0 {
>> +       bus-width = <4>;
>> +       cap-sd-highspeed;
>> +       cap-mmc-highspeed;
>> +       cap-sdio-irq;
> 
> No SDIO.
> 
>> +       cd-gpios = <&pio 5 6 GPIO_ACTIVE_LOW>;   /* PF6 */
>> +       disable-wp;
>> +       vmmc-supply = <&reg_swout2>;
>> +       status = "okay";
>> +};
>> +
>> +&hosc {
>> +       clock-frequency = <26000000>;
>> +};
> 
> References by label should be ordered by the label name. So this goes above
> &i2c0.

Ah yes, this got renamed, and I missed moving it.

>> +
>> +&pio {
>> +       vcc-pb-supply = <&reg_swout2>;  // via VCC-IO
> 
> Use C style (/* ... */) comments.
> 
>> +       vcc-pc-supply = <&reg_cldo5>;
>> +       vcc-pd-supply = <&reg_swout1>;
>> +       vcc-pe-supply = <&reg_bldo1>;
>> +       vcc-pf-supply = <&reg_swout2>;  // via VCC-IO
> 
> Same here.
> 
>> +       vcc-pg-supply = <&reg_aldo1>;
>> +       vcc-ph-supply = <&reg_swout2>;  // via VCC-IO
> 
> And here.

Ack.

> 
>> +       vcc-pj-supply = <&reg_swout1>;
>> +       vcc-pk-supply = <&reg_aldo1>;
>> +};
>> +
>> +&r_i2c0 {
>> +       pinctrl-names = "default";
>> +       pinctrl-0 = <&r_i2c0_pl_pins>;
>> +       status = "okay";
>> +
>> +       axp318w: pmic@36 {
>> +               compatible = "x-powers,axp318w";
>> +               reg = <0x36>;
> 
>> +               interrupt-parent = <&nmi_intc>;
>> +               interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
> 
> Use interrupts-extended.

Will do.

> 
>> +               interrupt-controller;
>> +               #interrupt-cells = <1>;
>> +
> 
> Drop the empty line.

Oh yeah, copy & pasted ...

> 
>> +               aldo156in-supply = <&reg_vcc5v>;
>> +               aldo234in-supply = <&reg_aldo1>;
>> +               bldoin-supply = <&reg_vcc2v4>;
>> +               cldoin-supply = <&reg_vcc2v4>;
>> +               dldoin-supply = <&reg_vcc5v>;
>> +               eldoin-supply = <&reg_dcdc9>;
>> +               ips-supply = <&reg_vcc5v>;
>> +               vin19-supply = <&reg_vcc5v>;
>> +               vin23-supply = <&reg_vcc5v>;
>> +               vin45-supply = <&reg_vcc5v>;
>> +               vin678-supply = <&reg_vcc5v>;
>> +
>> +               regulators {
>> +                       reg_dcdc1: dcdc1 {
>> +                               /* VCC3V3 on GPIO connector and power LED */
>> +                               regulator-name = "vcc-wifi-hub-pci-gpio-led";
>> +                               regulator-min-microvolt = <3300000>;
>> +                               regulator-max-microvolt = <3300000>;
>> +                               regulator-always-on;
>> +                       };
>> +
>> +                       reg_dcdc2: dcdc2 {
>> +                               regulator-name = "vdd-sys-dram-ve-combo";
>> +                               regulator-min-microvolt = <800000>;
>> +                               regulator-max-microvolt = <800000>;
>> +                               regulator-always-on;
>> +                       };
> 
> Child nodes should be in alphabetical order when there are no addresses
> involved. I know we didn't do this in the past, but the coding style
> says so. So please fix the order of all the regulator nodes.

Uh, OK.

> [...]
> 
>> +                       reg_swout2: swout2 {
>> +                               /* SoC VCC-IO and USB 3.3V supply #2 */
>> +                               regulator-name = "vcc-io-sd-emmc-ph-usb";
> 
> [...]
> 
>> +&r_i2c1 {
>> +       pinctrl-names = "default";
>> +       pinctrl-0 = <&r_i2c1_pl_pins>;
>> +       status = "okay";
>> +
>> +       rtc@51 {
>> +               compatible = "haoyu,hym8563";
>> +               reg = <0x51>;
>> +               #clock-cells = <0>;
>> +               interrupt-parent = <&r_pio>;
>> +               interrupts = <0 3 IRQ_TYPE_EDGE_FALLING>;       /* PL3 */
> 
> Should be IRQ_TYPE_LEVEL_LOW. And please switch to interrupts-extended.

Ah, good point. There are examples with both trigger types in the tree, 
and I just copied from the wrong one. I just checked the datasheet, the 
description in there reads like level triggered indeed (write-to-clear).

Thanks,
Andre

