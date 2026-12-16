Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3960606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GV7ruG8V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Al2bCCp3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=; b=GV7ruG8VRpmQSR
	B4pOJnryNB81Ki3acg3iPTBcaK6o5u5OGNjDHlb1Bsp7xz/aBKs+YPoOmKpB00KK7Nrwrvy0zS+go
	CPgSU6MP40f4YPvIdWhMcj3xeZimgBp7EliWNEl9c8gByLKa3Be8xilMftMn0oFxbA59oqTfLYsZX
	chVZ9QLLpeQQseHQIG+jQv0c3v7H0HLVCgoXLOB0H0gMiX5lYoNnEL+DhlPaJaSCnqMcWG5VO6NNT
	8oXCxXEdwR4kBxz1s19WB9ceNyNTbY8OW5EvpXxrpIAuiXFKOO/KX6YzJxHNp0cG07BZBl+zOx8oG
	dG3+tR7I3h6lh2j+2vZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvIc-0000000F31Z-1dtn;
	Wed, 16 Dec 2026 20:08:30 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvIY-0000000F30F-3WiY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:08:28 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c5272b99fabso3974666b.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451704; x=1798056504; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
        b=Al2bCCp3ZI+Mfjl5GGD07n1LKTqxhMql9vdAZNooKlE/C3s6e4bHUwR7PQWPyz/WcU
         LiAoRJXeWZWodNZuxYrr4iRPVVN5FN9GzDEl8ynligE9V2gZDCJyY0F5zFUnpHcd+7ne
         unLSp/65u9GwxJCCurO4jrAw7840cZbj54AeMlytrIf0C4cWIrS+Aic81SoX2S4l6eZG
         LNWQ8YFbEgZy1OueIVd7TStb6EtkYxBRnbjDbVn/crPshKvckLiENsqzcXi596MwBNSO
         aqQObJuxiThgmt4Rcu6xsV6roS9wfxuozkiWpHVZU/HHkEktMdEcWF3+3Yo/z/NDaKH7
         nTpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451704; x=1798056504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4PW1+najewFBns2TuS2yx6XMeYrFSVrGaTgJLTMemo=;
        b=Qr4FecBcD4CBOZWX09L7G5UOBhZql9wteqDDRo0dnx2HJS6EH/4IeWvRX7exQOah3V
         miiGJ3ls0l1FGpN5vJzuJQIv+qX9hYZdl91MVrH5w8yDkafuilPxninXW64c1P8gj2YF
         2b0zd49DphaW4VMbSQYscSJMORFNJs6KUWW4sZc5S1m2wDAjl/V9w4jxyZfGL6J8Zbmb
         CP39WJWrIgEQHK9823ie0tcEPqrdhKC23It2Y8lnphTF8ID7YaGBoPzdD7wQ9TWLAQty
         8A//bpC+u7L6NP4kklB1VZiB5e3PCYIrcqN3RyKaTmcilFvYhUbfoqqXOAeHfVJb+blB
         luUg==
X-Forwarded-Encrypted: i=1; AL+hErGkNyklo3W0TH0fFMN8aEQgDPy/E5F2hIdF6Plbyr538CoyMmT8VJRuXVOvBunPhPULIYQbFpIBePk4aE+6Rhl3@lists.infradead.org
X-Gm-Message-State: AB4q+uHzC9MeYHtIDz4pZ+AeW6Y1e7ZFuq00FPNOy9BuFIf+BO3mfw1S
	Y44Cp1i6AYbMrhppqyoJH57CqVUirRoTlVevIFHLfMKS3bzMf5SYB7zi
X-Gm-Gg: AZFdTZf/HJ7ex6c/+X5bCpZoekZLU25cUwXyws6NtLJiB3i3tPrczSKj1OHPcknyarg
	cORTmNoSRWi4HSrH+rnaXl6+ZOiQs6yMl22fiQDj2GUn4mRRUyln7Y1P9MHbHvrILlgoDNtGWdL
	u3ugfphnkF1wu+ZfuE6a7GIDp/XBWR/iR8ajTz7sY/gWuc8/fQuFU04G0cgIgil+VljQ3DbbKqF
	UmbEwC7eBXZbbr89YPLr5ZfH3KXMj6e8aae5g3yABehSlpRrLKDcn77/dpJnlRkC7pFzfz1yG/b
	YDrHPvCRpleZdkEISdyDMONKzWlpDqZ08IjLz5RZNw8RK4s8bWfblbVFS/3PEcNYQw1fwEVOWS9
	eZqVlTcwrVBqGxJqVc5lhzJmkFKAw2uYwXmLAzKvv2VMo41lA5ppLHNqBDDe5PYpSmVdcVt/D7L
	H41xr+xAKKTFKBpz+iScpjHiraUQ8u5OOp0WoCpcsngP0+NcyHyrZwxRnsPftkDDMNgJwoIcuq/
	ra0boogXa+QK3eQGT6Okx9xW2GcXpeQAz8O0WwKS/vLwezo4sp7wdHIfccKpg5pkiLXGSWYdOAK
	0D76ZH+8y9ot9crSoO1/b01yTYIyDXGinwO+06ydY4q1w8o4lCMezsvZI85Vy8JrDPH40Q==
X-Received: by 2002:a17:907:3d4e:b0:c55:53d9:bd53 with SMTP id a640c23a62f3a-c566e482d43mr343647566b.31.1797451703706;
        Wed, 16 Dec 2026 12:08:23 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm109986066b.54.2026.12.16.12.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:08:23 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Alexey Klimov <alexey.klimov@linaro.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sam Protsenko <joe.skb7@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
Date: Wed, 16 Dec 2026 23:08:21 +0300
Message-ID: <20261216200820.3705962-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com> <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_120826_925373_5B6F4E8D 
X-CRM114-Status: GOOD (  15.49  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	NEW_PRODUCTS,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On Tue, 15 Dec 2026 10:35:54 +0000, Alexey Klimov wrote:
> Well, I don't see any data that confirms that APM is Cortex-M based.
> It looks like Cortex-M though.

Agreed -- I don't have a documentary source for the core type either, just
the look of the firmware. I'll drop the specific claim and call it "the APM
microcontroller" in v2 so the comment doesn't assert something I can't back
up.

> How to reproduce this?
> Or did you manage to pull ACPM logs somehow?

It's deterministic on the XCover5 (SM-G525F):

  - Leave gout_rtc_pclk gated (the stock state once rtc-s3c has probed and
    disabled its unused pclk). Then power up any of the APM's coprocessor
    peers -- WLBT (easiest: bring up the Wi-Fi stack), GNSS, CP or CHUB --
    and the whole SoC warm-resets about a second later, every time.
  - With gout_rtc_pclk marked CLK_IS_CRITICAL (this patch) it's gone: the
    coprocessors power up and stay up, and the 1 s reset never happens.

I couldn't get the APM to emit a log over any channel, so for the "why" I
traced it statically in the ACPM firmware image instead. The routine the APM
runs for a coprocessor MIF/power-grant request does an APB read of the RTC
CURTICCNT register before it issues the PMU grant. With gout_rtc_pclk gated
that APB access has no clock and never completes; the APM spins there with no
fault reported and its watchdog warm-resets the SoC ~1 s later -- which lines
up exactly with the behaviour above. (That 1 s reset is in fact what I'd
first misread as a coprocessor-side fault.)

I'm happy to share the exact image offset / the register access off-list if
that's useful for confirmation, or to fold a trimmed version of the above
into the commit message for v2.

Thanks for taking a look.

Adil

