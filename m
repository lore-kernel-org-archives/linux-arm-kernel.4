Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35F9606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Joz4NTR2;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GWx87FJ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=; b=Joz4NTR27aOHgO
	I+5sl9aQ34j3za7s699mZqi8GYOVIbHoWTjjVEHrFUd05Bgr6oPpjcNgWitZd0uMoPAmPdkbEHtRu
	nbdjrd5s0wuipkFJsbM65B5kGevUsUaXho7aNrEpvKRjOnjMSpgq8HMi/IyOJE+otYuSeMaWHBesJ
	5Ba1TFlYNxzLolFvwSOGQYhi732mKbskuBBWgI2A83oOBX5P/+5lmOTttuYnyKlehluxgeLfpK+6T
	D/KSTyPFNKic4wJxQZLwiYyRrXdNxtJ/K76gTrVTzLWOgBSH9Qihni8se1cW8a83U4HtlZtKofelE
	j+b+UYDFDW9n8nLsdhpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajCB-00000007q72-3JXM;
	Tue, 08 Dec 2026 00:36:39 +0000
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajC8-00000007q6N-06D1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:36:39 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1967174a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:36:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690195; x=1797294995;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=iQfqq7k94d7ptDyx4tVwdbqAB0p/KHC3PtssQorm99UB5gDYJXqCTFb1hLV71Qo202
         4M61SfYB7xf0xBRHYdQVh1U7ayp/o5yZlBdinPUvsGz/G0zg58rwVyb2jq8ll6tnfwxR
         QQ+/rmdsyu7UHIIX5FIqKEAncOFeM3RRCI4H/zmhWMLaNofkbQq7hA/tSZbHX/gt5m7O
         aHJD8clLQprRxAQcUDOz5mORd7B9UtF6ZditchLLrPXy5CbW09XQ4AxBA47UAEV84Y/U
         IOOU+o1hNjECLDd0/xsL1Wyl/fFTpRFuMwQNFjUwSOWY1ejhV12/PdSrHrlsyTGrDBoJ
         LpkQ==
X-Forwarded-Encrypted: i=1; AL+hErE3VmiSmvlPX9Z0OyxUYyHSyHbBJnDfeptTygdB3mhwjaAvhk9+iNzIjzIACo9PlUbNeloI5M/BY+U49daQyb6f@lists.infradead.org
X-Gm-Message-State: AB4q+uFoYoMXzXDYnr4lEGAj7T/OcO4QrbXnrcl+4+Xbgg7uJIo2gs5S
	Z4M8J/CK96uPZAKoAx5xcRVdp4NZCuXWfJoQT/WUzerk8u4FyN4QPibZRBa5rs+Dh0hE8Rs/dc2
	vxtM8vT3fVPQtjtw8rJuBbOA/NQSMacDiS98WzrCFsUapsWrKON/GL3s+Qf1p7PKq0rMTQjtrOh
	IPTqidT2lXSuHY0rMhgUEuSKiD1IovX0v4RtBaj9gmk2QMWdSGIRvzyualDeDKJv1iez4spH7Dh
	AKpde6H5xiy/PlI2cOpND30Y6sujjgrJ+Y=
X-Gm-Gg: AZFdTZfMZ0TndhDGL3Pf22Jy56nYEDZGxx02qyGuvrlSuvFH8Euvy3tuJa9D87MHv9v
	WubVvezlZnz+rdeyZhF/ZHotBIs7K6v2GPqQarhh9cZm6bZKrNF41szgV6aARXVYSZS4Gphd/K0
	onx/Z+705xxKjH9iIlZgtVuuMTCwxD3S9fIa7mBU+hOeH7fQYASgBx9Z2Nxrtwz2KY/h9tJMCM1
	HJHpjpGEqGf9xY4ldIK74KD9RYwVdh3xCsSNEmnMfajx1h2X/if6ymwxHYGRnB62lrCQSQDpFgv
	EEI0YijYiJJRdfJqZX1f6cFcAY6SOTz0QcPVSIdQdwU1qpe5OkoAdIwhsvVFegJnbDkGoDiEitF
	Ix91WhvBDdCIdrrWHd+sl/7sX7EYEbWeByGHEh2+KQuTz/bvr8X0QwdId0tOqKqBuCOQLR6ov2F
	SYpq+X+BthRQvW+8T6uXS4Y3Vxt7gI6XU3MtVA7lqy
X-Received: by 2002:a17:90b:5606:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3b5e0639820mr9946600a91.42.1796690194823;
        Mon, 07 Dec 2026 16:36:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bbd3686sm676276a91.0.2026.12.07.16.36.34
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1090088b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796690193; x=1797294993; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=GWx87FJ9otomfmbDcyhkHOdzaDRYFyR/fbRAHzuyrWnrAthHJpERh751JFJitpzWmA
         DqlwXYQ6QnVbpb1SA+yRhF4X4H3GtB53M0DeuwBK8DTrJ7+iEZxjfOiCl9GuaPE3jYcd
         rZ4nW6MtRuBAwpHIUJGoLM3ox7sEepTTSFyzs=
X-Forwarded-Encrypted: i=1; AL+hErGBKW1uaWV6075DJUZwXl2Np0yuVZpw/k/3QH7hHywP2FC3P7qParZVqvDW3ojW77N6UbtM7Z7BiwOsrV27nL6a@lists.infradead.org
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688264b3a.35.1796690193199;
        Mon, 07 Dec 2026 16:36:33 -0800 (PST)
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688249b3a.35.1796690192701;
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm6859087b3a.12.2026.12.07.16.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Message-ID: <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>
Date: Mon, 7 Dec 2026 16:36:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: Will Deacon <will@kernel.org>
Cc: linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Besar Wicaksono <bwicaksono@nvidia.com>,
 Ilkka Koskinen <ilkka@os.amperecomputing.com>,
 "moderated list:BROADCOM BCM5301X ARM ARCHITECTURE"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 "open list:ARM PMU PROFILING AND DEBUGGING"
 <linux-perf-users@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
 <auSHoj46Os6gSEUH@willie-the-truck>
 <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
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
In-Reply-To: <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_163636_170421_D9C09FFC 
X-CRM114-Status: GOOD (  16.35  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/30/26 10:11, Florian Fainelli wrote:
> Hi Will,
> 
> On 10/30/26 05:03, Will Deacon wrote:
>> Hi Florian,
>>
>> On Tue, Oct 27, 2026 at 10:51:21AM -0700, Florian Fainelli wrote:
>>> This patch series adds support for the BCM5301x PMUs which are AXI trace
>>> engines present in the chip.
>>
>> Do these replace/interact/support the series from Ian at:
>>
>> https://lore.kernel.org/r/20261002175738.3242646-1-irogers@google.com
>>
>> ?
> 
> This is a different piece of hardware, I was initially hoping we could 
> cover it using Ian's PMU driver for 2835/2711/2712 but it's really much 
> simpler and different on the BCM5301X SoCs. Thanks for checking though.

Will, anything I should be doing to get this moving forward? Thanks!
-- 
Florian

