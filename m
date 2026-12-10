Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519D4606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZCMe0UII;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSDRqTxA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=; b=ZCMe0UII9iDHL6NUpy+cU4G+cK
	npP/22CQota7J8tOM1tFmRCTnp7al5Lg8jRF52iPbkXboV4MvOMtse+6hcqW2eiArEeg5oMZ0trnU
	y7YbZ+f8vM8A1cxL0aist5/jW5AzXqQP9XpUeiYVqBSYLHKj4xm1qglZiKqIe+EPk5Z0R/LqconvS
	yFsXANtxyFUbxtMw8x7WaSAVHeGWOAaLHuC0F2jptQYE3zeILq4FOcJ6dNqTlzra51Mwk8E1lkswU
	mkPiy5dfjIqoKac4py+KLeEME1k1IimdUq1YCQHzS6neOKGDajsmGApP9U1fKFSEDwpqRhls7iJYm
	1q7z0PZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiql-0000000GILu-0yR2;
	Thu, 10 Dec 2026 18:26:39 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiqg-0000000GILU-2ONS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:26:37 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso30863f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927192; x=1797531992; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=QSDRqTxALUnW7GpNtoIbi3SStG+xcZUiK5YUTzkb33ORJbjfUql40gN8IxRB340hqF
         1GtaLegmwSvUM4tVQM47/bYTU+d9KGty19tAIvfGvpGojBiB6pg/AZurqwmIYPuH1LyV
         2MkB4WDPbO7Wt3OR/qaXlDl9fI1/e9SkXBc+djmHmps8EyfCpBDz1DeVP3dBeyV4NwO+
         y9oiI5FLpDOhLTA5ZHWN2l6kORwH5RbNKI4X7eXE8D1PMdPXx16Yxv7jHCOjCh386nBp
         9NWpqMjYF5GOZzuUSbGkKf9xuzPiMrHooa69UO1e/uQe5H00FBqN9S4asWgtrgQj+Ufo
         XnjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927192; x=1797531992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6lJLlmgJGIJ17IZRE6dkkLMakA7p3BexW3Ma0tMLOY=;
        b=v4StDvtRW0TWJzDSWTDuBaM/7Um1K9j7aXO52eseZSuu4CjUnbKjVqfttZJqxYr0XH
         h68hJWA1fPnMPVHk3afLdXJjSmM28Oy3FkfLnbTBkh1IsQv6OcnjBd8QJXxPiJiSoWkf
         CTmXevcSmPt2GAyKcwzTY8mdoLaodwKK2pEcVgNxG+bxNdRprhLpDlg5oc/2nbMkijr0
         s1EqKNH7QVnDilnEMCPSoith3svOOXRnRJiq0aJUwRUDUBpDqzye+FLq9CiuBcDFtICB
         sJ5aIQfhILclgOuqyx3BPTgquPy2BoF+cItBoKJe2q4Xn9+EhbowJPH4LA8pEm0zcNRq
         2Z6Q==
X-Forwarded-Encrypted: i=1; AL+hErHx+IeTqxeTud1jLvqvZYU2hFXB3HcZNd0A5x+lkLkVkbh3p7k27ZhUrzVMgvQ+0+M5+mWADNI/fHNJKYE6qG2l@lists.infradead.org
X-Gm-Message-State: AB4q+uH3f+l+aw2vS9T6RMZ568jUnYRs+yVHpYaLbn6Xwvndmp3rpVlD
	MR547lDWicAoXSnRxgr1VEEfCE64bW39GBCtWMMLZIkZ5zVE5XBwc/jU
X-Gm-Gg: AZFdTZdnO2RTCCX5YyJrUC0S4K2f9OVzrSFLS12mZJt2Z095nIFM+wS7gDEiiwgafbO
	z2ZvzaaAON0DpBAeSLILHq2BrSntYKA8dISysYac3ZghrwwZoDnJzRRC33qLHv1y7jfNMkQ0kJ7
	6PI+bxs+zh2S6Cxhxdk+w79yrswx6fGBgBYbLnQp8Q2xTQcVgzJH4y854S+rkGcYmbwafc8ghoN
	y+wYMPp3eKstcIBIUfWVmpHRXd4UdQXveRsyQdIZ70knrTpUcZXcxY45Xk3QNRo3BXHAo/K3sJ5
	F4CACCoBVEzZVyovePVdKN/Q5NZ/4irXYD3f0gaw4uXPqPDjvRrWPHa2YpjUdlFy/VyKdgk2q5u
	wjKpOf2beolahlxPCrD43hBY8SlC1GfVxjcmZDY+9p1PiUh86h/BZcAakPWCFkIVU9nJNs8TeLm
	EccksYZ7c+8bylWCIMlpmdVRS0BpDd3LJ5O2OcE4/IBToLQNVzHr8geUHwudGW4wlBxHljpCnoc
	r5W7HK3OZ2tuJcPd9FonZe3Y9B1C0hEWvYMdoI6l3JPb8qxnv1a0SNJ9wQ6+KLj99Nto/YjlaVq
	ZA1ygNGL977JfrImYPM2u3mYH1FZoYFQ1a0Pb41dWNzFwyodP1htRyA=
X-Received: by 2002:a05:6000:2c12:b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4e33acde53amr202208f8f.5.1796927192349;
        Thu, 10 Dec 2026 10:26:32 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:31 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:16 +0000
Message-ID: <20261210182619.377618-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_102634_626247_405FA309 
X-CRM114-Status: GOOD (  12.47  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
around that, the A733 would need the same, and on both PK is written
past the end of irq_array.

Number the IRQ banks from the first one that has IRQs, map them to the
hardware with irq_bank_map on the A523 and A733, and drop the PA
interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
PD, PF and PG) then needs no made-up interrupt.

v5 RESEND:
- rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
  carry the V861 context
- add Chen-Yu's ack on 3/3

v5:
- rebased on the pinctrl for-next branch (Andre), keeping the V861
  irq_reg_base in 1/3 and its minItems: 1 in 2/3
- 1/3: add Fixes tags and Andre's tags

v4:
- rebased on the pinctrl fixes branch, where the A733 no longer sets
  irq_read_needs_mux
- 1/3: only start counting the IRQ banks at -1, comment the A523 and
  A733 maps, and explain both in the commit message (Andre)
- 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
- add the review and test tags

v3 RESEND:
- rebased on v7.4-rc1, no changes
- add Rob's ack on 2/3

v3:
- apply irq_bank_map to the A733 register layout too (Sashiko)

v2:
- give the A523 and A733 an irq_bank_map, and drop the PA interrupt
  from the binding and the A523 DT

Pablo Mazzini (3):
  pinctrl: sunxi: dt: number the IRQ banks from the first one that has
    IRQs
  dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
  arm64: dts: allwinner: a523: drop the PA GPIO interrupt

 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 7 ++++---
 6 files changed, 21 insertions(+), 13 deletions(-)


base-commit: 04b93ac5f0824e34715cd00c05785ecd149cd88d
-- 
2.53.1


