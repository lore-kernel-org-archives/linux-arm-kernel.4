Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06803606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 02:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NsEj+jfV;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=RXAc7ntG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tx6UKIMdjZAaSZuv4dO5dTfd7KNEI5G7yiqI9jBrYAE=; b=NsEj+jfVE6QsMM
	xSJRFFdnxN+9BtfgMO8iHxLCN+YJykFCj43yRXs7e4PmQ9+oUnzgDDIL3cFVl3hKTUli2GTDZamwX
	fp1HS/O6wFCThHzcRgICXNr6jupPuPTdyM+pmn7OyjxaEvGoyIpe6oHMKh9h0OhkekfEow8udMuiU
	slyLE7jTeykj+XedX2XezDX5JAHUNdTK0JRG//XPNc1cP6HyjzLR5SZKzHQtXKr5RNrxJYEsDRRxH
	6jawiVgcUXSvqkEWyADgAv1g6ktWTzKNveiTq2mKsVvq5Hla5fgGfZDgMpmo63Z231Czsj24zulUj
	RX8wUQ3slrMsart4BPng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbq4u-0000000H4vC-1pYl;
	Fri, 11 Dec 2026 02:09:44 +0000
Received: from mail-m128137.netease.com ([103.209.128.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbq4q-0000000H4ug-0jLs;
	Fri, 11 Dec 2026 02:09:42 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7085d69c5;
	Fri, 11 Dec 2026 10:09:34 +0800 (GMT+08:00)
Message-ID: <7c980f0a-a50d-4b4c-bc51-352c02e234f5@rock-chips.com>
Date: Fri, 11 Dec 2026 10:09:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v7 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
To: Rob Herring <robh@kernel.org>
Cc: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Amin Gattout <amin.gattout@gmail.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Michael Riesch <michael.riesch@collabora.com>,
 Alexey Charkov <alchark@flipper.net>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
 <20261210100131.2726134-2-damon.ding@rock-chips.com>
 <20261211013432.GA1904045-robh@kernel.org>
Content-Language: en-US
In-Reply-To: <20261211013432.GA1904045-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa262dce9d403a8kunmfe1468ea193152
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGB1LVkoaGUoaSk9KGUhOQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=RXAc7ntGzywTf/hZPTIM5ePAzxRTD646r/HJGRaWz90X51swNQY/AyBsUeZz0yllU8ENOqOvB2cmTmstSmyQXh/gs9lwlCkAhAZdjToq3AjdHCHmYm/jAUtcWQXW4OSDFiuV4VMV4IBJjI5x8WZm02jtNJ6kwKXrJ1go+7f3EGo=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Tx6UKIMdjZAaSZuv4dO5dTfd7KNEI5G7yiqI9jBrYAE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_180940_809856_75F3CEDC 
X-CRM114-Status: GOOD (  27.41  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

On 12/11/2026 9:34 AM, Rob Herring wrote:
> On Thu, Dec 10, 2026 at 06:01:27PM +0800, Damon Ding wrote:
>> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
>> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
>> several new features, and consequently differs in its bindings.
>>
>> The PWMv4 hardware is a multi-function block: PWM generation, capture
>> and other functions share the same register range, clocks and
>> interrupt. Model the shared resources in the controller node; only one
>> function may be active per channel at a time, selected by the
>> "rockchip,pwm-mode" property.
>>
>> The controller can use the "pwm", "osc" or "rc" clock as its working
>> clock. And the interrupt is used to signal events of the individual
>> functions, such as the end of a capture.
>>
>> Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
>> takes over maintainership of the existing pwm-rockchip driver and its
>> binding.
>>
>> Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>
>> ---
>>
>> Changes in v6:
>> - Model the PWMv4 block as a multi-function controller node with
>>    function child nodes instead of a single PWM controller node.
>> - Add child bindings for the PWM generation and capture functions.
>> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
>>    "ROCKCHIP PWM".
>> - Describe the clocks as controller working clocks, and select the
>>    source statically via "rockchip,clk-src".
>> - Drop the Reviewed-by tags, as the binding was substantially reworked.
>>
>> Changes in v7:
>> - Drop the function child nodes and add "rockchip,pwm-mode" to select
>>    the channel function out of the six hardware functions (default PWM
>>    generation). "#pwm-cells" is tied to the PWM mode in the schema.
>> - Drop the now unnecessary #address-cells and #size-cells properties.
>>    (Sashiko)
>> - Describe the hardware only and reference pinctrl-consumer.yaml, as
>>    the channel node carries the pinctrl of the active function.
>>    (Sashiko)
>> - Move rockchip,clk-src after the standard properties. (Sashiko)
>> - Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
>>    remaining files to it together with the patches introducing them.
>>    (Sashiko)
>> - Drop Nicolas from the maintainers of the new binding and the
>>    MAINTAINERS entry; he is welcome to be added back if he wants to
>>    continue maintaining Rockchip PWM.
>> ---
>>   .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 147 ++++++++++++++++++
>>   MAINTAINERS                                   |  10 ++
>>   2 files changed, 157 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>>
>> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>> new file mode 100644
>> index 000000000000..f972927eabfd
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
>> @@ -0,0 +1,147 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Rockchip PWMv4 controller
>> +
>> +maintainers:
>> +  - Damon Ding <damon.ding@rock-chips.com>
>> +
>> +description: |
>> +  The Rockchip PWMv4 controller is a multi-function hardware block found on
>> +  several Rockchip SoCs, such as the RK3576. It supports generating PWM
>> +  signals, capturing PWM signals and several other functions that share the
>> +  same register range, clocks and interrupt.
>> +
>> +  The node describes the shared resources of a single channel. Only one
>> +  function may be enabled per channel at a time. The function is selected
>> +  with the "rockchip,pwm-mode" property, which defaults to PWM generation.
>> +
>> +  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
>> +  The interrupt is used to signal events of the individual functions, such
>> +  as the end of a capture.
>> +
>> +properties:
>> +  compatible:
>> +    const: rockchip,rk3576-pwm
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    items:
>> +      - description: Working clock of the controller, from a configurable PLL.
>> +      - description: APB bus clock used for register accesses.
>> +      - description: 24 MHz crystal oscillator clock, fixed alternative source.
>> +      - description: 400 kHz RC oscillator clock, fixed alternative source.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: pwm
>> +      - const: pclk
>> +      - const: osc
>> +      - const: rc
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +    description: Used by the individual functions to signal events.
>> +
>> +  "#pwm-cells":
>> +    const: 3
>> +    description:
>> +      Makes the channel a PWM provider for consumers to reference. It is
>> +      required when the channel generates PWM output and must not be
>> +      present for any other function.
>> +
>> +  rockchip,clk-src:
>> +    description: |
>> +      Select the clock source of the PWM controller. The "pwm" clock comes
>> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
>> +      RC oscillator.
>> +    $ref: /schemas/types.yaml#/definitions/string
>> +    enum: [pwm, osc, rc]
>> +    default: pwm
>> +
>> +  rockchip,pwm-mode:
>> +    description: |
>> +      Select the function of the channel:
>> +      - "pwm": PWM signal generation (default)
>> +      - "capture": measure the durations of high/low levels of an input signal
>> +      - "freq-meter": measure the frequency of an input signal
>> +      - "ab-counter": count edges of A/B phase signals
>> +      - "ir-tx": infrared transmit
>> +      - "ir-rx": infrared receive
>> +    $ref: /schemas/types.yaml#/definitions/string
>> +    enum: [pwm, capture, freq-meter, ab-counter, ir-tx, ir-rx]
>> +    default: pwm
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - interrupts
>> +
>> +allOf:
>> +  - $ref: /schemas/pinctrl/pinctrl-consumer.yaml#
>> +  - if:
>> +      allOf:
>> +        - required: [rockchip,pwm-mode]
>> +        - properties:
>> +            rockchip,pwm-mode:
>> +              enum: [capture, freq-meter, ab-counter, ir-tx, ir-rx]
>> +    then:
>> +      not:
>> +        required: ["#pwm-cells"]
> 
> That's the default, so completely unnecessary. You just need:
> 
> if:
>    properties:
>      rockchip,pwm-mode:
>        const: pwm
> then:
>    required: ["#pwm-cell"]
> 
> The if is true also when the property is not present which you want
> here.
> 

Thanks for the review. Will update as suggested in the next version.

> 
>> +    else:
>> +      required:
>> +        - "#pwm-cells"
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/interrupt-controller/irq.h>
>> +
>> +    soc {
>> +        #address-cells = <2>;
>> +        #size-cells = <2>;
>> +
>> +        pwm@2add0000 {
>> +            compatible = "rockchip,rk3576-pwm";
>> +            reg = <0x0 0x2add0000 0x0 0x1000>;
>> +            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
>> +                     <&cru CLK_RC_PWM1>;
>> +            clock-names = "pwm", "pclk", "osc", "rc";
>> +            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
>> +            #pwm-cells = <3>;
>> +            pinctrl-names = "default";
>> +            pinctrl-0 = <&pwm1m0_ch0>;
>> +        };
>> +    };
>> +
>> +  - |
>> +    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/interrupt-controller/irq.h>
>> +
>> +    soc {
>> +        #address-cells = <2>;
>> +        #size-cells = <2>;
>> +
>> +        pwm@2add0000 {
>> +            compatible = "rockchip,rk3576-pwm";
>> +            reg = <0x0 0x2add0000 0x0 0x1000>;
>> +            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
>> +                     <&cru CLK_RC_PWM1>;
>> +            clock-names = "pwm", "pclk", "osc", "rc";
>> +            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
>> +            rockchip,pwm-mode = "capture";
>> +            pinctrl-names = "default";
>> +            pinctrl-0 = <&pwm1m0_ch0>;
>> +        };
>> +    };
> 
> Just one example please.
>

I'll keep the first example, as the most common use case is standard
PWM. Also reorder pinctrl-0 before pinctrl-names as Sashiko reported.

Best regards,
Damon

