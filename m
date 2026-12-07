Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D676F606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i9WdOh9t;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Dp/FjSw6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=; b=i9WdOh9t6993fl
	OBL9NsKNXMRdDRuKtfUf0ci0SRMNnOvk0Ggg2/QlwzQmkHnwCeetGN6UvZ3X1XevUFGPFZrujdl3i
	uN6fmgeOS7zNLkLapqUbcWWqeto/YwMBdIhJJjreFvGWeEPrIARK0O8eapB8sS36wSSdlGlUnz3Ic
	JW36TrUc9bhJeIQH0MzlZ3r81+P4uFuNtTczplnALO+faUiELAEQ1HO+0oITzxyvoE076cfbDS67I
	BN0JeJhHpE7n4rhV3y44ngk2z777Gg6vwOWDSklR37sNua9FksaVAz/Qe40piSYURk3N3y7S/bbmG
	35U20Glhmw6BqNhYS4Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadWK-00000006uvd-1GzG;
	Mon, 07 Dec 2026 18:33:04 +0000
Received: from mail-pf1-x461.google.com ([2607:f8b0:4864:20::461])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadWH-00000006uuo-0DGc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:33:02 +0000
Received: by mail-pf1-x461.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so734962b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:33:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668380; x=1797273180;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
        b=CrRa4T4JkymFUUJfasuBryK0e3KVt2TKZckJQ1/A8G3sUPOBqEcpmU7ELGK5QmTBP9
         AXZTAVqvrXq+w2wJaeDdcurT3sKhvTPonszOnUoHHZM8wAu5051P0yJfmlWDaRmKd5GS
         S4dqlhfQxeF6xlTDKy6zMd9w5aNHQha3QapjYX63ionYITvt/viYnEKiKtS3lbOboaTW
         fIt+5XgzIWkAGKdNDVKLRGUxZr82WlUqRxTBmEy4W0uW2scc+hinHiVl1UpAXGl6gAJ8
         r9j11JEOO5QI/zlWkuJrRuwLCnJtvYlmWRWZYwxyn1MK00yKPiQF+PyJ9tfq2i4ltmVK
         CEIA==
X-Forwarded-Encrypted: i=1; AL+hErH/ugR3z+p42NrStkXKZDX0e0N7QLz0XozXKyOiOa0ZdotQ5GkzbxZeO7t/P0xHzNzeIxG9As1O8QNbT0Wzt2LW@lists.infradead.org
X-Gm-Message-State: AB4q+uG4wvVFFxBee+t9SjsETzHoF/FFLPVHy1XgIiAH5fp7dk7UB8Gj
	fUARiHhF6NanrlKWpQ8Ku5eC6wMdr798zSvcsNzB112wUKsY1tqEsm1Brd5MD2zdAVPjYFfVHgu
	xUiCtkAkkYJFDcT35bj+Px6omXwwmSaH3JFm5HdCZUGUP/rRwkmW1L2giRPFnCYvwA0RybbCHzW
	1JOusPfTz/21VeuhgSYg5pPkY7MiM/IEoHJxgF8Mpqw6nkI6EnhqwIOuDRAxsEhed6Deko4/Soz
	TevGsSS8IbF+2rtzRFR4n8M+/FXSpnI//c=
X-Gm-Gg: AZFdTZfeNb4WC9CCueD91SZGw9O7x85aNbFdawy0AYTWe+H3W2Dm1fsTwEorEl48P8J
	5TlTwLtYWWek/K72Chzyfa8f0i1jVRpPZ1PqyX5hnUm8/BpTLDpX86skJkrb7TYIXbZ41VYYHsg
	MP/wjIxf/oX7L1ZTDmRES2UZqqHG9nqiyuhzJKHZDiDpUpLU4Vf240iWKxhf1aE+p21BfJuLz1x
	4B0PA0wZrZNnzoTMwpTHK2w8KJlpbte8cwNw4xxpFW3LInwNq+fqpIsqLSdQHhd8KLBVW3ewwah
	PP69RWjjp7WQZ9d6ka7whb869R6z/SH0YQjU9LXiex+c2BLS4c7Xj0S6y/zweGfQQNltD3IRiNq
	Pu+9HLkBla8QXZfcG/NkdUc/dRJRauBpMlWzm/NqYNl6BUz0rZHZiWWbx1g3JHxvvu3dFWTvhbd
	rvkrk1MC3YTiuEJnULSkRvuYMJ1KjDHpeHIvFjYQBv
X-Received: by 2002:a17:90b:5242:b0:3b5:728d:2d1f with SMTP id 98e67ed59e1d1-3b5e06a64c3mr10532956a91.35.1796668380002;
        Mon, 07 Dec 2026 10:33:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd58195sm172526a91.7.2026.12.07.10.32.59
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212335e257so74537976d6.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796668379; x=1797273179; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
        b=Dp/FjSw6P1msrpiCe0j0QP4158IX7IlBFM9YfY8ycx335npGw+Fy7J/6A8cLphDaok
         LkyRKYrZz9+MapKNcqgYIIV8TaUbslDwGeMajtEN2ie9PwVtITeL3w9wwjVlOz/Xs6pX
         KleYcuPtbdf0YmCBkp/CpuvZi9m1M4ToAq+vk=
X-Forwarded-Encrypted: i=1; AL+hErHwstVIvJd2U3JD27rlq2sSqDy/AMj+vQELljmJKHjRLG64dA7ZWAkRzTy5lnfDtVtNQXut/geMUF+/uARvJYWO@lists.infradead.org
X-Received: by 2002:a05:6214:4119:b0:90c:4422:84d1 with SMTP id 6a1803df08f44-921e245dfd9mr164529606d6.30.1796668378697;
        Mon, 07 Dec 2026 10:32:58 -0800 (PST)
X-Received: by 2002:a05:6214:4119:b0:90c:4422:84d1 with SMTP id 6a1803df08f44-921e245dfd9mr164529236d6.30.1796668378177;
        Mon, 07 Dec 2026 10:32:58 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05971f6sm97302316d6.31.2026.12.07.10.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:57 -0800 (PST)
Message-ID: <e70ef248-5919-41da-9b90-a04de968212d@broadcom.com>
Date: Mon, 7 Dec 2026 10:32:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] dt-bindings: interrupt-controller:
 brcm,bcm2712-msix: Allow multiple ranges
To: Nicolai Buchwitz <nb@tipi-net.de>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
 <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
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
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_103301_128659_B1A835E4 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -2.4 (--)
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

On 12/4/26 13:18, Nicolai Buchwitz wrote:
> The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
> single msi-ranges entry cannot describe all of them. Define how several
> entries map to the outputs. Allow the legacy brcm,msi-offset only with
> a single entry, which is the only case the driver has handled.

Actually this is a bit more complicated than this, MSI-X[0..63] are 
contiguous into the GIC space and will output to SPI 128..191.

MSI-X[64] -> 196
MSI-X[65] -> 197
MSI-X[66] -> 200
MSI-X[67] -> 201
MSI-X[68] -> 206
MSI-X[69] -> 207
MSI-X[70] -> 240
MSI-X[71] -> 246
MSI-X[72..79] -> 255..262
MSI-X[82] -> 263
MSI-X[80] -> 275
MSI-X[81] -> 282
MSI-X[83] -> 283

I have no idea why this was done this way, but there is clearly a lot of 
interrupt line re-use between 2712 and 7712, so I guess they tried to 
fit within the same number of input lines into the GIC..

> 
> Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

