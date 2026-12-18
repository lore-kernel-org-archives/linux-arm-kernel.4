Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A960D606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 18:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XK5Idqnm;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dsIrH4gS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=; b=XK5IdqnmjxtR1mrJC78kbVPMJV
	BWAtriU2iujmTndp21dfVRGmZ3hzK0YC4mWLcrbQBZsFK3EPb5Gj+7dx93/E21hO35v1IXCJY+fQy
	pfZKjwp9lV4DQdkzpRTD544DyVyjZkJ0EP6whVEtU2tGJ5PT8rL4hUVWDE5Psmw9rJFUW2sLXEYTA
	6jKjjQNwJ8FxJ/H/Qy3LJq6IZA5Z5p6Kb/X2payrAMtwZfP6WJMH018d4SfjZhK6ccvU4X6jFX+jd
	bUWJfs7+phvzdL58PUF67r5TNCtcrWqRM2FNg5EDQfini4gftv4X+l2KEHRHH9x3pUKCYsfyAIwWz
	+GQ0yqlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecN9-00000003LXr-2QDD;
	Fri, 18 Dec 2026 18:08:03 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecN7-00000003LXS-0G39
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 18:08:02 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f04bea9a93so17682265ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797617280; x=1798222080; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
        b=dsIrH4gSLG0i3PpYKsVOjJ6ecmCgkYb+KNFM40uYlWZN0LweNsYnY/3o2Hp4ykHMt1
         weXRnhwFlT7hZeRp1FjGIjYEn9rrGv1f708Bg4JKeI06QiU5gticGBQRPv+zWc3QLcRR
         9aTKOeesOKAvMkSFywtnBz3FzibwloMits/eYIMM2lXfTd5zyTWOHb2aZQjyYVsMoNLB
         0CDWj7+K+WCVD5blTNsTDVpft69m5pGVIFDLU8Y6URxbrn0nBR/WNIsuPCdFQ8jPJIp7
         sg+Z2j129B5noNrsKiwVu5ZAgKcKYcqhggNUFUx1JXW2+ePnq352ePTTjaRzLiz2lbt/
         lIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617280; x=1798222080;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
        b=feW0CBB813OW1Rz5PZrVoUdeFkN4tLw1VPpgPmFrk6I04MO/Ao7YVdonNFqOE/Sqy0
         UzRn+J/khx55Xh0YJ76YySZUuZ/xbIBkhY5DXbxHSzAB60GVc9jYzttW5COQoX6kFY3G
         Xc8gSAq+55kp2eJcs7KIz5fOsnOu3Xu2tPa5Xf2lmTHl2goLXLVWJ/TEyYHAeht/AKGD
         HvH2jZjdmpTkXWqCrLAIe42dbTw+yjX0Oyv9M3uw4rYJsd/lerXyBXD+M9mEklMJRChv
         ecI/YQOCVtC0CEItPmB5fkbzNneChcldEd+N0NHvayx6+SWXF/wunAnpzQDLYLB8TO2u
         xQMA==
X-Forwarded-Encrypted: i=1; AL+hErE6+rPVwy4mv4P2AtZxBkyZINJ6kc2s8uLT0ePI4TCpSe+mA+uzdhn4c6cl9CyDRo5cDNgsnaxlEXod6iZdbDPI@lists.infradead.org
X-Gm-Message-State: AB4q+uHONKVbd89jrwsl/Ri9VXM1qCEUQUqzHJ4BLnXAHi0zvgYfEmCy
	Sn9W5Qs6Owsh6ByyqkcSbnOlcV6IufwAtH4zrDxUtNvl2/TXwd5dF+Crltk33eMoyfw=
X-Gm-Gg: AZFdTZcgz3DiA88ueXc+ZbPf0+FUrJg2xXowZ1xUXJTj5RY+LutNV2NHVBkHhGOyYbC
	PVFTb/rTM0Qf+i+HnhlNiPPhndirLtlMb63KVZzroqr7ccDPk7khLzrjCAjDV/lwzv7YoIGZogH
	dSJCE4J78mF8EekwO0xwalXVqxvZFEjmQz0WiBfBVHK3rwZYopmVDaRdmV3leiD5qJk8Z+IGcwb
	L0U4TczFCicw7/J0N4PM6F+ZnOwzLiGR1rkAgrlFHPia5skbnPeMquICQbfyvfKCqTh2GYHnymm
	2RkMQLYHtbU+UHbq7f8mb4LpkUy/dWJadQpLQax2hMod9IFyOSiT6nlx9nGpcLgO3jsG6oaK8Dd
	wy5LnIHVC0RCpMHWIgDfrkH2vi4DVE+863mHOIy2kBZ4M59DEX6LvyvZwUen7Tp+AN5SiWmJIHl
	w7z0JUGI0IOuN4WnivZ7978qphLYnucES7CsZrzzqJZZWMJQgXAIgMYxdu62mxKznLq9yqOTj4y
	pCCfqeHHIL/mXgbeOMmRw254/fLZ/ZL9nT6hlj+wHMtcn1I6EmCFF9aBmjwnP/4boCLC3eo/k1h
	UcEAPwhKpTFbOx0JFXmyTvpzpx61JLP0dxvd5kW1UdkHeJo=
X-Received: by 2002:a17:902:f64b:b0:2ef:f0cc:17ce with SMTP id d9443c01a7336-2f548b6e5a2mr64579865ad.11.1797617280181;
        Fri, 18 Dec 2026 10:08:00 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509ba0d91sm104056585ad.53.2026.12.18.10.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:07:59 -0800 (PST)
From: Kevin Hilman (TI) <khilman@baylibre.com>
To: Nishanth Menon <nm@ti.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
In-Reply-To: <20261217204730.iw4clkc47tqdfdox@unsent>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
	<7h1p7flut4.fsf@baylibre.com> <20261217204730.iw4clkc47tqdfdox@unsent>
Date: Fri, 18 Dec 2026 10:07:59 -0800
Message-ID: <7h8q1mjwcg.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_100801_101537_AE0FB7E7 
X-CRM114-Status: UNSURE (   9.52  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Nishanth Menon <nm@ti.com> wrote:
> On 08:45-20261217, Kevin Hilman wrote:
>> @Nishanth.  This file touches pm33xx.c which is under drivers/soc and
>> maintained by you, but is really about the legacy devices.  Should I
>> update MAINTAINERS to add this file (and wkup_m3) in this dir to be
>> under the OMAP2+ entry?
>
> Kevin,
>
> that will be a good idea.

Thanks, MAINTAINERS patches sent:

https://lore.kernel.org/r/20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com

An Acked-by there would be appreciated.  With that, I can take this patch
via the OMAP tree of the soc maintainers don't queue it up.

Kevin

