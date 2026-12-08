Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ADF606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UNcZeRqu;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QaiaQ5Ab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fcHsxIMACM78PGrpKCtbklP1+uo99BAjeNwOE/Qj8DE=; b=UNcZeRqu0jKTm6
	viCy6ia4YRAoScnH/s8Efsg505nBZEd8syfF3UwMmVlRHJp5QyatzL8k9LNj1H9OThD1tj5ufmN6P
	faN338I6/t6c9tFRPYCe+usZuRBbKqpeX0sVa7MHnDeSsmIMR24+Nsx9u/Bz7M6io2WlbjZO+QSPN
	hgQO97QHj2uL/CziHpXyk1X/n4Ty1wa9QvWa3L54PSsdCtnB6JyXDluk2csNqIwby72ItZ+SkDtIc
	YSiiDhygcGvqxpbvGsdLSb7eA/lsg9bG1tKuSOnFXUh+gyeYGTULIs484xixCXnEc9kz748k2/odD
	R/xs+Bc+Qo+0gHtSkQUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaylc-00000009n49-0kvs;
	Tue, 08 Dec 2026 17:14:16 +0000
Received: from mail-pf1-x464.google.com ([2607:f8b0:4864:20::464])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaykv-00000009mw8-0Mnn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:13:35 +0000
Received: by mail-pf1-x464.google.com with SMTP id d2e1a72fcca58-8b6b22be970so22976b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:13:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750012; x=1797354812;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fcHsxIMACM78PGrpKCtbklP1+uo99BAjeNwOE/Qj8DE=;
        b=2MMl9Trdfo0Z7jzUVTwZ6++9mAYXapGxo5muWEfnt9ZJFQD4Sb6hMZIfAQ3Vp6mhmg
         A53C0CqKSxLiWQpbXf95w1nY9Ob6EXGCt2GXqozFDSnjHbGJWXl/Ch2IFT5kecNAjoqi
         FHZAr051sPNU5hlSylHhoK35l/4isLH52IFd9saJwcDDkWojyfPhdTCuqlqHhAKEuXB6
         mIaXlkLVx+x1+niYF613Ybymq91Ym4H9UmHM0a4PDp1MHnqgVm8IuH9wQJQisNfFsFlC
         zRP3nlBjtxj8nEu1ot6GvQH5zcjFKYkF3graropV3/JDLjHwFCwNiiI/IWjbUNpt6ZMB
         ydqQ==
X-Forwarded-Encrypted: i=1; AL+hErHZP39bo7CYDwY2XxJUsBvXC6fYyM97v7/kQEVwgYI6EqeNEBZbxS59Ieuh5CPTBUzCL4cu1DVQcXQ74BeLiQYc@lists.infradead.org
X-Gm-Message-State: APuU4Z+fDiSd//AjkSGY9+8nIhDDjd2CULqux7T7q7GwbjgIiY1DOMTi
	mQohw1LgCZaeKybD19HBr1uRN2XEvOcDIQ8zsC2DX8WcN3uIvqMG7aQWXxvmR1RDmE52BSfyppr
	FC7Wr5jbgwJAe8h1HRfu6ZswdmUO6fJoa93LI/zzH7p2yp4myoizmF5zpxInXB2XLBnT2urpkh0
	kERAK5digd/sWej05jYj1v858ItBESCa2O3AOjrRceO2wGGK8xGfsMPDTYddpENFJDtyNC24bow
	9uR/5LP2WDfGy/MFn/3bKu/w7w79+GBESo=
X-Gm-Gg: AZFdTZcyl7fU1Gfw007QwhFlsX5oAN8/gZ14RC6ljOE/hZDHrH8PvNOOB/PGGfc/9Iq
	Si5Abyqf/1+f5q0x7I90Qnr0+k06MLVoPxwYprn9mFkIJmwYRs+g2GZgVe6aNgP6VBaQhmrXnno
	x6byWMyQBQT/4z5gOnW46NOcAHKUHwb+I7A0wF9qTt29kSwrMZPjnoP2xTvW+X3C65FusXPvbeF
	1ZFtSaemnq3KAauHwavwPQp3z73saRgDQP1AnnjwBel10gW0fdneZkBsSAlhA74p56xiBw+hH9u
	iUdAbq9YDCW0oza8biTHd7B5ZRNNcKJdr4HhEuphAZnb6XIJykGKTDmjxQt5ecn3m7BRV2/hROG
	5ZJOsDqt4s5MjiDvu8deb4amJ0vNHeOQvC/2J6zAH8Zo/wSlW7U657/k8Lo3LBS0HNvHNIO+AEw
	8bUY+86qMQIPsMXCyhuQsMGuqPOfxwF47JrwU0eSy/
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr163225b3a.23.1796750011836;
        Tue, 08 Dec 2026 09:13:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8e4f8ed45f8sm632b3a.2.2026.12.08.09.13.31
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:13:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921246186bfso1346626d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796750010; x=1797354810; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcHsxIMACM78PGrpKCtbklP1+uo99BAjeNwOE/Qj8DE=;
        b=QaiaQ5AbmPOSDdaRN3f4ZGFvSy5hOe1YUzk1p2pt431Q7cGNoxKK8TbtzMgsC6JIVL
         Tltut7d0+cwLJ21aFkoQbTo2Z1U8rgrCMGPaZIoZXwyMTCF6ArlWV7gY1mS2BRKyjJOF
         ajHpANSKQY+ECZYplw+Zk1TBIJHVYhZNmD1tw=
