Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1044E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zZfvWPG2;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=K1oUCriK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9W1eTjBoioXG91BloIkAM7WxkV4RGec98j5laNw4rvs=; b=zZfvWPG2ikIF2v
	eRLFGi7bo1Kw7wd+O7yirUu15rdDVKRWPzb8hf7v4DydQBXQFEAfcNVExgxOu4TcTTtUx1y+6jnWP
	T8h3J2lsoluoUejxvyYcd0V2i3UAaoz1yms6MlHO9WLQ5b4X8uaZ6FviaA5ASI0roJWuQV2WJKg3r
	HcQ6vtYehp7uz8HGHtGogYszRF11nekqz/vyPQUHexRTf2E+cLU49hcweeAC/GL3yVh5SffsszsBZ
	zrddKA72OKhQaO+w2p9TaLJOx1Q6re+7KrYHGegWR6VwJEXTjNVvMARvkohDXnW466xsvShCgPN5J
	vDqQX3WyakvmufKIJlRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUUO-0000000HZdE-3VKT;
	Sat, 26 Dec 2026 16:19:24 +0000
Received: from mail-pf1-x462.google.com ([2607:f8b0:4864:20::462])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUUK-0000000HZcI-19p1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:19:21 +0000
Received: by mail-pf1-x462.google.com with SMTP id d2e1a72fcca58-8f2468a852dso1781371b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:19:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301958; x=1798906758;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9W1eTjBoioXG91BloIkAM7WxkV4RGec98j5laNw4rvs=;
        b=GWBJX+7cj6sSYLd6P5G84hferomjcdSB4DFF0nugfAcPYJbPLqC1Y+4CmAn8jXYlZU
         AlFyXVwjMtJ0JNK6HD1Y8n1EVYmrwRLpM2w1idRqpgj3qpgzvPjug1f9vsIQ8UzknBXh
         Gx2WJn1cpSNi1/v8P+CZzvhkVF+B0q+ViErHDu0Y6doZwOUbVBpZmoKwr1jVOUtixX2b
         QkDTTOCWtiSePBxTqlbnKVAfa4E4xElCsGZ1Ku7xnFncOl3E0iV5N2/U97HlTVncmhJ7
         8Ep+/IT2XNm0ebwUPK3juIgUlFqvuDdTLqYFgJ+CohPTG5qgUnse2nZAKhEIkJcMbMEp
         7DIw==
X-Forwarded-Encrypted: i=1; AL+hErGwF6Mkp+Bh317QQPiuAuGL9Ja14KNsYEb6YTMddDe1CoeIweRF20BworGcIkkhc9E25+nyT3E4QmM73byTztr0@lists.infradead.org
X-Gm-Message-State: AB4q+uGpohiwE8YntAMwysD5m4+evg1tHIpa9BeefBqfWX6XLuXz1l8N
	ew3k/JeeV8MPo6L39U6raywyv1CLOXfyXeLyjydpOFjSVOf07TKpNuOoepoQDlZkXiIj2oQE9DE
	CAoTFTQU4yTQBBPv7SYip0JTTfRM1CxxFWe6YZnNEqrXi0N95VZQV5MEAnH4/75ictPFSEdynYr
	VbXcHKZoJun0p0kR/lgVTf8HH/RWo2+n2eCwHNwKN8cuq4+mO4rkZJZvaH9xbgbrgJBnMBHVJgn
	JdT00m5RJxOq6Ox6SrWPL9Km52O6DpfMYc=
X-Gm-Gg: AZFdTZenepsaQFWp2XOFmIjfFs2hZn1j98QeafavjEP3PtSynpwbsC6QuB2PuKZv44C
	SoGfcJS/hBR5qMcrCVMXxhHZOuhBfph+HGldsd+VitHeRpQCDGQ7gHzWYJSoUQI+Wqm2j2nnmsu
	+bB7aasYwNUepjEIe/vJQdvK4cGV4dH1u93GqG/Q2Sg5Ec+u/i3wlPO3tr71nlsq/ndokrjYJLx
	Gndj49hLn9TYB7pYNMMr2J9Mph9mreEp11ixKWsE/oEp29iF/JBleiM3cEh2w0DnipmPIdG2r6G
	e08oOVfmj5DeT9aQEbBOSUN3STXGkjbWzUd/gZRLOZ47YH6l6PIn7mcGd8gxAhwbX7csawlRzwj
	mgUP34QFF9HwgRb9Cdcdmn4Fmt+i45O/cI1verh3VntCz/0OSYqzE2reBa8xAQmWUd4Q4mBw+aR
	QUk8iZWMLDGtV+NKyH9UNd4Wi7T5GljlwqVMG3PVqF7XHcihVx
X-Received: by 2002:a17:90b:3c41:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3bbbb6bbedamr11645154a91.57.1798301958389;
        Sat, 26 Dec 2026 08:19:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm15081290a91.1.2026.12.26.08.19.17
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:19:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1d46385cce2so927312c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798301957; x=1798906757; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W1eTjBoioXG91BloIkAM7WxkV4RGec98j5laNw4rvs=;
        b=K1oUCriKrLbYnAmn1AnVygi5zTZfwHOOeF+QzeRIdW3G39TckkNybqnvXLDlyv9W1W
         LfrItL59+OEQONLOXWkdI78h3oC9Oy6raZ5r4Cbf3+AjpC2rosFDM7lkWEbGcb/LwEwK
         bBXIU43WOHR7IJrtu9PcJVU1TwStJva6KHeds=
X-Forwarded-Encrypted: i=1; AL+hErGPeW34gDqDRH++sAlRfk3NWFSC79Wv5apP6z3dpRAhZcPJ3tDOpf0dF6Nn6dzUO2b2RNqSiM7bP6Mo8RyXNLxH@lists.infradead.org
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr13030893c88.16.1798301956491;
        Sat, 26 Dec 2026 08:19:16 -0800 (PST)
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr13030868c88.16.1798301955826;
        Sat, 26 Dec 2026 08:19:15 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm65822931c88.15.2026.12.26.08.19.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:19:15 -0800 (PST)
Message-ID: <a5abb00d-084e-429d-8995-7c5a7949c870@broadcom.com>
Date: Sat, 26 Dec 2026 08:19:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] PCI: brcmstb: Enable the inbound windows on BCM4908
To: Kordian Chmielewski <kudzo51@gmail.com>,
 Jim Quinlan <jim2101024@gmail.com>, Lorenzo Pieralisi
 <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Anatoliy Shulika <shulikaa@icloud.com>,
 bcm-kernel-feedback-list@broadcom.com, linux-pci@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261226003226.2560732-1-kudzo51@gmail.com>
 <20261226003226.2560732-2-kudzo51@gmail.com>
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
In-Reply-To: <20261226003226.2560732-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_081920_786859_68EAEACB 
X-CRM114-Status: GOOD (  13.54  )
X-Spam-Score: -3.3 (---)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/2026 4:32 PM, Kordian Chmielewski wrote:
> On BCM4908, an inbound window stays closed until the access enable bit in
> its UBUS remap register is set. The driver sets this bit on BCM7712 and
> BCM2712 only. On BCM4908, the link comes up and the device behind the port
> is found, but its DMA does not reach the memory.
> 
> Make the check for these two SoCs a flag and set it for BCM4908, too. Skip
> the windows of size zero: on BCM4908, these are the ones that the driver
> keeps disabled, and the other two do not have any.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian


