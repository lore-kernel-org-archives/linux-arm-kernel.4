Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9FA606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 22:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D1/+saAK;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S8RshbHS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Aj3J/qatY86jJXgKlFZysV1czLSlqCS4p0Aiip/2eJw=; b=D1/+saAKKo7ZlZ
	O3O8RrqOxl2+tKirqfMpJ2ZJSdhQKGUtcAq3V7CXSDU3nC0le3XNV2p4HONAAjyfLKQtEC6d0vsMB
	ATow5jwm+7GYvEiDqNNopt7niZ3QqkmqO+V8Hfi2/XPd8SAJRLu9UnuOGUyPC2ybvANNjkREQtUj+
	g8TYqPoxnms5cyjyzhCeZo16SCdmQuhPEwhhSGIZ0V3mYyowYVSia1CwWLe4NAdNjTqyb5i6joNan
	e8U52BaOoKw+l/fLCl5Gb37gbuPyj+EqFcmJqQ9oHRHcxTiosOJ+v3GH/bZacMd2Lc4gcBzCvApmH
	1UPKAnFwkBh8GmMvgWEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZFcK-0000000G8PE-0eYi;
	Thu, 03 Dec 2026 22:49:32 +0000
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZFcG-0000000G8Os-3fD3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 22:49:30 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so61733a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 14:49:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338168; x=1796942968;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aj3J/qatY86jJXgKlFZysV1czLSlqCS4p0Aiip/2eJw=;
        b=KvLMc9/5pSwPigcaoJu57fLAw3TCyuqtVfs79/7Wre0GQarovzjUd51pfMP79bIul3
         bqTKmJDq1pLusHsWeNPwHqenJ1KeX447AdRLWpWySRnSKKuyLkZam6SlWgppTH7Z9WTB
         90ek7KK3tCEAHTdVePf3IlwVLlTfnrkPBlQwPuWkn3GG6tT2GaB5gHKqMsTE97s8KKmf
         niw5L6PoD3ngCnE9Om6JUs1+fXolujEiNOoFau0VqIk2uo2Ad54jGmjbVJvmccV3hppm
         A+MsxiYt6/R81iUt/uBGBzRdAN0LAOAjzgta8LIxY+NBMCuJQhhcbKk4vR9Z+3Z0XY1I
         mzqQ==
X-Forwarded-Encrypted: i=1; AL+hErEyun03NFzoem37ySFP/8UMQa4tal8sJhEMUPP3r/+2j3XkbmS6iprEDrjzlATv0wCq4QwVRZ+O3UR8n+WZsZ5V@lists.infradead.org
X-Gm-Message-State: APuU4Z8ktp6nWBufxRqaHfR8mCgp9grYfuZU16I10L99i7KW1BF6MJWQ
	SgZJ00qW9HVhuGcrvTueaTaLG0GJS5fgXWL+lDdAa9Egh+clm4OBL5j/Tl/lSqzRb1k8M8SqQ9j
	D/+bkwcYJDdP9o6OR6eSiS0kzgPbJs7R0O+KjUVjwX/+KX7UBtcgK/hQ6udwbgQCWvPaBuGHaoj
	FtbxriLRMYJYERJB30uXHaqNezzc88tIOPmOoaPiAbVgwg70mt+jFD9wav/d3ajHvi4yFTRVwik
	+IR+olTxZzAR8p2zfm9i2zrYyIu0gBQdx8=
X-Gm-Gg: AZFdTZfElBDcbCmRzfsZA8/tOdBN95K61g67GxEiCP3itd8g2+7DdtE6ePAXxIWKzSh
	eH7E3F3WCF3fXinwUR7oSLs9G9dlcJL1QIdmeZeQYPE/hJMt/SKLtHAqGIZtn92Z8m2VSHcHa5P
	A2hr/PtK2frdL3KY1yHdroKlItgA6v5M2HuxaQL5phvREJIZ/xqbW5F6dCqkNIdrlQ9kCE1pdWx
	r2oFZkZ6ZLDAw//4h6gKO74qsmizwp2Jqsv409JHMsINnAIgkYFjXm9V8rl5kTQp3grLc1FxHpg
	PRdsT+pFKBXNKcC+5EPIigNRsb2MfTAAksLt2qopBaf8/ZyQQhSZkYAy4PzWxYnMNgOM/sa1nrc
	WUOAGn20u0vci9pEZPhFFewmSkLgD3QEqjV9T+64sk0Ly4TFFPqdYh1+jOhVlRe710PQx2YoJo7
	j3wd/Y1HxVOz/ayAJ9wN3x9SJa6lkJ4npTl+pvqJf1
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b41c8d9bfamr44426998a91.14.1796338167821;
        Thu, 03 Dec 2026 14:49:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5dfeb34f9sm35113a91.4.2026.12.03.14.49.27
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:49:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso1437655ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 14:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796338166; x=1796942966; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Aj3J/qatY86jJXgKlFZysV1czLSlqCS4p0Aiip/2eJw=;
        b=S8RshbHSnwlfLSUGFxETx2nFDOArr6Dk1C5YvgwBeaBtpyxn4O3Gqv2X42jhi9moiO
         WQzXbwl+Ci6Cu1iOdHiWSGIxfUOYIYDDct9RJl1FdfZYE6639EK/paq7xO8pr4OWFRz3
         hBSE+g+LsCrfI70wgbHgF8q+GQ4UxDEtj1UMU=
