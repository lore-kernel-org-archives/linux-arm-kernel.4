Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F5D606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 04:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nUD0gEfA;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ap8oXrIQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=; b=nUD0gEfAE2qxVy
	J+3KX1pw/8VdSpJss9XlQLpe4H4xuvBdOGA4r2i/gi74kBcasoWOTRSZBJrAZ7IkY+j8FuyNgAsl7
	MUNb8vX6f6S+5j45gV0YG5c573smQRMkdGliiIChq2wGLxsad4+0R9T94iwEK8DF8CANsKngMv9Uh
	6R9MVauZLxoyZiqG9WdpolZquWP8A9HA/q7NrNxLb2RoOx28q530/HO6rmnPQ2ZsLTOJ3Xrd8ENA0
	K+cIBscC7Se8pABwfl3yjaUgkue/moQJI17CPXV5m4MdPizP3B2sfo7QmJ5+tnhcIrj6t5XoiR99H
	nbT7jjHmumfeALb8OMKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZh0V-00000001z9e-3SIC;
	Sat, 05 Dec 2026 04:04:19 +0000
Received: from mail-qk1-x762.google.com ([2607:f8b0:4864:20::762])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZh0R-00000001z9I-3bcm
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 04:04:19 +0000
Received: by mail-qk1-x762.google.com with SMTP id af79cd13be357-949b0d32315so119064185a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 20:04:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796443454; x=1797048254;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
        b=lJozylsmGmDEfD7LJf67GMYwe6e/FzUdhMGExHO7ZUoDCeTBzskWqtlUhkB/tpk1NF
         UhaWP9/dUeVI+N41PMJB4IDz1iPRXj4XYFr+HRJe2u8hZNFnRmsrVkybksIOQG+3Fc9Q
         ybqyuIUmxzi4gEn9wb9T1tSFn8MWc8Z+2b3DEt0+sxhN1zD5nfqqPZvkJugdEX8llEuS
         LwUjAjdc+LuS04IrxoE4dM1C4FarK0nIXsod1frMI/pF3tA0vedcqZDFZgUOYXeCMdsQ
         +zO0C0vExsHhWliw5zuOLrKJ7j1YXO4EzuLrFceHKoZaXjgTLm8Q8axnhn/lGYuglNiG
         CZHw==
X-Forwarded-Encrypted: i=1; AL+hErEttrQ2u98HAbWnJ9Wzl9bmKGntaMHg7zqp6KjsQGQEzgBrdNuCDado3VElvM95PHxZnTrLqjkT+oQsgJzNQi6Q@lists.infradead.org
X-Gm-Message-State: APuU4Z8ulE7g+LEefsU8QiNj7ZkPxcpguzDzD5gE3GKBis46A5wsNeN0
	afIpYA+t8rsNdnEoKrZmu+IgQmCO55o2JGV2mGHClGWUEhjZ7VrV4ooQrXcHHQPPL+OjoS/finQ
	MpyM28qxsGzdW2ialJYR1kkG9kX+TF/htnmuZwdgL9sUz4q0HlLfCzxO5a+086EHbNUxSCaL6GK
	HLtdAY7mTgRnMu1YpRsPq29i4p+JHYgZs1RzN/ktIWoDmirDfK1eqejp+ZOQQe8PMTA70XU2Vu2
	SWTkgHfSWFoH6rtupp8HTQHyd2Qe9/rN3s=
X-Gm-Gg: AZFdTZeYbSzvoE6lrRJDnc+/gxnJDFoF5gpCj/kp92h+Q9Pk1GQACg+NmIGhKAYaWYN
	VfKtjonKVMeRNLreni46kmKuk9mALANjehlcsb4C/Ye0M/KYCRT+/nXCbNOriEfdhsWN5NKbL4h
	8Qye29NTqVA8LtDpAPHUJQfif0nqWHNgkAdD/xZI1EVClt+UeroIOACMMww3ap+M4JQhr+LiqHp
	p/VLEvQoNjkVPZeL8Xvy2akQpbXakt/8OFKmalVPWpM+NH1fM6hOL0Y6NjgsCnBXgUfL4ZhFeyJ
	yOeWe/yjszGb0GhMxoM1LOkhs+kAK73Y9pvEZJQ4V2uFf9jtxGhLP42nmXNXCpiRLD0Vke80TZM
	Ggv81lDeUBSiyRVpjDhVwz72pH1Chp0upDDs6Hl7YPERmj6knqwiSPVpPPxGX6pOzTpESlMlWtu
	g0tTCuXNUsQ8bqJUt18dN8Z7uSZ5OnsoR1sBfgB55S
X-Received: by 2002:a05:620a:17aa:b0:949:472f:226e with SMTP id af79cd13be357-94a82dfe634mr730437885a.71.1796443454424;
        Fri, 04 Dec 2026 20:04:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e7b15e1sm32155185a.17.2026.12.04.20.04.13
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:04:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so3757294c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 20:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796443452; x=1797048252; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7QTcIcKmTAarFGFPJ1E6P4mJZzSMlWwbV312IWaZgE=;
        b=ap8oXrIQPMCFzmwcW0ZZ+zMHFQjwOd3awyYf7SnEHY/f1Vz0jm8IwTnE08men/YJU7
         SizUKoKqtlgarau5o7YtqScl7vCINBMRFxK222VfzmIWgFVJRKe91t00M8UH5pzUjxoB
         t0WOMZwdNb4nHV4cB7K+f8gqN9RPwKTyPDMws=
X-Forwarded-Encrypted: i=1; AL+hErG0tRDfVoEP2HlSfRalo7c710thWLo4Bt4lSpeQA5tYaBaPSdZ82ZuQZwiuLoRz846PlCxvrRE5Ermsd5PnpXgT@lists.infradead.org
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr3561826c88.34.1796443452557;
        Fri, 04 Dec 2026 20:04:12 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr3561801c88.34.1796443451924;
        Fri, 04 Dec 2026 20:04:11 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm11835431c88.7.2026.12.04.20.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:04:11 -0800 (PST)
Message-ID: <7fbbcb99-45f7-4e0f-8205-dcb9d36f8014@broadcom.com>
Date: Fri, 4 Dec 2026 20:04:10 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/bcm7038-l1: Fix potential stale handlers on probe
 failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, tglx@kernel.org
Cc: bcm-kernel-feedback-list@broadcom.com, radu@rendec.net,
 cernekee@gmail.com, linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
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
In-Reply-To: <20261202-85cdeb22ca-irqchip-bcm7038@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_200415_917263_25786B6D 
X-CRM114-Status: UNSURE (   7.19  )
X-CRM114-Notice: Please train this message.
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



On 12/2/2026 3:29 AM, Guangshuo Li wrote:
> IRQ-domain creation can fail after the per-CPU parent handlers have been
> installed. Freeing the controller without clearing those handlers leaves
> them referencing freed storage.
> 
> Track each installed parent IRQ and detach its handler before releasing
> the controller. Also unwind partially initialized CPU resources.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 5f7f0317ed28 ("IRQCHIP: Add new driver for BCM7038-style level 1 interrupt controllers")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian


