Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CA1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lVLkCYNv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5v0rpqa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=; b=lVLkCYNvR9z/4B73sWZYnX4nBw
	/mnX0A/CesbYhqDXuU63CfJ6mqWDb94cINS3ap/SKwfQvJPeyRsckGjxR+clNdBTaZMhlWlYOk9VK
	belPeE1CfTxHMaO9M4WsRFnUGTFrGlfUfOWYb53esTGovdeSAOSkyIztzUMrFjy7TnNKCg3eyXDiX
	kRKkZfMmWCvZ84/+SLoPKAAZbeJDwBmzrUFFcBkB9E6HGhA+RFyd8W7jItc83TsT1sWXFD0Mkgdfa
	c0PjOxrWlb/IAYCeCuFAPsqrzfJ9T4RIzF4rCQQ3YeJc7gSkenyvhVqMD2ewp6L2THnW0LshS+0tP
	qp4jUcSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5Y-0000000FkCa-19XB;
	Thu, 10 Dec 2026 15:29:44 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5V-0000000Fk9j-1XW0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:29:43 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14400495e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916578; x=1797521378; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=n5v0rpqaemiyj7rD1anwnIF5qEcKVHjSgM00dUNuOktmkYKwUcFXG2/B89lRZNa1j9
         0ePgFXddhKzWktRm8Qan9NmXYnJrgxOEW7Bo5GvvD23zlZF/2tHYN9RgBMr1V5OE2YSQ
         V9BNLpx8sUtabguFAUiRoxH7H/ZkkWrE4PPFV7YgwQp2Vdr61r5SsLcYojqOla661Uc2
         l4OvYKqQEfTuusovpSmgTIs/MDTCIbjZ7ZcoxdHesk9txD9kP4EF4xy6XiEJEEzEOLsW
         Q6wg+hiobLy8x7pFl0RcUv1iQgZMmoShtDxdPqftaJbzWuO87gf0FjJtCxhM6i3azaeN
         AcwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916578; x=1797521378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ev6JjlyoP1XPDmejPXkHRl6+itjVzdMLK+AKhG16AWM=;
        b=nuh0mG8nL7Rd1xLBgy/mXJN2bK591SpEeBUZ21kfSXW6gREENmLauhoqh+nAbHnTLn
         qIiusXckAvFPBO76G4xLetpEPG8vR3cGP31zWGMuMqm3f1rMIrpgYxrjVM0+zbALW0i1
         RYiTdt8ixiT3AI1AoHaVlr0QL+m9lClQQ705sUBxEsHQTisnD2IhPlblrui5m8wIBGHW
         Hk5EFNFNLE9KREE+ksANuAYV62ENOIcR/8fPvj57KMlhamufSOrZ1XWgsIf8/e/Puq0P
         GzxbAvUUCGT5aezCbYn11c6QxPBgobbprgRf/BBCK0OCHAZXRbnXrRveosiVf7nbOMcm
         6A2A==
X-Forwarded-Encrypted: i=1; AL+hErF9qPdf8GZTL41AVzgFNM/8lQIfPfA8z0WoMzVHt0kFaq8/7V1cUqxv6U6pj4FHF5+xf9fZZJEZhL0CSNVqxRIA@lists.infradead.org
X-Gm-Message-State: APuU4Z+858R4tuinV1Tlqq89WgHEbafBZbjf8o6lcov4CGV8NLCcpF/y
	1jyHME7T9z7H/MZkexet3uoFrqJXlretOcGq3h2Qxu91rSV9bWJ9nLjd
X-Gm-Gg: AZFdTZdNqeyMcVyK1N5VT4a/euEBHmY3DDQkYVg13tVVoJY0/aN18oHwgHCga7UcW8i
	bJL/8JC0XP+W8hHVKHGKmYYRsHnpNTMfWOVg4wX0anemNjrUicOHyCTCPEbukEqdF3b9xD6UOhT
	LGXrfhPtVIPErtVPGYDVE6paTx0nXnAIyTh46ToHwjwSUjD7E6yC66rxo+MikZAzeESBQmJoJAx
	gENQ1uo+3otIjpXaDmkikewS6wGVSzWzlPtiqKz4553kz+UZbQ5cFcu/nKwCewmliycORmZ295l
	FndKyGvy9Bi2wywX2edERRT8NqYEFjF7bH858zC0mBp9Z4cPUF953y3NUz2nmpbtDgGrx5DvUS9
	INC+8PTF8vl57or/tvPVNk3UcsPq7HkizoC9t3WO10ON4A2GXF1PnoNyX1BoqPP5el84JxBucoV
	hvWR6xwQt/njHdZoE9vaJOwD6UnktbBk6/oZSP+S7J0qAIVeA8yAI1boesrpkZ1ivu4w8kJ8ylH
	4djsN/dwMbtO6oGSFrifCzJtlCuRn+irN61gmDpaTco4Hf971QUFmx4USMHzJ9qDaWvAbmRudHR
	5mGKHELNpZmS7yc/Xed9xRDdlZDOY31KuKQyK79zA8txBrGQWsOJPXzlaqDRA60dAAShgg/yqfg
	X
X-Received: by 2002:a05:600d:3:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc155dbf70mr58381795e9.26.1796916578046;
        Thu, 10 Dec 2026 07:29:38 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:37 -0800 (PST)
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
Subject: [PATCH v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 15:29:23 +0000
Message-ID: <20261210152926.355111-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072941_424144_3A46A9B0 
X-CRM114-Status: GOOD (  12.52  )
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
 drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 6 ++++--
 6 files changed, 21 insertions(+), 12 deletions(-)


base-commit: 1f6b42ff9a6d50b4fdc385a5b0ad2c7581b50fa4
-- 
2.53.1