X-Forwarded-Encrypted: i=1; AL+hErEpUH1WAYmPcwebyILnAuV27/iDOlQbEO1q/s6S8ncSQ/oJO5Rnim9Zmvxog+t5oHtg6BayPR3SOk5neV45RQMO@lists.infradead.org
X-Received: by 2002:a05:620a:648e:b0:93f:21de:f3da with SMTP id af79cd13be357-94ac2e49fa5mr35082985a.15.1796750010433;
        Tue, 08 Dec 2026 09:13:30 -0800 (PST)
X-Received: by 2002:a05:620a:648e:b0:93f:21de:f3da with SMTP id af79cd13be357-94ac2e49fa5mr35076585a.15.1796750009887;
        Tue, 08 Dec 2026 09:13:29 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f38ac96sm1212133085a.4.2026.12.08.09.13.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:13:29 -0800 (PST)
Message-ID: <1df0a0c8-4495-4b99-a699-7d4d31c25195@broadcom.com>
Date: Tue, 8 Dec 2026 09:13:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
To: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>,
 Stefan Wahren <wahrenst@gmx.net>, Andrea della Porta <andrea.porta@suse.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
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
 <8433c9b8-2631-40e4-8184-8dd3cdaa48f1@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <8433c9b8-2631-40e4-8184-8dd3cdaa48f1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_091333_287347_0E9C6BA1 
X-CRM114-Status: GOOD (  19.94  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 23:55, Kryštof Černý wrote:
> Hi,
> 
> Dne 07.12.2026 v 15:55 Stefan Wahren napsal(a):
>> Am 07.12.26 um 15:51 schrieb Andrea della Porta:
>>> Hi Kryštof, Stefan,
>>>
>>> On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
>>>> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
>>>>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>>>>
>>>>> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
>>>>> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 
>>>>> specific
>>>>> to bcm2835-common.dtsi") moved them together with the DMA controller.
>>>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>>>> then added the BCM2711 DMA controller without any of its users, so on
>>>>> BCM2711 spi0 falls back to PIO and logs an error:
>>>>>
>>>>>     spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma 
>>>>> configuration found - not using dma mode
>>>>>
>>>>> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
>>>>> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
>>>>> can address. Add the same dmas as on BCM2835/6/7.
>>>> Andrea della Porta is working on 40 bit DMA support [1], so I doubt 
>>>> this
>>>> paragraph is correct from hardware perspective.
>>> I think this is correct, we have two buses on BCM2711. SPI is on the 
>>> legacy
>>> bus (/soc) where you can only use legacy DMA. Other high speed 
>>> peripherals
>>> are on AXI4 bus (/scb) and can therefore uses DMA40.
>>> Since this patch is only concerned with the SPI, everything is fine.
>>>
>>>>> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 
>>>>> Mbit/s
>>>>> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly 
>>>>> idle.
>>>>>
>>>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>>> I don't think this is a bugfix.
>>>>
>>>> Full DMA support wasn't intended by this commit:
>>>> "This adds minimal support for the new Raspberry Pi 4 without the fancy
>>>> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]
>>> Agreed, fixes tag shoudl be dropped, this patch is just addressing a 
>>> performance
>>> bottleneck, not a functional one.
>>>
>>>> In general I think this change okay, even there is no 40 bit DMA 
>>>> support in
>>>> Mainline yet.
>>> Correct, this patch has nothing to do with DMA40, so:
>>>
>>> Acked-by: Andrea della Porta <andrea.porta@suse.com>
>> Thanks for clarification, I agree with Andrea. Sorry I was confused by 
>> "BCM2711 has the same legacy DMA engine and DREQ numbers ..."
>>
>> Best regards
> 
> Thanks both of you for the feedback. Unfortunately, I did not manage to 
> send a new version before Florian merged it into their tree.
> 
> Is there anything I can do now or just keep it as is?

You can send me an incremental patch and let me know whether you want me 
to squash, fixup or replace the commit. Please try to do that in a day 
or so since I need to submit the pull request very soon.

Thanks!
-- 
Florian

