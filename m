Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5908B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nzO9VTP7;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YmC5NhMM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vsSTtfEKDXHNednGGrMhrwbLs/oVExb3ZtYD+3ent8g=; b=nzO9VTP7tR19nW
	1BqHXdx0mMF64hj6q+qLzG68P9oaKxBq42EPPxRqpnZ9iBIu56eiA1DFzBSiGcDt+opqcngM16RHW
	kaLdCb8I0PVEvf3qRlRnD+hE+FgJhWmmWVPcgy8ony5UbmN9YLWnexkXJQjqTM835I+2FI8a+f+u+
	ac9yISnFL1UnlctusZ8c9udUiVP+cp8ZHTsLTNVwpe5+U467xLOJY/oce8GLyoLlniJEiRIwxcKe4
	Yp3YMF70c45cL5nO++LUIrlB+TYAzpepFgqv5HayCPzAYR0JMUfkRbKH2NRo7BMIGPENiY0RtlgOI
	jufB2kYRyOsQQilfmS5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWIJ-00000009YJa-1AED;
	Tue, 01 Dec 2026 22:25:51 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWIF-00000009YJ5-1dcS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:25:50 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso5611643a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 14:25:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163946; x=1796768746;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vsSTtfEKDXHNednGGrMhrwbLs/oVExb3ZtYD+3ent8g=;
        b=k1gk+wOcSn3ltLyVrOIByRUbyh5GJfD+JszXSw8kS4pPRqh/wpaQvOOJ3yLHreza1N
         GQ9d7fUjJS9eio29atMPi7pgLhy8MPPnQP33X7h32M0jNBTjSWk0QwBOjsGnCKuHSbe/
         T/9koDT96OstUaY8/DaiZiqd3JrzkBT+VcCLm0Y9lsqaIP5hOHakYJ7jnC9HeOwHRHDu
         zdDq0hUtFvnLq0h5WxHgLlh3nLn9muojIqjeLvYPugJk1yp3HYy4HBNHvHYmFovZaKEz
         Kqz3+RC4e5f9E3Uni0z3VFnQkOyku93DkPUzVmMLCGz6rCCEN7zylIWFKSVI+0eGcEgV
         pdPQ==
X-Forwarded-Encrypted: i=1; AL+hErF4Hu3L4ZpElo85rOMKAXS8sAixiZJldWGXI2Ahgy7GCol1/7ORyei6swNj7RQJ0HmXfduw0vC2JNxqPP3EzoGY@lists.infradead.org
X-Gm-Message-State: APuU4Z92niKvEe32oySY2HMIaIFgd2E5P/+L83FuGieKru+LSLpyViPD
	bSkuZv6glbxggHBzHFxEcoNpbcaFcUGaRYdLjdXoDjaFN3pmtn9RqSvIPFdu944LKxOTpMC0sG0
	mGMBioCOESmhwqwqqwugT9a6cb/g/OxJr3lflcVErhBxbpaJ4j5OkT5khczX/h7aofYxwRHgejM
	jMzpZJkX/mwpAIR7zKMp0x9Vm/YKjeSQNrs0j/9hyQe3gIxxDq9olVFp+NKKSRtr/T7a13TLu1J
	20uMf3UIcJmRIROkS7v1hde1w7mjY+Moz4=
X-Gm-Gg: AZFdTZfvFUVC6xVlMqrHvEaKCqt3EQLrlr/sklqWGfdhWSM8uYJeIbJdooL9r/yDFw/
	RQTSkcg2C0KE5GS1VZexij/0X4ehz4eZJ3Gzt2eV62wNs2GFR+9YeEG7WO2eJU1E1izamOjgMpf
	fe7ENoUOnHORrAFR9XVn3uxOqLuRluuPE6DB0cKK26gv4Xx5b3Hyc0+OLse5sAUB5wEDCa8eCcU
	AyW2F2wTizHiWtxa2e3ixcyZ37KMORanAiB7SXyO/4YuGyPxeVL85ljli12DRG1G5XW3ZoGI7+E
	w4VHfMd2Zo3HhPWicBEapGuANUYeTGzdB6O+n4prB0VYLAIIee03iab2ojseV8o4HyVFeAQBW2k
	2xy84OX1xfESNIsU2GSbYPgdCxoInnefLdjCfeAwSJ1WBbM7HUPIcXhCaaryWZqVNAZiBcC86oO
	+Jf67fshbABgiNCD4gBs9uZ0D+sVLnA8dxiZKlE4H+Nn0=
