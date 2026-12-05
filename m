Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2452606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 03:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3sB4IisA;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=I4eeW2is
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sgp1udHkJTZaY7MbvFBZEH61GEd9ldy/ifDM6ZJN+tg=; b=3sB4IisAE7srpk
	TvLhyWAOArNQ/nkMf80UROsyeKAi+jnb4lQ5xMi6ZCfRjemhChCVSCNnFlGCbGLr82Hd7y3ghxklc
	82y6+QLMF3Gg+kA1iFl98b/l/9fvnzmL9FGagvnDIg+LDV2zpGk2eNe/Wmoinob0hQFiz2Y8vi3ws
	517YvmkZID/jXn+G66ITRoAqqj94YKw10oqM+rwGZoGzHqiKJtVfDOzvbrCYj5LctvkrDK9Bdm3F/
	tZoCl0HUVtO6ggkBRAGfm/XHXrzk71FdVCqLg1Haq9DpaohJvughPB0TqPUqJHi+6Rsmn6cWHhY9p
	6ozr7RCLJB4hwvAK16Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgqT-00000001yNo-3cqr;
	Sat, 05 Dec 2026 03:53:57 +0000
Received: from mail-pj1-x1064.google.com ([2607:f8b0:4864:20::1064])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZgqR-00000001yNT-10MQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 03:53:57 +0000
Received: by mail-pj1-x1064.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1079977a91.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:53:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442834; x=1797047634;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Sgp1udHkJTZaY7MbvFBZEH61GEd9ldy/ifDM6ZJN+tg=;
        b=lIajZzWjYm6VIUnmTCmvR/IR/kYVVXYKYGvH81DZGbl80K5O5zhzqadhwrVFjDfsGH
         3FzoZR571ksCWxQ6IdAX2Otdt44OIimRFdxuHwEImgwthoZfIkpe9zPQTbQtEISGkQwz
         +XZ9oEb7rM3nhNN1z1TSRhW2x4tcTvDI6rwtqzDOz4HOQHgb/74VLP1iVA8n5+rUatBM
         dSsV4td7wVfAiyQLYRUEQ/PWI5+mwv99/AtdqYsGqrd6pAY5RwV82FBVt2yU5hVMke1J
         mZtB/x2xP+K2GY7s0NzqrHzpa/yTX0pQzJw3oufvQNtJPyAXEpBiNCrUUFs4kFDjXS2X
         Eq7g==
X-Gm-Message-State: AB4q+uEiEpxYWhgSHzpQJmZLUgDFnSglsdQRmJNiKpbLFFS3R0ZAtxXS
	Pbd0QizDQ/Z7ApyI+SajL7aMJUu0IX8kj7Nev4Vw5i5CKK26kmGdZM4T1QLqsRdLt06773VZ6+O
	GQyB0TLSQamqhapQihzWxcqbiZOWz5t0uLiL0CFz4s3QtzI7Dn9rf2um7rNzi1pY0T0E0AK4Unl
	j9mCgPVFXeUuiUNzX97CjCm8i6EBISVxYARtccpdF8hZnkj9iDKGmTJ+TLpAz53sNA1hRp3M/4B
	naUZzX4HHJK/UpH+VJMAUtW8FWY9Y2TXGM=
X-Gm-Gg: AZFdTZdUK/lPYs8t8ewoh6mHWjC1ashQdAafOO50j3iIjEc6d/7lOpoGDzcO3qX27nR
	1VR7Em74tjdgAXWKCz4f5JWJiRLZGFGUUrR0H8JaU6pNAEi9gnsiDwuwn/H/KyzW8ovGMA64wp7
	4shA+Gp8Z30fYUfXmeG84dt3mbvzd3gMYeF9Se2OVFkKoUpWSBXsKphicDQkFP8UMyx2pPiT0hg
	4ORl+3mLX9Gq+4BCMcurnvKc/LA+BKZFx1eo1mMYuagMdModqlb2kW50Lx612hq86z4LgdEMlR5
	nOwsWdHc0bSfRWELlRDGYzufj84K8PqKrZi3vRxEcLgBCJ3O6ymAs11BpVFLOJ1KzcnZVW1iUlU
	iYQlMXMIFHr2f7DpBgsc2iSylmETqIwnuhz/lWY3Cy6sL1R48UXmI9p2ceRLqwD0FduYctFz7/F
	CUxH9j9Uqm2BhwUB/aj17J9DW+ZITJ3/fW1dqa0nPtXMQ=
X-Received: by 2002:a17:90b:5607:b0:3a8:9d0d:ca50 with SMTP id 98e67ed59e1d1-3b5e063ec3bmr3690722a91.10.1796442834197;
        Fri, 04 Dec 2026 19:53:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm4948533a91.7.2026.12.04.19.53.53
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:53:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso4827158eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 19:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796442832; x=1797047632; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sgp1udHkJTZaY7MbvFBZEH61GEd9ldy/ifDM6ZJN+tg=;
        b=I4eeW2isJKeZ/npJ+qmAfFN9dq5kgSiZNdE2sIqHvNpzw/y09gD1Gu/m/iTcqrz3GC
         dLzMdemaaARdD7TvVWrAr4Utcl2f1GmL+pI8FdxW9MdFaKobkpjG0JSlVxhM8qFJbmek
         pZuEuEfGyMxECY4OtIC74qnCzdnacjshQj53Q=
X-Received: by 2002:a05:693c:8101:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-38751fc5b8cmr3864219eec.1.1796442832182;
        Fri, 04 Dec 2026 19:53:52 -0800 (PST)
X-Received: by 2002:a05:693c:8101:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-38751fc5b8cmr3864198eec.1.1796442831588;
        Fri, 04 Dec 2026 19:53:51 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm16089697eec.11.2026.12.04.19.53.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 19:53:51 -0800 (PST)
Message-ID: <60b23a8c-30d0-4d7a-be0d-4031f34dcb25@broadcom.com>
Date: Fri, 4 Dec 2026 19:53:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ARM: bcm: Send the BCMBCA CFE wakeup SGI directly
To: Linus Walleij <linusw@kernel.org>, Ho Jie Feng <hjf3108@gmail.com>,
 Marc Zyngier <maz@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: linux-arm-kernel@lists.infradead.org
References: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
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
In-Reply-To: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_195355_303205_A5E395C9 
X-CRM114-Status: GOOD (  11.93  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 1:23 PM, Linus Walleij wrote:
> The GICv2 driver learns a CPU's target bit when that CPU starts.
> Before then, its provisional target mask can address multiple CPU
> interfaces. CFE wakes the secondary when an interrupt arrives, so
> use an explicit target for this first SGI.
> 
> Map the Cortex-A7 GIC distributor using the CPU node's interrupt
> parent in DeviceTree. Use the core ID from MPIDR affinity level 0 as
> the target bit in the integrated Cortex-A7 GIC. Keep the barrier that
> completes the CFE mailbox write before sending SGI 0 to that target.
> 
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Link: https://lore.kernel.org/linux-arm-kernel/20261123142203.3860616-3-hjf3108@gmail.com/
> Fixes: db4d1458f203 ("ARM: bcm: Add CFE SMP support for BCMBCA")
> Tested-by: Ho Jie Feng <hjf3108@gmail.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Marc, are you OK with that patch? If so, I will take it through the 
Broadcom SoC tree. Thanks!
-- 
Florian


