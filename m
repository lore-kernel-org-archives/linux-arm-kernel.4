Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F82606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 03:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oRhBXhVI;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JMe10YMo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=; b=oRhBXhVI1RluRt
	NMCDIiZbkkL42JnAAW1+SpQNDcLGDlU/4/R6bNPC+J+4nkwUwCC28H3rhEh8n/yptdNNEqOe+Rnrn
	27Sx4szrYagP0LEkPaoxYRHtJO3MYQtdGfXjHNZSQaP3pH1qGDDRKLlQG7nrYB2RbeCgkj9tCpcuq
	+v99hlou2pQwDNAGlWNgTetZSgzIfpdZPLktsTbdMlHhdSuvmdIiLWIa14BAMmu9Ia7KCZYt/a3U/
	6TDS4gYfmN77VWhPYup4q9jgq1taWhPcBDgOzCWkWKYxqU5EiABYXJSQeXjiZJ44ZDMmktYsIrol8
	ssxwwKxywfWTqPYK6x0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiODd-00000003MrD-38ir;
	Tue, 29 Dec 2026 03:49:49 +0000
Received: from mail-pg1-x563.google.com ([2607:f8b0:4864:20::563])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiODa-00000003MqL-0i38
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 03:49:47 +0000
Received: by mail-pg1-x563.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso4001677a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 19:49:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516185; x=1799120985;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
        b=kbC0SmIm3Oxprom2Bx3tCMQYdnUyWEHLiAgvu7NYfJZlJSPLTK09hORzunP96JpOy1
         gIKtX6Ewn67pXkSL5vwxP+9Yp3UMSmV15PVLDsi3f1aqLbsz3kjKuQNtcRV8cp6jEOEl
         lopv6fHioK8+oCF1+Qr5ESRtNcN6f/XfiK3AfqsibOlSz6UgTAVLXXMYaue+DDYhr0wP
         HmSQPvBnONneTo0gSxlzZIV0CYrWqQBrZfvY1X1W1PlE8kQ+ixZeRG+ixQUGGIfi/QRa
         h9MlTdjPaB2GEwmvtHP2hWmjTBuDOvqIggTKCH6NFZuzPFefVr65DatQM5Z5YBlhOqgB
         Sg7Q==
X-Forwarded-Encrypted: i=1; AL+hErFRCeEgqmfV74j/i1HsJeLuQeKaJXqqaZjY1LhRQYeE5chCPNpYbc9AshcDdtqmtQ9ZUKN+ENt7NppietSz/1ru@lists.infradead.org
X-Gm-Message-State: AB4q+uHN0pUel9hcBzuGfDUHiyRSiWKl4XInmzsz/i566gPNAMyPJZsm
	YG39x82uoe1FU5YfC09AykxVL0PtuQus5aHHmsrCSRoY0yIE3QGlB/yAHBHEXKgnWX9xpBIkkNQ
	3/Kxfytd5RrrKF4scEc+GjBMzd4KcvJpTG9W4eq4V1CyHpdGJXXYUR7DIZiCl5GY6I/otHxW4Z9
	MM1roxkYMXFMeBjiR8kdoeNtnKYwLL57mttQyiBywNFUKI/lyMIehrYD904/vv2KCYp9xE/J/1o
	yXR+jBTDAf+97Z6KM6eh/shPb4eWd9I2c4=
X-Gm-Gg: AZFdTZexbvQCxLQ3uopZ8rdYASsOuGINM7StoyZRQJEhDo4iASasXElhRhD9Qsa+Bvj
	ogNevawLT7ltwLRV3qQy/ArwzGU1Xe/N4NYKVZsbcGD9rXPJhQqs4nXC3RWimA77K2k7vNx5hFr
	elsSbJE/3HrER2TbPME9xbAPjru5ZaZ7E7TyPgwjp4rGP8xmxddUvpAeSgggvct3SdE8Xsvn4MF
	XJqHJFOymJVrDENu4/rpewUQTn6Cs7o9zeOdpka8AC+dKdrDgxxrXhUXx7lV+CMwIhZ10tcFCP7
	9W4TyvXAduJoPztzlnGlq3+NYUC9zfLMuy/oY9LJhZdSFHtcLP0ma5lsp6hyjC4dHCdlKvZ9lTS
	WOKeyUIzs346jRrmImjLnF+J6tOsB6jYhjqVzNPlohILJTTcy9znMqx4XLSHqGCTE69XgP5Y+IX
	MBqpeyhqpxZ0VB2K0YBKV+7oV5gVOVRaEu56OVz1Ug4ZBJal+D6vQ=
X-Received: by 2002:a17:90b:51c3:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3bbbb44e525mr17517040a91.22.1798516184783;
        Mon, 28 Dec 2026 19:49:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbb7532720sm6769982a91.1.2026.12.28.19.49.44
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:49:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso5514731eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 19:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798516183; x=1799120983; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
        b=JMe10YMoa2/d3pvUaaRS/yRYzPXroZjS442GSGXcgyf42b6LXs12rhDRHZtxCDkWv3
         h9tCR9JAHaWQ0gZkzvGC0gMrxMOIZWlY5BBgjcFSOGHUTCSiBqS5JFK7KJ1hImNcX9oa
         RJaKEEelHwtPZKrev9qy/CFuXBKwkCCLsiRxw=
X-Forwarded-Encrypted: i=1; AL+hErEhxazpX4C6JR6+dZLMxxL0LLAswiN3EdqvqyKy27fBWYSAuX/duAn8Hg/eGcOvIraSndMwSx9QeHlnY6+7jy6O@lists.infradead.org
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr32665228eec.1.1798516182819;
        Mon, 28 Dec 2026 19:49:42 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr32665192eec.1.1798516182102;
        Mon, 28 Dec 2026 19:49:42 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm52270264eec.11.2026.12.28.19.49.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:49:41 -0800 (PST)
Message-ID: <fa9f09e9-b989-415f-9e01-9e37de9ba0dd@broadcom.com>
Date: Mon, 28 Dec 2026 19:49:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
To: Stefan Wahren <wahrenst@gmx.net>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@debian.org>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Artem Martus <artemmartus2012@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org,
 Peter Robinson <pbrobinson@gmail.com>
References: <20261227142537.2488276-2-ukleinek@debian.org>
 <80bc0827-cd04-4843-bebf-b04da2539b59@gmx.net>
Content-Language: en-US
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
In-Reply-To: <80bc0827-cd04-4843-bebf-b04da2539b59@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_194946_206600_0DEEDFE8 
X-CRM114-Status: GOOD (  13.77  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/2026 9:03 AM, Stefan Wahren wrote:
> [Add Peter]
> 
> Am 27.12.26 um 15:25 schrieb Uwe Kleine-König:
>> Without brcm,bcm2712 the bootrom loader on my rpi5 logs
>>
>>     ...
>>      88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
>>      88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: 
>> brcm,bcm2712
>>      88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
>>      88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string 
>> brcm,bcm2712
>>      88.87
>>      88.88 The installed operating system (OS) does not indicate 
>> support for Raspberry Pi 5
>>      88.95 Update the OS or set os_check=0 in config.txt to skip this 
>> check.
>>
>> and then fails to boot. While some people report that os_check=0 makes
>> the machine boot, it doesn't for me. Instead of reverting the commit
>> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
>> fallback.
>>
>> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add 
>> compatible")
>> Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
>> ---
> Maybe the commit log needs a little update, after your EEPROM update.

That would be appreciated since this gives useful information for 
people. Uwe, do you mind resubmitting?

Thanks!
-- 
Florian


