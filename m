Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE51E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WGWtPkib;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FjtVxVGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XIR4eM/CEGY14P2cLepn/iVzzY0SiIX3qIzHzEXO+W4=; b=WGWtPkibr88pAI
	cdzvtn4Fj+Qv3v8VmqsDksmVa/dt034PEe8dGoPmV2ypqrKnKtQYf6IWmY1/KjtIWHxi0H4X/FZdo
	KLAxFYktjliMZ5ZWcJdcMhBsMmGNb3Kd6pZczFdS4mRfZgoCSyh2Z7+0N1RBOOFR90E76Rff7TGY5
	6IHsmi9IueMvAzD5qdNPdMt7bCumlaxcUX3AuZHlRXhHRftbnHmn2V3p9uJgku7k+7i4axXJAehjd
	InU1R5LRCR/10bfNArz6fI38iuETevsNVia8istjbQGTO0BUCszargzsDph67OuLRsessoxvgsQZ4
	w+dlj5ZwCPO+u/GaH7hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiajM-00000004KXz-03St;
	Tue, 29 Dec 2026 17:11:24 +0000
Received: from mail-qk1-x761.google.com ([2607:f8b0:4864:20::761])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiajJ-00000004KX3-1jAX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:11:22 +0000
Received: by mail-qk1-x761.google.com with SMTP id af79cd13be357-953020da262so956709185a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:11:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564280; x=1799169080;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XIR4eM/CEGY14P2cLepn/iVzzY0SiIX3qIzHzEXO+W4=;
        b=M+HSED65HpS7nxuTmn773gq6lTYJVzz9TyRQCnIr9LpcR3CkoHXs0AM49upKo+E42D
         CaWSpbOl6hVW9dP46OEolK8kxtDwJ/6sbHcxlamqnwkZYeABdcv1T3seLt3tsEBtX0uG
         q/ysrfKv0c6aEEfhTuORGy3gYirFd/C3xz/75tl/moaQ3N9XzLi6LktaY/3McLbaPKgv
         VRkHq1clE6J6z20dc1tQaq94kMsmRoWnsH01ZqqoA9bWytfxYZ8jp5z1A1gBLkkuspDo
         MRnwP106QD/iFhNGnZf7/KcdCjfPJxuEN8Vp8mawfDbjCgsd3VwP7nRZ9zW3AoIofWjT
         4x/Q==
X-Forwarded-Encrypted: i=1; AL+hErFYaLB0VbDoUZBTe4OXvuEdHgJX0peMV8cuU8bXqqzFk6ocIi7UwlMrn15ZnqulxTl1+BZ7JSOpr1CAKqZ5Re+L@lists.infradead.org
X-Gm-Message-State: AB4q+uE+hIXoSLIs7jGtQ/SjuwB6na1MUDKdyGR5qMzoy3DCfeBKlGBw
	VPgfAWKfE0Y53szYw4NDQdFeSJMoCu6yS7+71YbWYo89koCfNNnqkQ2wnXv1yZuStCW8r6PHFTs
	r3qTo0xg5nJIhy+JVOAgYiw5IEW/ykKeeVJxKtr5ACN68Rh7AMvLcHlOLnTebybRW+jMIF4/WTR
	/TLDbfS9i6nlbHpQwioHszJ6BE4HJYEU739NDODNprdtIqjCDYw1H0eJpR7TpgU2MuaEQ6imnjz
	7fN0ZKEGMdgVQJ7BRsyevyQg+RLvr3TMUc=
X-Gm-Gg: AZFdTZfMhQY89ze7FP6fUQ7+s91qCtW3t3xHscrC5vRN9m3/hpin9uHDdIcIh2jIvwz
	OITbKhaRblx1Fz5QZ9Y/gv89+NhRG1GnBfSNPRz04LQSCueaGjckX1NSTcn/YRJod5V1FQ1zjNv
	PF4/wpV3ujypuAiKQSowPOm+MsfneVkN/RXRY8ub43SZxjZxo8vb7929xQRYyjAZawQ60wapeCT
	CYn4OjIw7vQHdj1W1Mh6KlpVSuf/AOT6mPAaL/71lF35DuoyBabUHcS1Dfe5UrK6kSVPm8xGcBi
	816X69V6Jn6yU/oFFrf71bNl4ziosQEWA6A3T1YvBZPlWMQ8M+j9aLPHi4oCOWapP4WQHjB4V0S
	nQB3302GJJeYRSLf8S3Hv+F3exyvU3uKWiWZdc7Va78u5uKU4BPN8+kRrPjbztHV1++h04HQATJ
	PGzKM6fcziU4PK7OsebzgEI3d9MTTg1KE13ipMsEnseVJ60z0yQrybgA==
X-Received: by 2002:a05:620a:2a0e:b0:969:5b99:d5b9 with SMTP id af79cd13be357-9695b99dc1fmr291504485a.3.1798564280048;
        Tue, 29 Dec 2026 09:11:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-952bcb40317sm61121685a.6.2026.12.29.09.11.19
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:11:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1d46385cce2so3826341c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798564278; x=1799169078; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XIR4eM/CEGY14P2cLepn/iVzzY0SiIX3qIzHzEXO+W4=;
        b=FjtVxVGqmnyaAmIO0/7g2kzXpGx4+Pz1JewsmEf5hWBLhGvsJ0hEsvrRJ4jVnss0Pj
         6JEdqEhBDXwViVJat5TxmSm92yjYHfsqEtZ+6nik8NlGPM3FpN+lTV/0t/9JuQRUcsgx
         ZxMuohpVWnJ/USkPLNi2anQVASlwYsy7XDdxQ=
X-Forwarded-Encrypted: i=1; AL+hErF3id+x84nb9AytquHdExZlDSY0rdUwuva0cjTBdDS+jH5pzYg8jzPcf6T9aDgjTkUkHNAcCWVmRen3TYtqzvLF@lists.infradead.org
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr21783264c88.0.1798564278007;
        Tue, 29 Dec 2026 09:11:18 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr21783224c88.0.1798564277175;
        Tue, 29 Dec 2026 09:11:17 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm90780519c88.13.2026.12.29.09.11.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:11:16 -0800 (PST)
Message-ID: <fe94e444-97c3-4fae-a773-009d729b303c@broadcom.com>
Date: Tue, 29 Dec 2026 09:11:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 Stefan Wahren <wahrenst@gmx.net>, Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Artem Martus <artemmartus2012@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org,
 James Clark <jjc@jclark.com>
References: <20261229162441.2715594-2-ukleinek@debian.org>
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
In-Reply-To: <20261229162441.2715594-2-ukleinek@debian.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_091121_459419_78F37CB0 
X-CRM114-Status: GOOD (  16.12  )
X-Spam-Score: -3.0 (---)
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



On 12/29/2026 8:24 AM, Uwe Kleine-König wrote:
> Without brcm,bcm2712 in the list of compatibles the bootrom loader on my
> rpi5 logs
> 
> 	...
> 	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> 	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
> 	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> 	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2712
> 	 88.87
> 	 88.88 The installed operating system (OS) does not indicate support for Raspberry Pi 5
> 	 88.95 Update the OS or set os_check=0 in config.txt to skip this check.
> 
> and then fails to boot. Setting os_check=0 didn't work on the bootrom
> version I initially used ("Fri 25 Sep 15:59:09 UTC 2026"), but works
> after an update (to version "Wed  2 Dec 07:14:07 UTC 2026").
> 
> To fix this issue without people having to be aware of that config
> switch (and having the right bootrom version), add a fallback compatible
> for brcm,bcm2712. This makes the rpi5 boot again irrespective of bootrom
> version and the os_check switch.
> 
> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible")
> Cc: stable@vger.kernel.org
> Tested-by: James Clark <jjc@jclark.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
> ---

Applied to devicetree-arm64/fixes, thanks Uwe!
-- 
Florian


