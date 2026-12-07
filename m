Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553B9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Li6IpCsj;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=O3qD4+dG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=; b=Li6IpCsj1gAOSU
	zI6wBrgIuSeIJa74W2KNboG+B6IF9OdMnxWLZCH6OEe5kJFGQUhrVTwKKniU7vjUpaZS5beSObXDp
	WbsLb2YBeng5/LgqKmmRI5zBTi+niV1D5iShUdJwZH0Id8QMBvw2OAEPfYsAFO0l2I0fI+sqPpVfe
	aiocb1ItsSNA3oC70yDiG/mEIpPOTEccbZNYsz+EqdbxA+HlWij+XfQ0g9Wae3x/3heO1tDzbudrr
	0cRzA3cQAmR7ZIkhCu3DsDtbQoaHibiyu27swGsaVRmsbXNSNHDox9TRZHlQW0s27x4dd7wm9vEX+
	UVQveRdFUMRqgh50Aixw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahNX-00000007fTq-0JmL;
	Mon, 07 Dec 2026 22:40:15 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahNU-00000007fT5-23OK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:40:13 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso4724479a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 14:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796683210; x=1797288010; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=O3qD4+dGI1zOCQAW1C+qvlHf3d3G4UIGdHF8dOmkPNtr3Az63OA6xJ5u3DzPo/r5Pm
         1kKVwpAAsqcQ4TGZIsD8zZRJglMWR1IJ8gGrL9vkRwuP+NQRkLf+neuU8q3lSXUp3960
         fAHJLY96qgtLc8AvRy10wXPtQxODLigc+FXPNVW1TOUTQtEhoA7a7/uNOZMz4VAHeVLg
         ogigAj9w8VZxEPtZ8TMfPGDsq0aPx+So3TuWh7Ny+M84Yb0IkNviwLZ3qR51tYQho3EX
         MBKY7AIs6MQlLTctvv0U8sVQ9MtDVUutelIr33PF6xSxvkvSkSRi+sLGxg3qHWPt02Gd
         u9DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683210; x=1797288010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=I31aBE8mokUL5Y9XpZEHrnBtoff/pXQs2U9jKyDP2WQ5RdnMjANTOSqcz3gsW0Js9g
         AjtkqMrMWA9zJ4N3+RllBouDy0ycILczWZihp9Lg5zTbZwaRPRrl34dCnLW2T8LNisA3
         +4oZ7ZUP84kpcKbtGueP6VZFe3J7zfrvp6X1XKTwOHB31zGokfePJflkQKmjuzKvkfSA
         THV4KOewCcmomhuijwIXvv2qA9ly2eS+oXe0/hnthYTffqvjb5cxZjjv/omv3fnT7m/J
         1cWoSHxrUky2xi4Lcso5FsuZhJt84DAx3jKat3eypnvOFKBUwrI/wyIIbrUMm2Y8ghCU
         XIiQ==
X-Forwarded-Encrypted: i=1; AL+hErEoto2Vio3wK3vmrKYT4vOcCVQkkgslrL8MKiOkEQj4A99PO1Gp8RP0i+SkIwKd0/KOVFrGzomIaW7t3oNChHxr@lists.infradead.org
X-Gm-Message-State: AB4q+uE1Kz0fI/KX6lDKlZXY1b2FKCel6LujUCnfYwjnV2fobpcBCJIC
	n83it7F3CKJJ58X5QfUVuvWWoaDhrP0SatJqkTo/c+y1+aPxEeDy3n++x1C8Z5bD+Ah0xb0tmFE
	JYHNFbQ==
X-Gm-Gg: AZFdTZchhk8YE+VQFv1mNJ2Xied9YnvaKtNBkzyEsJku7YYBfwq+X9szk0bWtCjTw09
	uf52Ni117nSDF3k3QoO+bYpnm654d5YXSX01h35xKQGR/6dWdubspGbgN9IXoDtG+9x/0bYEWqn
	676mK9+SFtheSml6pzix+RVqnKuS/GGj48yXbDqQuxr4xT9k9C+a3mC/wQHlDibg+H2L3nV5aFL
	ZD6KLDWHl2i1q+eZxXSMdoIfruJvymMSPos/fVsIfXrY/W19uEtl+56h+x2IfK5P0ThntzVreQZ
	i1Gbw2kHsm+xyi8NGglEK+oAzs0Gwxkhj2WFXbkAeIeosopA85pP2n0UUYfVmZiHOxx6JiJAHQx
	iCvS0BlYy+jdNHqotPHv5Ifbl23OfeE4qODD5wrBARId2UZMDiICYLKrqnm7ccpvkj+hV/Yo8j6
	nXY/PljXcigyDNnU5ye40mD0ai6HUC0gcY46tW/9sDi0ZmTiS7WQmR/B723SMdbXidDjFYPGK8p
	LB2mwa3JH275zrb6FKtv2YdKVE8tX8QPZY0s+4Bix9VRxONuImz0L+lakzG05lX+8bIfF64m9BL
	l3zeFTLp2gRPWI5bg0bp7XWehtGxUC/9Jwuf1K5wWjnOCT5FEuCE8WU+PvHfsu0fo0pcfuTIkqc
	GUQ0B6W3YnRGfi/qbDk2cJyVQPhFYWmnQV9zHQQSsM0hOBaSrOVLO6hxtm/AnTA99MKgSBiNn2E
	3/
X-Received: by 2002:a05:6402:1941:b0:6ba:7b46:78a7 with SMTP id 4fb4d7f45d1cf-6bcc1d21a26mr6654294a12.35.1796683210100;
        Mon, 07 Dec 2026 14:40:10 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe3e78sm3192963a12.19.2026.12.07.14.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:40:09 -0800 (PST)
