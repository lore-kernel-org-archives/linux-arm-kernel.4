Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033A7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 02:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iNAV4Wt3;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YDuQAbKI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c2byCLn/9vZ6Zt6FGyZe59EPI3jrLPR5/XM4ZI1WQyk=; b=iNAV4Wt3u/+AuO
	pkehXatpvRQTEN/O4ogWXzaj5YDVaNJZBYLeafGqEBwvg5WZ2IxbilPOhaDg6gWFXuQuAN6zVacHe
	+akdUpI4u+v9NFM53qd1Alg4WuZ1/pWbxlLJ2Iljx4IvUjHWZuPvajLaLU6dnv2Ny0vf6YxAa7D3R
	tPcqoCIun5ILVfqvTd89ETT+m3ttAMRPbdFVLnw+Q7tWs1SrKLVMN+s5pedgPeRHF1TKiLupxxRgQ
	7SHqeaNRnOeEofZwshyXv18CyzeKcGUrgI4MQdWTP+xQ7MpkQSyTqlz+452oKeopQ5zoN8s/zzCZF
	HQSqe2V7VhFmS+HVbMoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeQK-0000000C51T-3xZR;
	Wed, 16 Dec 2026 02:07:20 +0000
Received: from mail-m128188.netease.com ([103.209.128.188])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeQG-0000000C4yz-330a;
	Wed, 16 Dec 2026 02:07:19 +0000
Received: from [172.16.12.74] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71138bd93;
	Wed, 16 Dec 2026 10:07:12 +0800 (GMT+08:00)
Message-ID: <bb0ff50b-f06e-4143-a072-62819cc2bc72@rock-chips.com>
Date: Wed, 16 Dec 2026 10:07:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
To: Conor Dooley <conor@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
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
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-2-damon.ding@rock-chips.com>
 <20261207-reenter-headwear-dfdcc44f6ab3@spud>
 <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
 <20261208-friction-crabbing-cd2dc56b2358@spud>
 <ee472afd-265c-4bce-993b-422949a8d34b@rock-chips.com>
 <20261215-tycoon-object-35a3ee149be4@spud>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261215-tycoon-object-35a3ee149be4@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27c9a88b703a8kunm5f812758479a18
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQx1CHlZKSU4dSEpKQ0
	9KGEhWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=YDuQAbKIpDxqurKTtc2uX9Y5+z6lfvBNXnEwHPIgc+4YB0qZTVlU/JWmjvkcQOa8mihYCVmmlgLuRWKhxUCF1BKjbNQIlZt4dIVvluc0pfell7DYrDBmJY+lVXgsf6zDfwEm/p3a7adjPAUzBo5DZL2Y8pMAJAN/yz6hsAJMv04=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=c2byCLn/9vZ6Zt6FGyZe59EPI3jrLPR5/XM4ZI1WQyk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_180717_013084_E593A86A 
