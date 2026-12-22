Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B6A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NMyIUfIb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCsKqUD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:References:
	In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:
	Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z7gHXdzLE4TSHHpeJsdJEag/rECGFD6UM7NAy90EYCY=; b=NMyIUfIbQb914o
	/z8bUdZG4m6r11x2l3T+ro1sz0k+21JuOQWlFr0mlbheZhutLwic2gyfnB1A65hxwwydbMP2EulwM
	LRE6et0a84KB9fjkBwyqMEPihVycZiADClh++lf9db1Tw40VlCM+sfqUKwQZEDL05bqxvGPtBi2sK
	KwHDvBMBgkaptWKqP74mr5YBpSnwt2zSEowTrUZjofhiu5LucGtMgtd/uPBEQmmbUqNp/LXZS9T2O
	bLGRmzGhSgS+893RraXR0az+N6zjB3whXTsrAu0l4fL8xC8p/B5UtWsyt9B/8vKd6VdJO39FU1du+
	ZfXTAx5LKVLKJQiRS1YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqW-0000000ABpt-3Pcn;
	Tue, 22 Dec 2026 09:07:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqO-0000000ABmq-39Xk;
	Tue, 22 Dec 2026 09:07:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47CAC40336;
	Tue, 22 Dec 2026 09:07:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930460;
	b=WhQ5TMSx6O9TMEtFZQrE0IDuIZU04pNl3LLA8QqXHYs0l8VJKS0GJZaZ7wEBX4l1Wjjx
	 eqh0kZrGncT4zhrAfZqlxcVK1iOAgrRE4dFFpfT9N8rZsu1kHpDtC4QamqzXo04sCybyv
	 mtLP2IYrez8Y6yZ+8N34QsOP4icCDlDnxqwZIJqA/YR9si29HztxzFOc7ivbDfAowI8nE
	 flp2YH2hiESRlSsel/DtUkIlhrsucV766cFefyCDBAdkc2xd526UtcjjXxdFwea5+/qeD
	 GK+QWO+9CDEKWlQ5NMdvPXtQ4hr7KPriQs5//nLtylti0+5eBt/1x0OBBCbbUeZPSVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930460;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=z7gHXdzLE4TSHHpeJsdJEag/rECGFD6UM7NAy90EYCY=;
	b=YsHX8aEQ6J0cWK7IfQnBETNvzWAHej1JEAzc+kh6I4okH0/F1l73Ig3q26rX2/lfpN5e
	 qzy1j9oJTVP3MgQGdx6ZHPj0ygVGffPnhcdhvvVOpT0Zqbsieoopr2TAbB0UyBonMv1sr
	 mfgIiLimhrtfhgSuowFb4uNgZQrhPsehvMHga+lsHuY9Kg2xegG2/7ps1XKAULMBKey63
	 nnVW3y2n9FBmWyjZRpPNW8SL993s0fZDM2U8cG6U4M+Ddf/p/QqXOSaBx2tpHVnzbokF+
	 F/1U2zwa4i+FUp3mLmk5/I/Ojd7PUUcSomppxnKr2yYj/T1F9BN1kCTh1vzZLHbCdDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 980CD1F008B3;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930460;
	bh=z7gHXdzLE4TSHHpeJsdJEag/rECGFD6UM7NAy90EYCY=;
	h=From:Subject:Date:In-Reply-To:References:To:Cc:Reply-To;
	b=DCsKqUD/pFyTpP8VLqDbHHaKc1Sy7H0NvV2QsUkE/Bdda62RiENDMOsAom0PV1eA7
	 du4bAmUaR+gBAfF85WLF8rtW5S8yaH23wzh4D3ua27vatk6DIEG5fTpCP+Mxu7pfjU
	 wjDkUCXMdTVGXXnr8Ax6QG7lhBmd6HWNMOQ8wRVxt9jcdWNIADwhhr8bgAXA3daeJa
	 ZcmOxaroYdlEpHSE/tQQRszk1o3f3uufUughTFtZhYRnyMMWQXuEsalYeit/DAzMZc
	 1FddIq7bfEhEaHfq8mqqSDYk4BGaU3SZ+8L67O25PxywQztbOJPbvsPeqNF4+c0AaP
	 RQb41Gzt0dboA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 235B2566C5;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] irqchip/meson-gpio: Add Amlogic SC2 support
Date: Tue, 22 Dec 2026 09:07:37 +0000
Message-Id: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANk9KmsC/22Oyw6CMBBFf4V07RharYgr/8Ow6GOgY6RgiwRD+
 HcpunR5JveeuTOLGAgju2QzCzhSpM6vIHYZM075BoHsykzk4sQFLyEaARSexlEPlqOVBVqjDme
 2NvqANU2b7VZ9Ob70Hc2QFCmhVUTQQXnj0inJ9BE8TgP8PhQp5igOXXhvq0aedP8HjBxykGVht
 JUo61xem1bRY2+6llXLsnwAHRm0498AAAA=
X-Change-ID: 20261219-sc2-irqchip-d1ed57edca38
In-Reply-To: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
References: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930459; l=1937;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=UZs2vQtuGI9V5mYVUzLtZMgNPBevqTUWaoHsV3fVmqU=;
 b=m+RCsdplo7TOM1WaVtuI8wBowRxCNC7GvbXjqsB0QOk+uh2GwJnrL0AkmJMx5f2Gl6xPrpL6I
 L4WMMaWXkk/BhKVE45LHCpfckhu3Pj9Q7JmM8BRPPKotS4xAJP7Pmbo
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPIO interrupt controller on Amlogic SC2 (S905X4) uses the S4
register layout but has 87 GPIO lines instead of 82. Add the SC2
compatible and reuse the S4 configuration with the SC2 line count.

This is part of the initial SC2 platform support. These two patches
apply independently of the other SC2 series.

Testing: Booted the combined SC2 series on next-20261217 on a Jio
JMSC200A. Unused clock and power domain shutdown were disabled.
The GPIO interrupt controller probed. I did not test an external
GPIO interrupt.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.

---
Changes in v2:
- Use amlogic,sc2-gpio-intc in the binding and the driver.
- Link to v1: https://lore.kernel.org/r/20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com

To: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
To: Heiner Kallweit <hkallweit1@gmail.com>
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

---
Mayank Raut (2):
      dt-bindings: interrupt-controller: amlogic,meson-gpio-intc: Add SC2
      irqchip/meson-gpio: Add support for Amlogic SC2

 .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml       | 1 +
 drivers/irqchip/irq-meson-gpio.c                                     | 5 +++++
 2 files changed, 6 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-irqchip-d1ed57edca38

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



