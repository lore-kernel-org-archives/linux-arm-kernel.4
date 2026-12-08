Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDBC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wRepiCKe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvjAN1eb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=; b=wRepiCKeobmPpl
	K0UiCKLGn2OJ6zREmEerPJiQxn3GQ4BlrFsIBKA4OEkHim3vkp2ERaJiF8KhrDZP00fybfkouX90h
	wJp5/zAnfEEc2+HP6tV57OnTdZfqW2MumyAbAvLLYNxmnWDQ9EWGtSJYfsE5VylIVABp0h3DMxL19
	uNr0RXtj4HQu3aHSqoIY7PQinfiWzlv61veuvMPo+xi/eyvQztL+fDsx+Z04mRAzvoTJghANLBoLe
	VOXetl6J3LfsC+IJiW7TBlwo67WjCzwo3WwDXK4gQalTe37/C7GPyqGxZiDRYf5CiFvf2JcTdgS/z
	Mf45q7yhFWgD3ZZ3kLGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq32-00000008R8n-1fnb;
	Tue, 08 Dec 2026 07:55:41 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq2w-00000008R6b-3Jmx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:55:39 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso37325465e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716525; x=1797321325; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
        b=BvjAN1ebsd5LnxnJyl52kPwPp2lVKbe549cOYvNn0cv45UtvYt7BHzNXx9yZ/Qa52k
         vcvbXcZn3UNp0YzBC4S9Ocajos+ROts5rY6IOCctXysd9iKIeAIN3x3ovQ93NPAW6Rjh
         Rnfv58xrqdOCH6muX4pIotRBqzskfKTKrHg6bMIccTYNFwCcJ3SjhCTXhZ7Q9/B0nGNs
         korUUOQ3GrmnVZFrYa/Mj3dOMNbx/OINmJQZempmlHaBXwBomPZgCLdNohX8fgObO6ZU
         QLbG6YZ2BK1flQIXJp4G3raoOqbh0Emm+MfJ2EsrW1qz9vQpMJpbEY3CsoM2im6WRw1p
         uf9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716525; x=1797321325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
        b=qB+a/jOys7+bL6sG11NYKvyLxmF4khxh2VIXzT5j1avhjxwVYTlbkXYfifHwghjMRA
         SvsPRVQO4z66PkMwgs2pO0mvPU5gBCRNn88tP5Kj7p/dBEAA3CAloI6xsTcyBINyZqmT
         OXezTZ6ZtpEy+hQ4DvQYTZx2k0P2AV8ODtrfOZyalq6Ps2j2d7S6cS9HH884yv6fN1Qg
         v50aPYkqicTTL49maONkZ+8qUQq9Vzr3HtFli13B4IIVQO8lQc0aTWeaFMZY7buLmxZb
         l1QvaQJrpHJl5SgrHvkVXqyJWJx+ReogsjWxmwpXMANsNhp3Y5Pa+808F9nknWMHm7Sc
         p9IQ==
X-Forwarded-Encrypted: i=1; AL+hErE/r9JxIEphvI0VBXh5SDKsuBNF5HaydEZA+NMkAo0iUZb/xl1ATg0vk/DWY6Ee5ZqAfaav9rK9BzGhT1De5vTF@lists.infradead.org
X-Gm-Message-State: APuU4Z+RNmbuvQbayRIPAmbTRE15aF4GrwooU9E+KII6QF1uIlp8F+M1
	0gMa64Rx84NoV7KlO3AII8b9w5T2lKB+f7DFGt44JfMUCmE6+lhDcp4d
X-Gm-Gg: AZFdTZdqTyq5PDa/yAM3+1451evbzoZUE0XDSNufAspjGVd2vUZunnFEzJr3Z8//jPu
	orY3MaawFZTsRFz4foTPsT4/XKlA07MjhuF3ngTdnsHB6PUortSXJqFgIsjfxYA4O/T4hNIYmAV
	2NvsxmvTVyqdjEqlwTfvnplEyiG4QRVlMj0IBpbW9B+5g8tl33U3l5VgqJoBGola0RTHxdMRnFF
	Ykp51OJgNYmOYuADxtjADoBtbA8G8J5dFqDhSSwAi53NbuGJohpNQYSxKYBTNke7I8bhkm8ae7x
	5gs1v8+SVhvRhzdy1stZ6O9GMmWmJwuGLbBRJLMCIL2uq3jCyLG4N/DxZL6G4sPyVj51GI6JskB
	6mc0sXT3t8AUMcKi/Hde4mzYzVTHGZ8P00Pou0k9HSklZCRaVkRFeCVrM/AXZoP36opJ/3GhSJi
	HR4qsD2gqnqqV+7AhIScHOj9AJXCmRn+NixwcTIJM25Qn7THU3nS/VJp8f3OjYfMj4jKATREPpe
	BjuDWi+TsexJX+ZoTkp8xoDZCMa9nC2jciLLPO2Rgwqu4JQBOQ4ElxlGi8CIf2KmzVuiqyiWQkK
	XSk2lc97JoM6GY3jbRww1ysNE1KlQHHQsby8g9vziiPe4qsTg2Wee+lWfNT8h6cVGFFehhHXRyn
	8GZQ9
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr258305645e9.4.1796716524848;
        Mon, 07 Dec 2026 23:55:24 -0800 (PST)