X-Received: by 2002:a17:90b:384b:b0:3b4:fcba:8c53 with SMTP id 98e67ed59e1d1-3b4fcba9699mr23443529a91.21.1796163946305;
        Tue, 01 Dec 2026 14:25:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac84fd5sm25439519a91.2.2026.12.01.14.25.45
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:25:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so13380220eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 14:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796163945; x=1796768745; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vsSTtfEKDXHNednGGrMhrwbLs/oVExb3ZtYD+3ent8g=;
        b=YmC5NhMM2+/DyhE4N21Av8SqdIEZ70XRejMaKmw60LdXFCfa9IzBHHuBZi2Z6FxV4e
         7puX9z5BbDKJbYYCvpyP2w5Rl+8fXeMVCM0kppmH3LMc7dCxk5zsQxU41hQ6ELfxGrbR
         QLvLL6eUCG8VGzkIGxjLt8t4kZPhDgWxAteJI=
X-Forwarded-Encrypted: i=1; AL+hErFJjzNrp3L+bIVtUm8kGo/iK1RN3lKpcuFt/gsRbU63LTmWtnokmzw2N1L0dIxvSFEr6ChYLcaL4VSxZWkuqKkD@lists.infradead.org
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr1474942eec.38.1796163944686;
        Tue, 01 Dec 2026 14:25:44 -0800 (PST)
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr1474905eec.38.1796163943984;
        Tue, 01 Dec 2026 14:25:43 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm104485489eec.7.2026.12.01.14.25.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:25:43 -0800 (PST)
Message-ID: <749ccbbf-a6ea-4243-b6f1-3a300d376c23@broadcom.com>
Date: Tue, 1 Dec 2026 14:25:42 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: use a register-indirect load for TEXT_OFFSET in
 head.S
To: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
 "William (Zhenghao) Zhang" <william.zhang@broadcom.com>
Cc: Broadcom Kernel List <bcm-kernel-feedback-list@broadcom.com>,
 Farhad Hussain <farhad.hussain@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Karl Mehltretter <kmehltretter@gmail.com>, Sasha Levin <sashal@kernel.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
 <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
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
In-Reply-To: <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_142547_471856_03FBD1F3 
X-CRM114-Status: GOOD (  18.13  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CC William,

On 12/1/26 14:06, Ard Biesheuvel wrote:
> Hi Florian,
> 
> On Tue, 1 Dec 2026, at 20:18, Florian Fainelli wrote:
>> From: Farhad Hussain <farhad.hussain@broadcom.com>
>>
>> add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
>> rotated immediate encoding. Platforms that need to run the kernel
>> from a start address above the default (e.g. to avoid colliding with
>> a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
>> that no longer fits, breaking the build. Load it into a register with
>> ldr =TEXT_OFFSET instead, which works unconditionally and has no
>> effect on normal configurations where the immediate already fit.
>>
>> Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
>> [florian: commit message, forward porting]
>> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
>> ---
>>   arch/arm/boot/compressed/head.S | 3 ++-
>>   arch/arm/kernel/head.S          | 6 ++++--
>>   2 files changed, 6 insertions(+), 3 deletions(-)
>>
> 
> We currently have
> 
> arch/arm/Makefile:textofs-y     := 0x00008000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_REALTEK)  := 0x00108000
> arch/arm/Makefile:textofs-$(CONFIG_SA1111) := 0x00208000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_QCOM_RESERVE_SMEM) := 0x00208000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_MESON) := 0x00208000
> arch/arm/Makefile:textofs-$(CONFIG_ARCH_AXXIA) := 0x00308000
> 
> none of which appear to need this. So which value of TEXT_OFFSET
> are you using, and is this platform supported upstream?

The value that triggered this was 0x01008000 with ARCH_BCMBCA using 
OP-TEE and it was using a local textofs-y override rather than what is 
currently upstream.

Thanks to your message this had me go back to the SDK's history and it 
looks like this was corrected earlier this year to 0x8000.

Let's drop this for now, unless you object William?
-- 
Florian

