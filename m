Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0916606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tclCDNUs;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=JKXEUm31
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=; b=tclCDNUsTc6kTG
	frD9YUJARu2ogRvdfR9UpJDnZeGDs+siro5li6RecNsQHJdsUNM/wXojzGG20Og364lkgDp15MB/G
	/O+NIW8pFstWDeZP8NK9ANQDfSniiyf0Pq0gP6W3F/ZjT7XXRgEzt0tOtSSGMAQfuavd81umK9nHy
	X5qoxP3wWpgJbKpqFzKgejfmYduqwz1yrp+nu+pqoH+1CVgvjg7H6/ACUCpI82tTm731ziHxcyUb+
	J15InmBwBQ6vwVo8/4JtzaV8dgAOadZeQt7//VBhf7D72GjMMtq4qV3i/8j76BmW7WZhtCxpUjiLM
	cMW638l1Xl22KzPlhKTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaarA-00000006GIZ-3KqL;
	Mon, 07 Dec 2026 15:42:24 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaar8-00000006GHo-1rSt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:42:23 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c52748f6330so372261966b.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796658140; x=1797262940; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=JKXEUm31tC0UcqFDfnfYOwmuKDr3vDzUW7+fq1of/OsXJuXfq8ORnNP+FmFeGO74iZ
         EPS/StfpQQOtqsddc1lbcPlhPrO+HHbJVFM08rbUupZsZVXO6uUlYyLhIb1XpaBd6im1
         6Jb2MuFKIaXQbeMoff3ZjqvPwB8GNNn2RQwmghJl05qGTX9D7f96It/ka4jqJs5C/MP6
         IpcgDuiq//eoexKP+g1TPnBs86arruBuJbEkiVcsjT2T0x0ufBlCErYXz7Z2Yzi5x/1l
         y0YwLYcQb3Lxh9fM7bDIYYYjogxbIpyMAliwiAMZuF5DtjthWX8XMcNb/gq0kJo4Rr8a
         dnpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658140; x=1797262940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVut2unLgAx07kgKHS85raczb7qEREdo2/z+BNJ4gK0=;
        b=AK9m1bZT1WDO7exvrjmwayDgkEWhgHJlPJPL0jYt3SlySOQQIVjjQuGwBs1d9y+MpF
         6lDGzzpMzNCiQBQEcTwber6+f4zVJVLYk3S4kgXe8+bEEQ9tkOhJSv66rFp4qqMmlDah
         qkvCU2h2o7Rjp33GrEhWsQ4OjU6ZfHRrQAjNqaYtWybcIhcBQ/KsRb2jvxzsOHtsqCv9
         gWQooCwLliI30U4Iws7LvQwmpS5in8M38V0SI2A5O7Wa0UOr5YaTASgIVrCwwjLe067h
         /TgPU4q1XYv/chWo72nIz+BUGAn/uokY0zVvng15jFUWYzmFLH2CVoQC+PXebdFDrP9F
         hkSw==
X-Forwarded-Encrypted: i=1; AL+hErEbQIHeKAqp7UfLVWuYC5bzq0oUzAJu+Zc32j4j9udZJGRPfhPmHPiioKFB52ssTF4k2ddbEKhTMcdPq7JYrtaC@lists.infradead.org
X-Gm-Message-State: APuU4Z9r8xLe1nYoTc2eDy5y9dNA5EiQ04SWcAXk3SyaMHXEp2au07qM
	PaTrB+RaGza/EGgymYHMXBHhyFJiodDsOb/vzBe1PHhjN7cNwlQ62hU1DuKvAhrEUA==