X-Forwarded-Encrypted: i=1; AL+hErHSDyEYiSvmyUujIx+slaRWLRw2L0B+vkkvkGC3jy2ot4ObGFYumrvVOt/dwH26SO3PaFIdWne3yKtkyjQVlMQ+@lists.infradead.org
X-Received: by 2002:a17:903:3888:b0:2ef:e8f2:ba28 with SMTP id d9443c01a7336-2f1ba1a0016mr226495ad.36.1796338165856;
        Thu, 03 Dec 2026 14:49:25 -0800 (PST)
X-Received: by 2002:a17:903:3888:b0:2ef:e8f2:ba28 with SMTP id d9443c01a7336-2f1ba1a0016mr226305ad.36.1796338165417;
        Thu, 03 Dec 2026 14:49:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f92b3sm1314915ad.21.2026.12.03.14.49.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:49:24 -0800 (PST)
Message-ID: <c03fe2c9-c974-4a3c-b7fe-fd446abdb6b7@broadcom.com>
Date: Thu, 3 Dec 2026 14:49:22 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: use a register-indirect load for TEXT_OFFSET in
 head.S
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
 "William (Zhenghao) Zhang" <william.zhang@broadcom.com>
Cc: Broadcom Kernel List <bcm-kernel-feedback-list@broadcom.com>,
 Farhad Hussain <farhad.hussain@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Karl Mehltretter <kmehltretter@gmail.com>, Sasha Levin <sashal@kernel.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
 <c54d8a08-22be-4ee0-9092-3224a02d0a1b@app.fastmail.com>
 <749ccbbf-a6ea-4243-b6f1-3a300d376c23@broadcom.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <749ccbbf-a6ea-4243-b6f1-3a300d376c23@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_144928_960661_0251C94A 
X-CRM114-Status: GOOD (  18.96  )
X-Spam-Score: -2.3 (--)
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

On 12/1/26 14:25, Florian Fainelli wrote:
> CC William,
> 
> On 12/1/26 14:06, Ard Biesheuvel wrote:
>> Hi Florian,
>>
>> On Tue, 1 Dec 2026, at 20:18, Florian Fainelli wrote:
>>> From: Farhad Hussain <farhad.hussain@broadcom.com>
>>>
>>> add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
>>> rotated immediate encoding. Platforms that need to run the kernel
>>> from a start address above the default (e.g. to avoid colliding with
>>> a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
>>> that no longer fits, breaking the build. Load it into a register with
>>> ldr =TEXT_OFFSET instead, which works unconditionally and has no
>>> effect on normal configurations where the immediate already fit.
>>>
>>> Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
>>> [florian: commit message, forward porting]
>>> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
>>> ---
>>>   arch/arm/boot/compressed/head.S | 3 ++-
>>>   arch/arm/kernel/head.S          | 6 ++++--
>>>   2 files changed, 6 insertions(+), 3 deletions(-)
>>>
>>
>> We currently have
>>
>> arch/arm/Makefile:textofs-y     := 0x00008000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_REALTEK)  := 0x00108000
>> arch/arm/Makefile:textofs-$(CONFIG_SA1111) := 0x00208000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_QCOM_RESERVE_SMEM) := 0x00208000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_MESON) := 0x00208000
>> arch/arm/Makefile:textofs-$(CONFIG_ARCH_AXXIA) := 0x00308000
>>
>> none of which appear to need this. So which value of TEXT_OFFSET
>> are you using, and is this platform supported upstream?
> 
> The value that triggered this was 0x01008000 with ARCH_BCMBCA using OP- 
> TEE and it was using a local textofs-y override rather than what is 
> currently upstream.
> 
> Thanks to your message this had me go back to the SDK's history and it 
> looks like this was corrected earlier this year to 0x8000.
> 
> Let's drop this for now, unless you object William?

Confirmed offline with William and Farhad that we don't need this patch 
anymore, thanks for the review and suggestions Ard.
-- 
Florian

