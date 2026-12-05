Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BBE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 03:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sdZ/IC5Z;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CoY1fgO4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=; b=sdZ/IC5Zks5UcT
	IsAhzoDLDjnU9Bug0IXtL269mocXfoxlVc/hr8Ce/kI7mC6vg8FGa74Wcdiu1O63Ww3ySfgVcs3zU
	l0Miyn1g1pHDEXXWbHw1LN/l/0Q/81ChVU5j02O/BboHIe6vdE5ZNcePxwUa9fTkkS3aUQ2Klw4T+
	fpZG96jGYBG/o/Ujyp11ru5JmGdPya3f6AjP7WGFVR48X4Y3snKOgATLdUIowaD0lASSrgQpP2Je0
	4hkOOBw9ZpvMGpCyd7ViDOowJ9miBSSJmRZXO0HStfnk0gBfdFrFxE0fBMCxjO0yz8n6WzgKPmwt5
	R76ZNDHyrlHrtCa14tfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgLr-00000001wW0-3sqm;
	Sat, 05 Dec 2026 03:22:20 +0000
Received: from mail-pj1-x1063.google.com ([2607:f8b0:4864:20::1063])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgLn-00000001wVa-31mj
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 03:22:17 +0000
Received: by mail-pj1-x1063.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so935085a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:22:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440935; x=1797045735;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
        b=ZzFGok2eWdCYmbK9moEpGbk9eS7DBgMllLXlkfcVf9Wghzr7c6gSYUuisNY2DGc4oO
         nNs9k5BKTxrh+fFfFy0WLucLlgYMU5IcKACS2HQN2wnkirvx1QoDfmobQNIfy57I7hIw
         9sTac7+87fsdPIjpK+87Kh/qCavueStPlKBhkhePcBSZmc747tC0TMF5qHvJobvebujG
         FvPgolNbWo1GjjPhj1ILyuIhod5iFcpQTUvyaOLgne5i7SAPE5x9Z1m6lQxxMRKLpmyG
         asUxGzHMMZf5eLgaAd04ge42mVTTyP6x+NQ6vWzWe6ldVn4VM2JYnydvtEXXZ5jcufTJ
         QoJQ==
X-Forwarded-Encrypted: i=1; AL+hErEp4RwqxrlBoJxfVKOnjZS6I0i9lxdAzy/F40ZEcnny8q+FP410XwY2zaPvQUHEvatUoRMPeh6WgE3TZ39PB2pS@lists.infradead.org
X-Gm-Message-State: AB4q+uEBadJL6wQfIfzcBb4AcGkOi1hTMGts2SjGI6TscFa9zUrNrhfu
	o/xPRrBvl36UeRGrfpOyoAc/c+PbmQSwfi3rO6lmNvjVT0CpqGthr7/tfSBz5sf2qpsrPXQDk80
	NxmtncVoI3MYEbSYVgNSbR9VoCmTgfJ9MdjjZU8sw/XKu/WCZt2HgM49wP1jok96aZXsmwTZGeM
	x+gVVnfsM7prIGSD36TEHrriIBdUkzg+2cZGJe59WgtkKXuDdIWbtjD9NiluxZOeOSSFfRrV7rz
	12BVPjPtb/cpoO/adcFc0VYS4cgB4o9xBA=
X-Gm-Gg: AZFdTZdwbAPOApFHi1UCiWQlDEhdjk654YjM15L8QESbyHIaor4yPMR0as6Wboc73aM
	9+K3KjCUFpxAx/7CqEAIordsgX2OUcoUciqz6ZJ74Haanw0r5BaIIjyLRDwabYdpbmm1ZVLMkh2
	8yj4qobdymy/fTeUThI+1JOfFwsqzswiSc10qWH9oGUAGlaHPbiIzsgU6uX03U4SOi3A6iBk+1e
	oS2BICTvTVK0t2T0+Dc/xTlHLy0E/0FNULWNS8Y6VokFeMNeV7aaK9uRnXPfSEaMdpXB77POcs3
	pMY2GxPa6xFncUFOWMmwiRYBOnEXUwSWbdgu5N2dj3eEyHLHSAqg/ZXq1XufoGe1xbjCF7MlAQv
	Hf0BljAQBB1m+yvwmQD1e8wC7cdFM8H37cFzZCgZYtCC2TZ2ZVi1qfAHQsjIVFzgMiGzEDAIsps
	mlPRy1JA9gMzAv23meRL6S7xydt7JGacI1q98WB0kO
X-Received: by 2002:a17:90b:3f0b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b5e06fcc00mr3247404a91.66.1796440934221;
        Fri, 04 Dec 2026 19:22:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7aa4d11sm4911423a91.4.2026.12.04.19.22.13
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:22:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5fe5174so2499199c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796440932; x=1797045732; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=okQ+xsFSfmwy7urMM5LzBFW/7u7BsoxDcUOdDA2HXi4=;
        b=CoY1fgO4pg5ehd2PVNGhHVljxTaSa22yWP545lsWoS6Tb8/k6vXo+1c+tC9WC3fy79
         N3n0tkKXybV/DgcV2w9+xCCNoGBOrwzFfAHVefelBRx190ucFt2iUyDXqhO3cOzLYPFm
         T4jGNN6R26Z7G7mYGFYbQnvPjIs5nEgCSskSs=
X-Forwarded-Encrypted: i=1; AL+hErFmjvm1oWZ4Z2p04MrUu95fZN2PhmX3BdKdD0e9P9XYn/HXz4iEjGvOegdJ6hoHKX72Q7xB5xNjGibN9Bomy/VV@lists.infradead.org
X-Received: by 2002:a05:701a:cc87:10b0:1b5:883f:5b80 with SMTP id a92af1059eb24-1b5d710a31bmr3288239c88.14.1796440932272;
        Fri, 04 Dec 2026 19:22:12 -0800 (PST)
X-Received: by 2002:a05:701a:cc87:10b0:1b5:883f:5b80 with SMTP id a92af1059eb24-1b5d710a31bmr3288214c88.14.1796440931522;
        Fri, 04 Dec 2026 19:22:11 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm10829381c88.10.2026.12.04.19.22.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:22:10 -0800 (PST)
Message-ID: <5d62463a-0a8e-497c-92d1-12b8d513c110@broadcom.com>
Date: Fri, 4 Dec 2026 19:22:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Russell King <linux@armlinux.org.uk>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261204143652.386911-1-wafgo01@gmail.com>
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
In-Reply-To: <20261204143652.386911-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_192215_796482_DC57EE65 
X-CRM114-Status: GOOD (  16.84  )
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:36 AM, Wadim Mueller wrote:
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> family SoCs (BCM6755 on ASUS RT-AX56U).
> 
> UniMAC is the same as in bcmsysport, but the DMA engine is different
> (DDR descriptor rings, 32 byte RX status block, TX completion written to
> memory, other register layout). I made a new driver and share only
> unimac.h, like genet and bcm4908_enet do.
> 
> Questions:
> - Is a separate driver ok, or do you want this in bcmsysport?
> - The controller is reset by the PMC in the vendor code. I use the
>    TOPCTRL flush instead. Is that acceptable for now?
> 
> Only one RX queue and one TX ring, no Broadcom tag yet. Tested on the
> WAN port of RT-AX56U.

A separate driver makes sense here, bcmsysport.c is an older version of 
the block which does not have all of the features and the register 
layout is different. We could consider creating a sort of UniMAC library 
at some point to serve all of our drivers: genet, bcmsysport, asp2, 
bcm4908_enet, and bcmbca_sysport.

Are you going to add support for the Archer data path as well?

Thanks!
-- 
Florian