Message-ID: <7879086d-64e4-4369-b41d-b7666151cc4c@pardini.net>
Date: Mon, 7 Dec 2026 23:40:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
 <8IeTV-QQQyyjx-y6fVOHOA@sntech.de> <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_144012_562513_4F8C5711 
X-CRM114-Status: GOOD (  22.63  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 17:24, Heiko Stübner wrote:
> Am Montag, 7. Dezember 2026, 17:01:11 Mitteleuropäische Normalzeit schrieb Heiko Stübner:
>> Hi Ricardo,
>>
>> Am Montag, 7. Dezember 2026, 16:42:19 Mitteleuropäische Normalzeit schrieb Ricardo Pardini:
>>> Hi Shawn, thanks for the review.
>>>
>>> On 07/12/2026 10:41, Shawn Lin wrote:
>>>> 在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
>>>>> From: Ricardo Pardini <ricardo@pardini.net>
>>>> ...
>>>>> +
>>>>> +&sdhci {
>>>>> +    bus-width = <8>;
>>>>> +    no-sd;
>>>>> +    no-sdio;
>>>>> +    non-removable;
>>>>> +    mmc-hs200-1_8v;
>>>>
>>>> This is redundant, as the sdhci driver already reads the supported bus
>>>> speeds from the capability register, except for HS400.
>>>
>>> Indeed; this was meant as a "HS400 doesn't work" marker from a while ago. 
>>> I forgot about it until your review.
>>> The vendor kernel (6.1-rkr7.2) works with HS400.
>>>
>>> So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6a94) 
>>> changed the RK3588 HS400 TX DLL tap from 0xA to 0x9. 
>>> That was only a few months before the mainline port, which has 0xA to this day.
>>>
>>> I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
>>> Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for HS400.
>>>
>>> Do you think I should submit a separate mmc series for those (0x9 by default,
>>> allow for DT override)? I suspect it might help with other boards too, eg,
>>> Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
>>> Sebastian/Collabora has the same (added him to Cc: here).
>>
>> The difficult part is, to not bleed controller internals into the DT.
>> Similar to the gmac's tx_delay+rx_delay values, the "tap" value seems to
>> denote "delay element number"s of some unspecified unit.
>> (and the gmac delays get flak for that exact reason)
>>
>> So for the DT you'd need a value with some sort of unit that you then
>> could convert into that register value. Just having "random" settings
>> of "0xa" or "0x9" in the DT won't fly.
> 
> should've read the code before sending ;-) .
> 
> So 0xa is DLL_TXCLK_TAPNUM_90_DEGREES, so I guess the unit is rotation
> degrees ... though finding the degree -> register value might get
> interesting - i.e. what number of degrees is each value-step.

Yeah, I had a bad feeling when I saw that 90_DEGREES, as it reminded me
of a clock phase issue [1] we had with Amlogic many years ago,
unresolved to this day; we carry Vyacheslav's series in Armbian to get
many boards actually working.

Either way I dug in, assisted by Claude Opus 5.5, which I prodded this
way and that until it convinced me. Here's what we found; take with a
grain of salt, as I'm not qualified on my own. Hopefully Shawn and folks
at Rockchip can confirm.

Going by the TRM (RK3588 TRM V1.0 Part 2, pages 696-700, mostly 697),
EMMC_DLL_TXCLK.TX_TAP_NUM says "Every clock is divided into 32 taps
equably. The selected tap number is TX_TAP_NUM+1". So each tap is
360/32 = 11.25 degrees, and 0xa selects tap 11, which I first read as
11 * 11.25 = 123.75 degrees.

But by reading back EMMC_DLL_STATUS1 (the delay element count actually
in use) on my Blade 3 in HS400, I can see that tap k sits at (k-1)/32
of a cycle: tap 1 is the undelayed clock, tap 32 is at 31/32. So the
register value N simply means N/32 of a cycle. The DLL locks at 43
elements per half cycle, so 86 per cycle, and:

  TXCLK  0x9 -> 24 elements (86 * 9/32 = 24.2; (N+1)/32 would be 27)
  CMDOUT 0x8 -> 22 elements (86 * 8/32 = 21.5; (N+1)/32 would be 24)
  STRBIN 0x4 -> 11 elements (86 * 4/32 = 10.75; (N+1)/32 would be 13)

That also matches the TRM's own formula on page 700 ("delay element
number equals to tap value * tap number", with the tap number taken
straight from XX_TAP_NUM), once the /32 it leaves out is added.

If I'm correct, DLL_TXCLK_TAPNUM_90_DEGREES (0xa) really means 112.5
degrees, and (I guess!) only has that name due to a confusion with
DLL_CMDOUT_TAPNUM_90_DEGREES (0x8), where that really is 90 degrees.

On Blade 3, TX taps 0x0..0x9 (0..101.25 degrees) write fine in HS400,
0xa..0xc (112.5..135 degrees) all fail on writes. Mainline U-Boot
already uses 0x9 for RK3588 (a3cab289f6f, Jonas, 2023), as does the
vendor kernel since 2022.

Either way, if a DT knob is needed at all (e.g. if we want to keep 0xa
for the known-to-work boards, while allowing 0x9 for the affected
boards), the mmc core already has a generic one in degrees:
clk-phase-mmc-hs400 = <in out> (mmc-controller-common.yaml), which
sdhci-of-arasan converts the same way (degrees * taps / 360). Here that
would be N = degrees * 32 / 360.

Regards,
Ricardo

[1] https://lore.kernel.org/all/20221110150035.2824580-1-adeep@lexina.in/

