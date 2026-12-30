Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6A6606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+SkwFdU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XM3/DkJM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=; b=X+SkwFdUeoXhIKCLNGub1asyMI
	KS6uW4+yJzLcIOdUM6WZyT6WEb3ngROnL2GjXh5h7PCYNAFnJMXqL+7gN8J/tyaFIixsH6oXwd6kn
	UsSYz31qm0iVNOtXkHu0oH2xr9pwlffIOuVpXWRBI28nEEdVuFNHGcTxlrpbKAIZdwEatOsg/BlXL
	8N/4eiGvvsfUDcXQphUWZ2ar2DOlTrVtsnf2vHqkxibFi1rwDQR+PzwA6YWK+ACR9rPauZMGwTszx
	oSPUo+hTmodLX4cmq0JsLvzIEMNFCPZP9RP4Nf/PAEYUaXcdaFXx8zP49ljQvMMTR420l09TWtukc
	cPHnjzdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNk-00000006IWZ-3Cqz;
	Wed, 30 Dec 2026 19:30:44 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNi-00000006IUE-06jl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 19:30:43 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so50687065e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659040; x=1799263840; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=XM3/DkJMgXH9tIqqSxt2p4VPofafMohCsbZal5Z35KHtkB+MEoX4WGReEyvabHnCaC
         PjEIruYRzZ9YzPrcQh9GeAYRNb1wJqdnhCWnlo8OKqqWEnJZ4BJh0tT36BB3flrafK6j
         VmUU+BplTjmfIgLYVinG4NIJB0kG6FwedCZyNAcFEDRy9RSzN1j0RBlsb48FL/ew2XPX
         Ffk1V/8UqjORTSdZmqhsBM+gzo0YwEDXvxrZIaRuLR3VvPHi2VvVzdAqhOiPbCabLSc4
         k74/cSS+CvUO27ofgEghHwpJhA4uGlqZIRP4X6VoFa7Wmh6dSAXUlpa+mexFJZvax4mX
         Z9oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659040; x=1799263840;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=e8l78Lyy1X4B/GWd3Uq4IxkblD9S5jA7/AiIT44wseFpY6x8YNY9GLJ9aUnXVcIAl2
         mPkJcY9cRuIdAJjEQ/OUus3M8lijKQ8JuamI9XXhzquHJ1j0ihzG0eH72tR+0kJ/6eak
         zXmFwHWSGNVRl/s2wXxceNHpwLE58HP9xV8Q0n6s0rMsLQgdRhkKuxbaxT1AVo4Ndcd3
         gWaXB8pHXFll4/uluBwunbJc5T++6MVnTadKb6HHCf7gA6Q/ot4uwcjbCOK/6IWRmD1j
         8v8HMlvGpSInht6nfBj6hzRUtuELghqDwjl81gquwR/ba2vHozAV0KjhRPsaE78l/+EM
         aMzw==
X-Forwarded-Encrypted: i=1; AL+hErEO8mi1b3wWYg+sJ/v5wAeHVlzjVgUWs4/l58p/HY2pxQ9EniysS5hhFG0fBakUXP/KDqIpZE7mLkIf1n0nBVV9@lists.infradead.org
X-Gm-Message-State: AB4q+uFP/GWoNtn2XXWOOZFHPRVWc5qYRgvjlL4bTVL3i5eh5Y3CmUbi
	bHzUXsACRC4WRgCVNB6lUAj7FheMLNXSmp+uax2SjcC81AXxun/Uvi3D+vchd5QZDTk=
X-Gm-Gg: AZFdTZcCWUca7bm6nCa3rAx6oVNXKMW4pU9cjmd3fPmgvBIz1uGSBSqavuIHIxVDiT4
	Q8l7IR5HME0JrZl/ccllmxmCERWSXu2Di7voYGhBdesWIn0qmR9HancskfUh5n6mSUsEKBKicwZ
	2gtuzxfDxO9Zdn1mlIwIof1Rt9x4tTrfhOGLQe1y+3WyUNdnu1XOayuwBUGFXRip1+EXfci1S+l
	xULEXNoRDvPBCLJYiKTYqUpXdVNGx3v//YJ01GBogKtPp9CNZVnhWYYpt90N4y+hLibxm0SYmMn
	TK/Db6NMqDwxgHh8IisERITS8N5ZcYsxHmx1DypLX7Jy/eXylH+/SjVV9Q/dMgQxKEqq/5EBbP1
	LVhw9dwf117N7fZ7trEf13lEr/xBrQz9o9+snqItGg9+qigB6A1NlIzVd42eYF9wf6VvuRUz3EG
	3DbQWKIrRq9dhcFb3gSjONivR+9HvCiBvOG8wujnocs1f58Q3tPZ76KIwK/r2by3jUdqv+pwsOV
	n3KjSn/gUxIuVtWyjPnRgoyPBJmgmTsqfVV7Xyw/0WI+KGNfueVs2YzC2TzvXZKmmh1zX8z9kuj
	TJCZsD8VEaWM8ogDKzLoPhud4jJ7pTHy6x/qDxJDMO0V0GtV8qxxP/y8Qs7SoGrUU7hh/Q==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr471661055e9.31.1798659040155;
        Wed, 30 Dec 2026 11:30:40 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm892950185e9.9.2026.12.30.11.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:30:39 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <87bj6a4vbc.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
 <87bj6a4vbc.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:30:39 +0100
Message-ID: <1j7bgqsh0g.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_113042_085190_201DDCA2 
X-CRM114-Status: GOOD (  12.98  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 24 Dec 2026 at 15:17, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
>> --- a/Documentation/driver-api/clk.rst
>> +++ b/Documentation/driver-api/clk.rst
>
> ...
>
>> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
>> +rate request made to it is passed unchanged to the parent if the clock
>> +has ``CLK_SET_RATE_PARENT``.
>
> Isn't this colliding with the existing definition (clk-provider.h) which
> recommends to initialize the clock rate to 0 if there is no
> .recalc_rate? Maybe this kdoc shall be updated as well.

Indeed, I think kdoc is wrong here. I'll fix it. Thanks.

>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome

