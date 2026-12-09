Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5E0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1/WvEswH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKaKqbIi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=; b=1/WvEswHWY6ptT
	w827kl1OG6iSmsCPSUZnCnGb3c3xKOJC0Jgaoyj/YhUwNnhHvi+ipd2+zRB7cmvSVEIE6QL4QmIyg
	LJB78kkL3mUKOKyc75y11bf7QVvyr6hkjqZCoTIJqJ7BRRZm1g/pyc1ODZhA585/96cAdY4R3WtEE
	+tC39slhe+y60G0tY63K/k23PpWtWS+JLCoM2MJ2zjPJVi+VwqOp5Ajo3WqBQzm9fpBtEIMxXQ3UY
	9lh4QDfO4W5pvNr9gZATIBYSmfa4WB47ULB3v6++YvwiOzhuUJYJzkjDHGw0wDX4xkl0JXokHEY2/
	ZVE9msZ6jX3FsVYgtU4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCEK-0000000B6EE-0r7Y;
	Wed, 09 Dec 2026 07:36:53 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCCP-0000000B5fk-3rp3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:34:54 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-48e3b22e971so296067f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 23:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801688; x=1797406488; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
        b=sKaKqbIiDJvd6MBn/I/k5LEsKds9taekF/nD+VEDvbtorDZxLqYbrjL3GeqWCboeMc
         45nm6j59qzZekyq5VaDlr5ge6hU87j9vU+vNXlpQAB9U4AluZqOvHiwCGjD39iq0hs8r
         YX3gQofgdua9T70Q9c0b7PVB+HzY3diTFxWZpJyIg++tMZsH521oXVmBpVxMrGJbm4Dk
         GSKlr8c/Towyny9g22oqCsHVZ1pNAvzB1yiMhbMCavg7w8OitH56eq4bP8C9eLzmYLla
         CPoD+Wq9wYwjLlJZWjpXvVkwIxcvzKN1cQvCom8zJE50EVDKBZdWMLBf95YDCkwLAgQf
         1aRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801688; x=1797406488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
        b=k407uecSu+2f9F2F+AnCVc5HFCNwf2pIS43hwJ4HePHxn2a9TnwI5O79KfD8DE0w4u
         klp6gooWChrukjfiqwnyvFEWuZ83mlmOXtqWxVc/Z5fQOfCnx4U4H6dNSdjpbNnX9WM+
         LBVCjdzAtMQF7Os0kkGmoKY7LU7jOzMH46Fl4F/0vqUoxKh/ZJG4Ubz625Drc+/FuVST
         I9+DbBb2Skv1LQN9/+hF78xTJV0YDV69lFND1GtFY8IYcZlDXWd/7FsKCYDRE10WqWgV
         yJI3PFtelrQBzIhIbQglZYAM0yHTqhe+gL/ngaDMYWpfdg/CV9kBMoJCjV9RxE4qUDXJ
         4aQQ==
X-Forwarded-Encrypted: i=1; AL+hErFiXDTUqG00C6RDBWic8L08KFLagY+fo/xPWJsHKMjMOKZRhJi6PcNqXkaN5w6gguxdkO6OqhYFnf9J3Ygkaw4L@lists.infradead.org
X-Gm-Message-State: AB4q+uEDKIjv0dnoJCwpLjNn77aa6ith/k1atkZV87P3x6b7mZ5tdHsE
	1gR24t0x2+pqgm33GuO/SbPNlX9Oix6aEuttQiWmaLSuPtCRwueqrsw0
X-Gm-Gg: AZFdTZcoCswSRcJeLC03Gjl9eEQf6IOH1Icm1WKdYzRIHiYr6VB+dHKECvsTmNyDpMu
	4FNscm538xTftzF4Nmx3TCme0A67rEkabfwHtT5W+3JCNe74cEexNHdFWQ5b10z0d/MoWjcNLVw
	Dt8788+0xyNaSwT3XF7cUijEhnObG79wKqKPBavaM69OMSkJ16u2/V9SIml7U2pJusqPo+qgzS/
	8LzzHGaHbReWBy742z07SR1bhurx3Ex/8i3LsayfQVYS1OtmCqGBpUER+PS3lCJAZeWiDVwRLcV
	QAN//vNDJFATtpxvrFLBzCoMHIBtZlIw8t2jNfiM+Y2tBmniWlx9Nbqiw6RZdJ9jLLlldcu9/GI
	XHqqyVcJ1a35F8udfj6Wb5TpFaC5luR6dq0uYqDzCXE0Vl05GfvFwhFeJqO+NzxJ9vhgtxLZTIS
	I4ea0semlsixuUV6ny6sf5qYlHG3vJsRN/z9dAWlJpec0nX7i3Onk8jLFKfQ/YEz+k1DjpUaDOP
	B1rf45XIuOHkoHmqvIcHdZbAlIGAhVPrSwH/sl1v6KQRzYfJcmg04GzHU+vARxzQT081TOSEBfv
	ZAkbXkV6OiZ11O7rt565INLswsty5YzIUqPKung7BOaNv9YIBcMeabJ0oJUYUt6UnsKposnvHAQ
	FyhZ9
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e079db2366mr2928762f8f.37.1796801687636;
        Tue, 08 Dec 2026 23:34:47 -0800 (PST)
Received: from ?IPV6:2a02:e98:40:8091:9582:fff1:9147:f8f5? ([2a02:e98:40:8091:9582:fff1:9147:f8f5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm4623887f8f.37.2026.12.08.23.34.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:34:47 -0800 (PST)
Message-ID: <43d3bc57-3588-41bd-ab96-ce0740269f95@gmail.com>
Date: Wed, 9 Dec 2026 08:34:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] ARM: dts: broadcom: bcm2711: Add DMA to sdhost
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 bcm-kernel-feedback-list@broadcom.com,
 =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvSB2aWEgQjQgUmVsYXk=?=
 <devnull+cleverline1mc.gmail.com@kernel.org>, Mark Brown
 <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Stefan Wahren <wahrenst@gmx.net>, Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
 <20261207181729.768983-1-florian.fainelli@broadcom.com>
Content-Language: cs, en-US
From: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
In-Reply-To: <20261207181729.768983-1-florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233449_987609_EDC2C229 
X-CRM114-Status: GOOD (  14.45  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Florian,

Dne 07.12.2026 v 19:17 Florian Fainelli napsal(a):
> From: Florian Fainelli <f.fainelli@gmail.com>
> 
> On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>
>> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> added the BCM2711 DMA controller but gave sdhost no channel, so a
>> BCM2711 board that enables sdhost runs it in PIO mode:
>>
>>    sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. Falling back to PIO
>>
>> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
>> the same DREQ number.
>>
>> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
>> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
>> transfers are untested.
>>
>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>> ---
> 
> Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
> --
> Florian

The SPI commit message looks okay without the fix. If still possible,
please remove the fixes tag also from this sdhost patch (same reason as 
on spi). You might also update the test paragraph, but that is not as 
important:

Tested on a Raspberry Pi 4 B (on v6.12) with a microSD card on GPIO
22-24, 1-bit bus at 50 MHz. Reads run at the bus limit of about
6.1 MB/s in both modes, but in PIO mode sdhost raises 12,000 interrupts
per second and takes all of CPU0, while with DMA CPU0 stays about 97%
idle. Writes fail on this jumper-wired setup with and without DMA, so
they remain untested.

This is everything for this series. Thanks a lot!

