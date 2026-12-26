Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE12C606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hIzdVWa+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCwO5YHY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=; b=hIzdVWa+UPk7qrLuMS++yOEuCW
	DFTJ7m3AlzUH15sxh6h1mX0QvlXZ2+C2VLeavAnllZ8Ov+NhvOUmriMxkIEAGsP3eKtrLdEORdUmg
	tVhFfdAx9q/SKptUNWpAjjxWIb4a1YChGmpNRuHOi48VnOipU5dpLat6amzY5fdGSLq87eD7M8WCr
	fjX78bYj9d0jdx3nVN7LOMTwijEJGMRGhseI3lN7xkv/b4NZTE+Gx+vU8D9urS6Wwkdw8fCsWLzM9
	AGpLOZHxMN7RGVQan/5+OUqhCOD2EgrWxN46LsUdKxji3iDu8lrkhKMsUQ5GoLxsMnr/Cv3t51Ozq
	vtyspzEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6e-000000000gd-0s6c;
	Sat, 26 Dec 2026 16:58:56 +0000
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6a-000000000fn-3Dai
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:58:54 +0000
Received: by mail-qv1-xf31.google.com with SMTP id 6a1803df08f44-9265d3719feso22283966d6.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304331; x=1798909131; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=bCwO5YHYNhxmsSqrqz/hALEIgY50NlLcLEREMTiwHtBPJVvlkN0WqXjRgwG03HnFMm
         InLxVuo5aR/FQWd4LyhZF3ri3Qmu2fIgbrkDp+24mj8AR7OZy5mYv+L71pNCAkzaXT9m
         vw3TgMx3ikmv4ocviKthqaoSqZQZ/b6zdoLHnwGSNoYOWWB2FfHIwlyzvfLlP+x8h5q5
         Wpwp4BBsB34uJApPUFYIYdLemoaVMcgiRBInV+CwCzcNzIYW1xlWQi4mcOpbR8wRogA1
         Sz10YP9Ex6aOQD7agn7v8p/MR3v+k7bU3ZLKRkO3ZF6q02REvhCScB3ownGYY8u5K1xl
         Stxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304331; x=1798909131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=Ji6k+fX0uG7e0g75s7/QI/xuMc6+01Jy0To4MiA1PDGW+w45/aI3ViDqolys3xF5yz
         GvLesz2/tJtW7TJGW4vMOuufXlTOP/qFht8qefUR6DyU1iIfg0epF8sop/TbS9Sbbrkk
         bG0GuYpm4u5Hy7xBnhh64dLRjQ3zJlFShitLY8RiQIija64X2/Npb6kJvqe3oB1sDXxN
         ach3QBrxKAvcnD2Hnscr5bhTApqz16Nup38wmntsVpa2KCq/XDfRBk3UDXdQQXu5R7r4
         GKly0DejSl1idHePCfJTsEzZsWSE2yoAVFApzL2wu4qWXaPblqaHBlR/NuTmHFul+WcR
         GJuA==
X-Forwarded-Encrypted: i=1; AL+hErH3BFtjCkP+bpp1H02iz03bFcI2+PLKWaGg/fB3NJR5pm2n71AQFv3Ff6CQuIe9VVHaXZvV2kfakWBAYTlVUPLq@lists.infradead.org
X-Gm-Message-State: AB4q+uHmzW/MpmyrV7nRpZM5pZ+RpM5PT4B5M6TN7lYCBciTdRwnMITH
	mews5RH3I4kF8afjdM5WIE2CT8gB12H9FNOH5WKmTTyip9JtLvsdZkrPoJAo8NRL8yg=
X-Gm-Gg: AZFdTZcRAo7UcBH27LB8AWPSZo0E+hS/jHz5H5uYUzBmQ/ypn2mAzGhiKp1RRWB/j0K
	RsacFY7uBOaZvVKVJsdl5yrBqo2iwhYWpeugOZrHYDimCdEhO2LewcaJV+o/Ie3ABbe+MHn8QJV
	xWca4Fn2nSmN6MfFxsb48QoNl3U3LElm8GMn08RO//RB5gicl9K2+MZ2ZWDMprDRajMkOVf+ber
	R1AUZL4DMiVs7YLcQG8zTvQp4od6651daKH259ZStk+DlXLDoG6pTRJC96R+9zTjZTTu0B/Bt+e
	PbQlCjyxhUXY6GSd4QIfs5Kr85HJTWDPhpSHnyWqmAGEm/6gw128Jdn+YAZcTfywmtGJvlmu+n1
	1d0xnRsYJFxMN9C2Q7AyNXSkyR6cmxX2p8sW1xQYaMU1bwhQ5E3iiCxtRq7iVl5hc2wEAz9weOe
	almIypUT3FtbtGPgrovcWPGUaPltMwykPo72Cxp0Ubx7Knt2PiYI8/BE8EIT/IXMc9Z3YZr/ALq
	oaBhB54ob7j1XiE0YNXja95jNE6Hmbu0SLROU+SGrRF3XALmCwbm4xklOAfb3hx9cF5Zf0Kw38G
	3R+GuJvWFjUxhw++XAh0aNizWKEaCeIe36AFZ9luWBMmrL7v1h6G9qD5LhfCfhP8/v6/nP4oPMQ
	X8NF24jGg9sCpSBdTm1KwHfmVw377eMaOdIMJg2LZjRHDUNFFnLVftAheHaLZZFu76D4t4MsXHo
	BJJfEtE7Ji2qM2eBMeQJ4IFkSscgv0jsHu6xGjF4Jh7dDx+IcjLFJ3hMpFtR2aggeaqcoL1hCkS
	AQ=
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr274138966d6.12.1798304331012;
        Sat, 26 Dec 2026 08:58:51 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] pinctrl: samsung: Add zumapro SoC support
Date: Sat, 26 Dec 2026 11:58:36 -0500
Message-ID: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085852_907372_75164BFF 
X-CRM114-Status: UNSURE (   9.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds pin controller support for zumapro, the Google Tensor G4
SoC of the Pixel 9 phones, and compatibles for zuma, the Google Tensor G3
of the Pixel 8, which has the same pin banks. It was tested on a Pixel 9
Pro XL, including system sleep, and on a Pixel 8 without system sleep.

Trijal Saha (5):
  dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl
    compatibles
  dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
  pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Add zumapro SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 +++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 197 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  38 +++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  12 ++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  43 ++++
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  13 +-
 7 files changed, 340 insertions(+), 33 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0


