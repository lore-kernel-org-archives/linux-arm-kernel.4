Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CB7606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Sd1hDLy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIHbAy5F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6LuLRb9YJeq+Sz2uGLsLrRwWZXVySuM+R1S4MLrcgC8=; b=0Sd1hDLypCgmDAWmXmQXkZccbA
	Dn61XF4sVqR7hB/vrAXUwg0EYdyr61OW5llrjTi/ZrzJg27jx/cJ0ny8Zre2mnQ+Be9S+hYj+5UFe
	wcHUHwkZq0nR7WSoDpUReY/Sz+ZHxCvKcbbsntNbiooI41jvVRLft7tRp75iv8wE7PBl9uFERP5dL
	9kBt8w9QqNTFyWcgcoL/R+d7rjS7yh/sbPLa9kkzfx4DZQ0HnRYqpTy5YJTcazXbAO1BD3PEO4KP5
	ohrzQgLbTtuPTyr/iuaEptl1CU6DzJv2aueUMO1byK9ApKMk4EGx0mrQE7SoqSPZRraThQE0D6OfU
	Sf0MTajA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesCW-00000004dax-35l4;
	Sat, 19 Dec 2026 11:02:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesCV-00000004daQ-1240;
	Sat, 19 Dec 2026 11:02:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 98526406E0;
	Sat, 19 Dec 2026 11:02:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678126;
	b=qpyT6/+TWaKT6qIZqhZZ7jGgCR6uf589nu23JmtZhnHRe5cWNMGv0Wv0KjAngKU6STdf
	 SlrL58/6XChN2gSDSjEV652ZfhOnl8bacJH45h21r944+531PPiKWWU312Cw+nQpPRlMM
	 QU2Dd7T2iCJdJiVZfarDv3sDDLy31y+MTQpFIIXbuKDkQD9Zpvq7enSTHvAU/DidvohFY
	 WQdoHUVl3CMvPJPlQ15Zx6TxYuLOnfFuiDqRzxnSFxOG8Gk7INF4Q/jjzYLwq/WpBBjqF
	 EER9ZzIQJNQvelffqALT2RuDQNsGZbKnAsD3VWDcQEyXa+eegf6BHRd2sR/Tz26uctw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678126;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6LuLRb9YJeq+Sz2uGLsLrRwWZXVySuM+R1S4MLrcgC8=;
	b=t5dGqW/9wejpC9lTtDz34BzRjdbR9TXzlBhDUn6E3K2dg1gp8bOhS1VKusJ90wLtsNqW
	 6kfu3iwGMuj4Mr8ENENp4jHWK19LmX2sGZzippHcFV7hSZHPcM1p9h0RKrYcNeDwd16h3
	 OOmuEs3wwYGlcsYYxLTRMFBlTbkpKfkBvxSsVQokOexiqAK9qwoEw1fJHnp2tPB9Pn1Gr
	 eRJ6Zy87hef3n5994HgmtIdI9/zDmqBOwvM0deDQDFLtyjJvmYZ+iB4+PhTLp8ZdFuj3o
	 5/mMxkyEV1ur0gio6CYRh0d1yQS9f8SNuYrxc6dLYeFF+Ox4THiegOdkMRzgb4JHpig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1A9B1F000D9;
	Sat, 19 Dec 2026 11:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678126;
	bh=6LuLRb9YJeq+Sz2uGLsLrRwWZXVySuM+R1S4MLrcgC8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GIHbAy5Fqc0fZGMv8Fxi63pzOkbUqCiM2mrkQeb6uOX+B5xCKkxk3vml2pMzwEES5
	 0v30HfPFj5uIxOrGUbVwTrqPxJCY4j8VEl47zSiCZ65u/MyBQp5G/MM3+7EzXc7ceR
	 kvXXb4azukeLLaVFrhH4vjJmKq6Kgch+2Rjx+3qKeCV4nnMlI3bMi4R+n8T/f676uU
	 psFhm45V1qlLpU4w5+TC3ZVRjybHkxsxLyjWBUoBmddswBJWqoCYbiDe2ETcgg4d0T
	 0t27GITeL8faQ2bdjGNXldJKUel6BA1/vahReY3CpMBy9nvwIWrQ95rlPLbOQ7x16T
	 79Hmy2GhqCCgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70FA35582E;
	Sat, 19 Dec 2026 11:02:05 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
Date: Sat, 19 Dec 2026 11:02:04 +0000
Message-Id: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACxkJmsC/y2MQQrCMBBFr1Jm7YCJJUGvIi6S6cSOSpRMlULp3
 U2qy/d5/y2gXIQVTt0ChT+i8swVzK4DGkO+MspQGezeOmPNEZUs0uOOdCDjhuScTx6q/SqcZN5
 K58uP9R1vTFO7NyMGZYwlZBrb1EKxx8zzhP+6h3X9AkoKiqCSAAAA
X-Change-ID: 20261219-sc2-clk-c3c16df667f7
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678126; l=1478;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=qDgUqLZY63hRiMpBXr86Z/oxTveOFFjsTi/E48sxVl4=;
 b=AM1mKR8IQJmDoa0s8SaNiaJZRM8N2llSTekEDLnpKqQ2x/6SNJCFX1GK6EnrABXNt1pWOGOSE
 sWN3ZzVb+jkC5EC5ywnkoN8rv14YRm8OtNOneyxcCm5waV6ltDY+htp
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

The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
(0x200). Both the demodulator core and the external ADC clock use
this register on S4.

Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
clock table omits both clock paths and the demodulator bus gate while
preserving the IDs of the remaining clocks.

These two patches apply independently of the other SC2 series.

Testing: Booted next-20261217 with the combined SC2 and thermal patches
on a Jio JMSC200A (S905X4) into Debian 13.
eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
list contained neither demodulator nor ADC external clocks.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock controllers
      clk: meson: s4: Add SC2 support

 .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
 .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
 drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++++++++++
 drivers/clk/meson/s4-pll.c                         |   4 +
 4 files changed, 253 insertions(+), 2 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-clk-c3c16df667f7

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