Received: from ?IPV6:2a02:e98:40:8091:8d02:3c72:649a:b530? ([2a02:e98:40:8091:8d02:3c72:649a:b530])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bec7cesm52444535e9.10.2026.12.07.23.55.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:55:24 -0800 (PST)
Message-ID: <8433c9b8-2631-40e4-8184-8dd3cdaa48f1@gmail.com>
Date: Tue, 8 Dec 2026 08:55:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
To: Stefan Wahren <wahrenst@gmx.net>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Florian Fanelli <f.fainelli@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
 <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net> <axbID6J0CGYS3urz@apocalypse>
 <30618e5c-4f6e-4f0e-a68a-46a4d786fad0@gmx.net>
Content-Language: cs
From: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
In-Reply-To: <30618e5c-4f6e-4f0e-a68a-46a4d786fad0@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_235537_426282_CC57BDEF 
X-CRM114-Status: GOOD (  20.17  )
X-Spam-Score: -1.1 (-)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Dne 07.12.2026 v 15:55 Stefan Wahren napsal(a):
> Am 07.12.26 um 15:51 schrieb Andrea della Porta:
>> Hi Kryštof, Stefan,
>>
>> On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
>>> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
>>>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>>>
>>>> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
>>>> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 
>>>> specific
>>>> to bcm2835-common.dtsi") moved them together with the DMA controller.
>>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>>> then added the BCM2711 DMA controller without any of its users, so on
>>>> BCM2711 spi0 falls back to PIO and logs an error:
>>>>
>>>>     spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration 
>>>> found - not using dma mode
>>>>
>>>> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
>>>> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
>>>> can address. Add the same dmas as on BCM2835/6/7.
>>> Andrea della Porta is working on 40 bit DMA support [1], so I doubt this
>>> paragraph is correct from hardware perspective.
>> I think this is correct, we have two buses on BCM2711. SPI is on the 
>> legacy
>> bus (/soc) where you can only use legacy DMA. Other high speed 
>> peripherals
>> are on AXI4 bus (/scb) and can therefore uses DMA40.
>> Since this patch is only concerned with the SPI, everything is fine.
>>
>>>> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 
>>>> Mbit/s
>>>> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
>>>>
>>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> I don't think this is a bugfix.
>>>
>>> Full DMA support wasn't intended by this commit:
>>> "This adds minimal support for the new Raspberry Pi 4 without the fancy
>>> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]
>> Agreed, fixes tag shoudl be dropped, this patch is just addressing a 
>> performance
>> bottleneck, not a functional one.
>>
>>> In general I think this change okay, even there is no 40 bit DMA 
>>> support in
>>> Mainline yet.
>> Correct, this patch has nothing to do with DMA40, so:
>>
>> Acked-by: Andrea della Porta <andrea.porta@suse.com>
> Thanks for clarification, I agree with Andrea. Sorry I was confused by 
> "BCM2711 has the same legacy DMA engine and DREQ numbers ..."
> 
> Best regards

Thanks both of you for the feedback. Unfortunately, I did not manage to 
send a new version before Florian merged it into their tree.

Is there anything I can do now or just keep it as is?

>>
>> Thanks,
>> Andrea
>>
>>
>>> Thanks
>>>
>>> [1] - https://lore.kernel.org/linux-arm-kernel/20261127122236.4976-1- 
>>> andrea.porta@suse.com/
>>> [2] - https://lore.kernel.org/linux-arm-kernel/1570375708-26965-9- 
>>> git-send-email-wahrenst@gmx.net/
>>>
>>>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>>>> ---
>>>>    arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
>>>>    1 file changed, 2 insertions(+)
>>>>
>>>> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/ 
>>>> boot/dts/broadcom/bcm2711.dtsi
>>>> index 5e3b4bb39396..8ebf52b20c66 100644
>>>> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>>> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>>> @@ -1154,6 +1154,8 @@ &sdhost {
>>>>    &spi {
>>>>        interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
>>>> +    dmas = <&dma 6>, <&dma 7>;
>>>> +    dma-names = "tx", "rx";
>>>>    };
>>>>    &spi1 {
>>>>
> 


