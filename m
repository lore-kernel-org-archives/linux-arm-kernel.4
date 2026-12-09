Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F68C606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CfPOZo0b;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hl1U04wH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t/A3zvXtbfoIboTDjbQxJxOi2eCU2zk/IDxLXQgELU8=; b=CfPOZo0bPIG3MQ
	LUMv5zrHeaRyWnKN8RdxUvuzD9/rZjYwGrr1zrXvwKSK17EgWUnsGcnFUwJLdBc9Ctbv13R32ZpBl
	kLrJ3OKgD7EiI9wh8h0eLjhbmOOrsZsfSBIGE2QOdOWEnJxJ3x7hDNGk1LmXMUPxZuQfKCsTuCR2o
	ML+Sm02qWq31hmoS6UpfKhJP65/TLRZR4XyGF5tx29xzxGe++UKQrYnUIb1SaXBMXs2OvBXgi+iPz
	Vwfffz5z19/tmlHDoJ4gzLC2tbOJkKiCtuiDEi87AHdCB0ix1k9e2DM+KrRS5kErGzsvMPWxG59WE
	WphX0/VQjQP1SdBrxNuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOGZ-0000000DF86-0PWU;
	Wed, 09 Dec 2026 20:27:55 +0000
Received: from mail-pl1-x662.google.com ([2607:f8b0:4864:20::662])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOGV-0000000DF7Q-2ozy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:27:53 +0000
Received: by mail-pl1-x662.google.com with SMTP id d9443c01a7336-2f04f61282dso7455705ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:27:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848070; x=1797452870;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t/A3zvXtbfoIboTDjbQxJxOi2eCU2zk/IDxLXQgELU8=;
        b=hAwi+ep7uF8jTq+34Hyi4JeJN0NppQYr+ieOnykIvi21IVNEQJK3qYLE5W3wWZHSRC
         vD7DF6suRBD4lqfVuhMphLKbDYGyMxQoYv78lgsJCrGQ/tM7P5m/SIqoXXLe3p4Bxcwv
         nM83asADSYBAd5tfWO0B1iNq1G5teppYARRXazh9EUO0dHLocH2brVV8jTK/DmLWHTFK
         a21lm4l1SqLe8IflhXHjzlCSQLcw7Mi+ks0tOPB7H3WaxbKcaiQbt82cJsCmsy33RoQn
         EVqkfrLhMMvh6QEFEPjCHAjhx2BJ/jLI5UEcRtARYLmz0LRQNmhiV1Rp8mbqVp1jkMUc
         VNMQ==
X-Forwarded-Encrypted: i=1; AL+hErFtPXeHoqF1Igai+wUEPI9YKqJz9yFFwExhFP3CLSLlPqIrU+c6ohw0DUUy52jku8F+i8o0sHUaOlOZ5YSpaPQt@lists.infradead.org
X-Gm-Message-State: AB4q+uEuWtJEtiUSKOXYvWA32EybxV+blYee8koaXni7dKDYnde+VdjM
	c/qlzpfpUFrquumulID8cuPx+4bGnoCaWNUSqQNeQYd9MV06bgwP2nat3nSEHtBcB7G3RxLWUIS
	YFqGJGqBqO+R6mObqZIhCiO0q1cvht9uzryzNN1ltyqnMFdyen6epswaAz3Xl+WUyYPhjtEvSYp
	HKXFdfggTjmI/vVPiHySw8vTFjEFzMFlVUQgfmbiIG7yQOuk6+1k0HYHD0pyUii3qm+1t0QqXR7
	IVlkimZUKku+sc9cYAlKR6WjoTMdK/mJkY=
X-Gm-Gg: AZFdTZcu7CxgZgj7T8sEFyDOgpsfSBgY2CymSU/fqaRVGqycVvBCFNtrrlxb3OPSxnX
	6em15iojteQJ+FYJ0jHQC4P2lU+vQrQHGMyUMAsXy4TgcO3TV6Ud00YM5b7ny4Umz/dgVYxpTqr
	Dt+jQddvhdQbA4W8Mb6OXXSf9EAkwAZedGInPIK81hOhL55jTBLUCH5uMyGdNsP75RCj2sDwAYf
	BrOH5zDbDNbxn3Epj35nmFg7Mcl34YwkDZcDdQYcjeVt/XpoH/gys3oC7qMpRNlE9iluMa6ds4E
	UtSkg2moGvUcOP/JZi9MdCA3dbqdxZ3ifyhSg69+d9coZJQxLRbH8wqKxgrDYOXP6AI0C8AqmHz
	aM4BQ0NyiFYR69xU2u2gZKuCKYpKLYewaDb56gaGrlh915aezuuLzsICozzxmf1VOc8hmtHjokF
	OcRNO+V9KJHOKBvsxDauxBFaQsAmlMna+TkBuOda66
X-Received: by 2002:a17:903:f8d:b0:2f0:2c63:69b2 with SMTP id d9443c01a7336-2f42c41e959mr42245065ad.16.1796848070221;
        Wed, 09 Dec 2026 12:27:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c3b92d1sm1261295ad.20.2026.12.09.12.27.49
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:27:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1228889a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848068; x=1797452868; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t/A3zvXtbfoIboTDjbQxJxOi2eCU2zk/IDxLXQgELU8=;
        b=hl1U04wHzG7vJNzFtgHqObuI/LbStZ6/16dnPHwnOgKdZH8qMMe8ADwCtchbawc6ym
         U9/Zl+yOXQxdkJFl3VPaPO0PvXzZuAU9yLkEi9XmX3bU9L8S3o6Fq1RwrmEWQiw4V6zO
         +qdTEj709IYKlERi1/9W3uI0yIYzFt2mzYvcY=
X-Forwarded-Encrypted: i=1; AL+hErFiRlBxuai0TCoc7wIlmnQkMi21vueyHVY18FT9XtNJq+MXn64Baq0MeWJg9KlCVrFRUCYzmj7JeTV+chKcysG+@lists.infradead.org
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr4294330a91.31.1796848068537;
        Wed, 09 Dec 2026 12:27:48 -0800 (PST)
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr4294304a91.31.1796848068039;
        Wed, 09 Dec 2026 12:27:48 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm682242a91.4.2026.12.09.12.27.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:27:47 -0800 (PST)
Message-ID: <adf30b73-2065-443f-b0ee-805ef0c3b966@broadcom.com>
Date: Wed, 9 Dec 2026 12:27:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] ARM: dts: broadcom: bcm2711: Add DMA to sdhost
To: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>,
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
 <43d3bc57-3588-41bd-ab96-ce0740269f95@gmail.com>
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
In-Reply-To: <43d3bc57-3588-41bd-ab96-ce0740269f95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_122751_716862_1D2E6DD5 
X-CRM114-Status: GOOD (  17.67  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 23:34, Kryštof Černý wrote:
> Hello Florian,
> 
> Dne 07.12.2026 v 19:17 Florian Fainelli napsal(a):
>> From: Florian Fainelli <f.fainelli@gmail.com>
>>
>> On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay 
>> <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
>>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>>
>>> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> added the BCM2711 DMA controller but gave sdhost no channel, so a
>>> BCM2711 board that enables sdhost runs it in PIO mode:
>>>
>>>    sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. 
>>> Falling back to PIO
>>>
>>> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
>>> the same DREQ number.
>>>
>>> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
>>> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
>>> transfers are untested.
>>>
>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>>> ---
>>
>> Applied to https://github.com/Broadcom/stblinux/commits/devicetree/ 
>> next, thanks!
>> -- 
>> Florian
> 
> The SPI commit message looks okay without the fix. If still possible,
> please remove the fixes tag also from this sdhost patch (same reason as 
> on spi). You might also update the test paragraph, but that is not as 
> important:
> 
> Tested on a Raspberry Pi 4 B (on v6.12) with a microSD card on GPIO
> 22-24, 1-bit bus at 50 MHz. Reads run at the bus limit of about
> 6.1 MB/s in both modes, but in PIO mode sdhost raises 12,000 interrupts
> per second and takes all of CPU0, while with DMA CPU0 stays about 97%
> idle. Writes fail on this jumper-wired setup with and without DMA, so
> they remain untested.
> 
> This is everything for this series. Thanks a lot!

Dropped the Fixes: tag and updated the paragraph about testing with what 
you provided above, thanks!
-- 
Florian

