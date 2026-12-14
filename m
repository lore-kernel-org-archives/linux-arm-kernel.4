Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01162606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SzRjTPLw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HIWv+KMD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HfAh6B1pUcsVCCQF1n9QKSO+IJJOslDfSdEt0v1gEXE=; b=SzRjTPLwc6cpN8
	erB9Zub9wphXHCANlD0Rv+LysO+JhNjz8Y8DeSXljq83r6wzsWk2MTGlrGuzFMDSRmQadWRl1WtkU
	nod68y+Tpe32OkdHOc9FgyCKvJQ5fcpolmioaxgqzWHCo7Dwk1E4sGnw8/M/0/KN+qw7P/vVrrlj9
	pqbjCr85N38Z7ztfwZ0Ys+YZ0PBY98oJ2WjH95/DJA7Z99zvgH6k86xY+bL4GjESJhyGzdDHi+4ex
	v6d3SYiVK/gkOS3gLIDRq0yGa6v0lJ8aMJLa0MDuixrG0zZ7CnSsJ13G/zBedbphQGUpy9t9IBpu3
	Iuxoshzz5Iuswp/3Wj1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFLn-000000098Ym-1TmJ;
	Mon, 14 Dec 2026 23:21:01 +0000
Received: from omta34.uswest2.a.cloudfilter.net ([35.89.44.33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFLl-000000098Y8-1V2z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:20:58 +0000
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id d6awx3DKSAR1idFLjxS6gA; Mon, 14 Dec 2026 23:20:56 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dFLix3liol0cZdFLjxFhKT; Mon, 14 Dec 2026 23:20:55 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b2079d7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=RF00TdSWAAAA:8
 a=L5lHME5hfE_9kbBKKf4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=_nx8FpPT0le-2JWwMI5O:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=HfAh6B1pUcsVCCQF1n9QKSO+IJJOslDfSdEt0v1gEXE=; b=HIWv+KMDqWlf
	fQUduJHhJfZIMWWSiiOGU5+APj1sSwjESbC55INU1CuHtdg8ACnz8z2LWbbZ+Fyw1owGgYB+KWUBI
	Z9kcFDnd9mRHLUNFtDMwWAb2LlToKszIU5QFPvk4QcXTFxc8bsOXcLTt5Uc++xANilkP3UgbNrpm2
	Tw99xv9xrC3vXoKMWbOaaNn/ZjZ04ncsSNORkKImtqrDa2bK3IXO6066Cj6BP/81zYPmb0CHm4kuk
	xoI12lEHnxecdFzvmWTn+b9rCD7tXZusjt2aRyhXFQMU5afu+4/kgLWOxLZOOCvtNwj3tqd4zMYoS
	sAC46ftM9cxAZKcPcgS/aQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36204)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdFLg-000000016l4-2zaf;
	Tue, 15 Dec 2026 04:50:52 +0530
Message-ID: <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
Date: Mon, 14 Dec 2026 15:20:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
To: Stefan Wahren <wahrenst@gmx.net>,
 Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>,
 Phil Elwell <phil@raspberrypi.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
 Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com,
 Jonathan Bell <jonathan@raspberrypi.com>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdFLg-000000016l4-2zaf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:36204
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 5
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFPAEEgFNH+YqJ2vD45ujyuywbUVmSEd5XBuoQNyVFON0xol1yJovqsmiFmtQZrRAveH+pKJXFO7fMSd9UMfLYM4A1GxJvec/UQJEDem4h6eBGyXZdST
 FH4gRB0a7ET8AggQA4FNy9LqnkU24o0/McKFrw8oknlfAXT9fcEQbYAdwU2o0c3MkeaH0n/zzRClVQNisz8vc7jINQXsT80Qxpv7M84mkPaWUASNE7YW0p+n
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_152057_444414_4FC6DFBB 
X-CRM114-Status: GOOD (  20.39  )
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 11:26, Stefan Wahren wrote:
> Hi,
> 
> Am 14.12.26 um 19:23 schrieb Guenter Roeck:
>> On 12/14/26 10:13, Stefan Wahren wrote:
>>> Hi Cheng-Yang,
>>>
>>> Am 14.12.26 um 09:28 schrieb Cheng-Yang Chou:
>>>> Hi Stefan,
>>>>
>>>> On Sun, Dec 13, 2026 at 09:16:59PM +0100, Stefan Wahren wrote:
>>>> [...]
>>>>>> +++ b/Documentation/hwmon/rp1-adc.rst
>>>>>> @@ -0,0 +1,35 @@
>>>>>> +.. SPDX-License-Identifier: GPL-2.0
>>>>>> +
>>>>>> +Kernel driver rp1-adc
>>>>>> +=====================
>>>>>> +
>>>>>> +Supported chips:
>>>>>> +
>>>>>> +  * Raspberry Pi RP1 (on the Raspberry Pi 5)
>>>>>> +
>>>>>> +    Prefix: 'rp1_adc'
>>>>>> +
>>>>>> +    Datasheet: https://datasheets.raspberrypi.com/rp1/rp1-peripherals.pdf
>>>>>> +
>>>>>> +Authors:
>>>>>> +
>>>>>> +  - Phil Elwell <phil@raspberrypi.com>
>>>>>> +  - Stanimir Varbanov <svarbanov@suse.de>
>>>>>> +
>>>>>> +Description
>>>>>> +-----------
>>>>>> +
>>>>>> +The RP1 I/O controller contains a successive-approximation ADC with 12-bit
>>>>>> +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs and an
>>>>>> +internal temperature sensor. Each reading starts a single conversion, scaled
>>>>>> +by the voltage of the vref supply.
>>>>>> +
>>>>>> +Sysfs entries
>>>>>> +-------------
>>>>>> +
>>>>>> +======================= ======================================================
>>>>>> +in[0-3]_input        Voltage of ADC input ain0 to ain3 in millivolts
>>>>>> +in[0-3]_label        "ain0" to "ain3"
>>>>> It would be nice to document somewhere if and to which signal ain0 ... 3 is
>>>>> connected on a Raspberry Pi 5.
>>>> Well, i couldn't find this in any public document. On my rpi5, ain0 and
>>>> ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
>>>> as if they were not connected.
>>>>
>>>> Phil, or other rpi folks, do you know what ain0 and ain1 are connected
>>>> to? If that can be shared, i will add it to doc, thanks.
>>> please slow down before sending a new series, I don't think the new series has a chance to hit v7.5. We should give them a realistic amount of time to answer.
>>>
>>> Since ain2 and ain3 are not connected, I think this driver should be an IIO ADC driver and we should map the really wired channels in the board device tree:
>>>
>>>      iio-hwmon {
>>>          compatible = "iio-hwmon";
>>>          io-channels = <&rp1_adc 0>, ...
>>>      };
>>>
>>> AFAIU a hwmon driver should know about the function of its channels. This doesn't seem to be the case here. This also refers to this older discussion [1].
>>>
>>
>> Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
>> has no clue what its sensor pins are connected to. The question is
>> if a chip is typically used for hardware monitoring, not what
>> specifically it is connected to.
>>
>> There may be reasons for making this an iio driver if it is known
>> that the ADC inputs are (or may be) not associated with hardware
>> monitoring, but your argument, without context, is just bogus, sorry.
> Okay, I'm sorry for the confusion; I misunderstood. From my understanding the chip is used for hardware monitoring and the 4 analog channels are not general purpose.
> 
> But shouldn't the driver avoid exposing unconnected ADC channels?
> 
> I'm not aware, how to achieve this without io-channels.
> 

I hwmon drivers it is usually done with per-channel sub-nodes which
would be disabled or not provided in devicetree if a channel is disabled
(and could provide a label if the use is known for a given hardware).

Either case, if you prefer drivers to be implemented as iio drivers and
not as hardware monitoring drivers, I'd suggest to feed the driver/patch
into a recent AI model and ask it to provide a list of reasons why this
driver (or any driver, really) should be implemented as IIO driver.
I played with it, just for fun, and found that it is really powerful. It
it will (very likely) provide you with a list of strong sounding arguments.

Thanks,
Guenter