X-CRM114-Status: GOOD (  27.22  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conor,

On 12/16/2026 1:39 AM, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 11:37:12AM +0800, Damon Ding wrote:
>>
>> On 12/9/2026 3:42 AM, Conor Dooley wrote:
>>> On Tue, Dec 08, 2026 at 02:54:37PM +0800, Damon Ding wrote:
>>>
>>>>>> +
>>>>>> +  interrupts:
>>>>>> +    maxItems: 1
>>>>>> +    description: Used by the individual functions to signal events.
>>>>>> +
>>>>>> +  "#address-cells":
>>>>>> +    const: 0
>>>>>> +
>>>>>> +  "#size-cells":
>>>>>> +    const: 0
>>>>>> +
>>>>>> +  pwm:
>>>>>> +    type: object
>>>>>> +    allOf:
>>>>>> +      - $ref: /schemas/pwm/pwm.yaml#
>>>>>> +    additionalProperties: false
>>>>>> +    description: PWM generation function.
>>>>>> +
>>>>>> +    properties:
>>>>>> +      compatible:
>>>>>> +        const: rockchip,rk3576-pwm-output
>>>>>> +
>>>>>> +      "#pwm-cells":
>>>>>> +        const: 3
>>>>>> +
>>>>>> +    required:
>>>>>> +      - compatible
>>>>>> +      - "#pwm-cells"
>>>>>
>>>>> Why is this not just part of the parent node?
>>>>> There's no conflict of resources, it looks like a convince to probe a
>>>>> driver rather than some actual property of the hardware.
>>>>>
>>>>>> +  capture:
>>>>>> +    type: object
>>>>>> +    additionalProperties: false
>>>>>> +    description: PWM capture function, exposed through the counter framework.
>>>>>> +
>>>>>> +    properties:
>>>>>> +      compatible:
>>>>>> +        const: rockchip,rk3576-pwm-capture
>>>>>> +
>>>>>> +    required:
>>>>>> +      - compatible
>>>>>
>>>>> Same here, no properties at all so this looks like it exists just to
>>>>> probe a driver conveniently.
>>>>>
>>>>> Why can't you drop the child nodes entirely and do your pwm v
>>>>> tach/counter decision based on whether or not there is a #pwm-cells
>>>>> property in the node?
>>>>
>>>> Agreed. Will follow your suggestion in v7.
>>>>
>>>> I think the boards can use /delete-property/ to make that choice, since
>>>> there are only two functions now.
>>>>
>>>> For the future: when we add more functions (say an A/B phase counter or
>>>> IR transmit), would a "rockchip,pwm-mode" property selecting the
>>>> function be acceptable, similar to "atmel,usart-mode" in
>>>> drivers/mfd/at91-usart.c and "atmel,flexcom-mode" in
>>>> drivers/mfd/atmel-flexcom.c, where the MFD core probes the matching
>>>> function driver based on the mode?
>>>
>>> It's going to be hard to add this after the fact though, because what is
>>> the default that no property represents? The current binding brings in
>>> two modes - counter and PWM.
>>>
>>> This kind of thing is why we like having bindings complete from their
>>> addition, even if the drivers don't make use of the features.
>>>
>>> A/B phase counter sounds more like a counter mode than a PWM mode. IR
>>> transmit on the other hand does seem like a PWM-ish thing, but how does
>>> it actually work? Seems like something that would require more
>>> properties than just a mode in order to use properly, like a carrier
>>> frequency or similar?
>>
>> Let me list all PWMv4 IP functions, all mutually exclusive. This series
>> only implements the first two:
>>
>> 1. PWM TX: standard PWM output
>> 2. Capture: measure pulse durations on input
>> 3. Frequency meter/Counter: measure input signal frequency or count
>> input edges
>> 4. A/B phase counter: quadrature encoder, motor control
>> 5. IR TX: infrared transmit
>> 6. IR RX: infrared receive
>>
>> #pwm-cells is fine for PWM TX vs capture. But 3/4 all fit the counter
>> subsystem and are mutually exclusive with capture; a generic counter
>> mode would still need extra properties to differentiate them. IR RX
>> works with the standard `linux,rc-map-name`, while IR TX has no matching
>> standard binding.
>>
>> So I'm wondering whether a dedicated `rockchip,pwm-mode` property to
>> select the mode up front would be a better fit.
> 
> Oh god, I let this get away from me - sorry.
> 
> I think doing something about this up front is the right idea, yeah.
> foo,pwm-mode doesn't seem all that far from having different
> compatibles, but we much prefer things to be done that way.
> 
> Having a mode for pwm itself feels redundant, so maybe you have
> 
> foo,pwm-mode:
>    type: string
>    enum:
>      - pwm
>      - bla
>      - blah
>      - blagh
>    default: pwm
> or just made it mutually exclusive with pwm-cells (in which case my OCD
> objects cos foo,pwm-mode then can't do the thing it is named after!)
> 

Thanks for the feedback. I think the design of the new v9 series [0]
ended up aligning well with your suggestion: a single node per channel
with "rockchip,pwm-mode" selecting the function, defaulting to pwm. I'd
really appreciate any further comments.

Best regards,
Damon

[0] 
https://lore.kernel.org/all/20261215121235.3176738-2-damon.ding@rock-chips.com/