X-Gm-Gg: AZFdTZdmnNXgDH38DJRst55U2stLjAE3GjBSZ27ndTOtsj9eNMyGPZyOHOrKNH3vkAF
	yfV0PFAC5ogE85ZJBDOUj1RNFd/hMRi/ZqnxCES7l5u0cXwrWyPfO5599a5GwX7+3RSobusfgU6
	z88dwKVlbWcdmboDmniuwQMnbQlq/e4X1WhpOlm4I8gtowduWlNCPPpqMPk58cG7nDkbND0QJ9x
	F9UtG7T9WkY0JYVUfAOABORzgBbUGa08O7kJSahSscdagyy5aqnijy0ZaYz/eefvIKVt+Wh1h7o
	k7Uzi1VAARtAO8qP2TTBm2MVTGqJJUBBDGW6IFjUSesBc60sAYxHhdJu/p3+IxsnLovfHlEuVt/
	8dvonPpOGKY/gtIcHdEoo1DrSpDtr3CTxbUI4syrmc0NdHKm3kiE02QEiBi7SRDRyrPH2wbU+kP
	aHsXrjzwocZa/bJLjWXKyIFiVHeKZu2kNVOvde8B5U12rAoc/InoyjJErJKKsezsvK/Rdu7gWc7
	bCQFhsRgu3j9uVcan2kAviiUZ/U+tnaKlmGhH+6PVckfGZ0RI9axvpvsp5+D06VR5QW7LupD69a
	YJG78IVksF6VULMF7XzS7pNK94w9j/6a0ckFwCmfmk1Y+fKFMcJhGUnoV7LDsXrSZSsYgKUU8Gs
	IJwFGYneHh7zGPtummOQBtkik5Ja7SQjSbvo8py+62K3oz7tUAi6GS9lQBCcLLVufqWWiUocRvB
	i/
X-Received: by 2002:a17:907:3ea1:b0:c41:21ef:26ef with SMTP id a640c23a62f3a-c5262204ddemr647915166b.20.1796658140552;
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64e0fcsm428765566b.82.2026.12.07.07.42.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:42:20 -0800 (PST)
Message-ID: <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
Date: Mon, 7 Dec 2026 16:42:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
 <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_074222_533744_CE83BEB4 
X-CRM114-Status: GOOD (  17.51  )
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

Hi Shawn, thanks for the review.

On 07/12/2026 10:41, Shawn Lin wrote:
> 在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
>> From: Ricardo Pardini <ricardo@pardini.net>
> ...
>> +
>> +&sdhci {
>> +    bus-width = <8>;
>> +    no-sd;
>> +    no-sdio;
>> +    non-removable;
>> +    mmc-hs200-1_8v;
> 
> This is redundant, as the sdhci driver already reads the supported bus
> speeds from the capability register, except for HS400.

Indeed; this was meant as a "HS400 doesn't work" marker from a while ago. 
I forgot about it until your review.
The vendor kernel (6.1-rkr7.2) works with HS400.

So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6a94) 
changed the RK3588 HS400 TX DLL tap from 0xA to 0x9. 
That was only a few months before the mainline port, which has 0xA to this day.

I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for HS400.

Do you think I should submit a separate mmc series for those (0x9 by default,
allow for DT override)? I suspect it might help with other boards too, eg,
Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
Sebastian/Collabora has the same (added him to Cc: here).

Either way, I'll drop the mmc-hs200-1_8v from v2.

> 
>> +    status = "okay";
>> +};
>> +
>> +&sdmmc {
>> +    broken-cd;
> 
> no detect pin?
> 
Me and Kevin Zhuang spent some time on it, as I knew you'd ask. 
I tried to explain it on the cover page:

  The microSD slot uses broken-cd (polling) and no cd-gpios. The
  socket's card detect is a separate mechanical spring contact, and it's
  unreliable. The SDMMC_DET_L wiring itself is fine (GPIO0_A4, external
  100K pull-up, [1] page 24).

Would you rather I added a comment to the DT, or to the DT commit message? 

We've also considered including the cd-gpios + pinctrl _together_ with
broken-cd, but that seemed strange (and the driver would ignore cd-gpios
if broken-cd is set).

Thanks again for the review,
Ricardo


