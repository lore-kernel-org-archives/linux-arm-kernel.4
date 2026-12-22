Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7556A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EnM7eXAt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGf9SzsT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:References:
	In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:
	Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nMf7romRSoYM16XkOwxFLvR4Nv78VqfTucUqdhwuLcY=; b=EnM7eXAt8r9Zzy
	kNdLJqddKF/L2ujGPRglJLK2kcdUbaTB13vXqoNoa0lfqv5jcgV/joXEmh0vp+ixjzwlUDMaVjsxS
	bCUjJrj8U+7uLb9UTXg/pNUSH1cNp1n7enItFk6dhCn78XF9lor8pFUYuYpaCHKGV+JKERC+T8LMJ
	aMwx5UgyNgA/+fkFlrzr2IL47qWnHW6zHC8iyF0GzT3JINOn7wnhsCH10eyL3KzbeDWBrOvgRCb0y
	aMGPwUKG42cVgK0LxMVQ5Q//sSFYVX52ueCZGAIBSCL/GgmYw2DCpKP94nEPVQrSYnikI5Nimm7nb
	eCN/YTbBShGa49fnDxxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvrN-0000000ACVV-0h4c;
	Tue, 22 Dec 2026 09:08:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqd-0000000ABte-2DIB;
	Tue, 22 Dec 2026 09:08:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A567411A1;
	Tue, 22 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930475;
	b=iqdbfZaxHmuvNobao3h7BQJ610wIw8+HIYtWA3DSMblX0SblFuA2hfed8P17qiuh95S+
	 r5s2/WfKoDNHucgFP4vYTO1hViyXjmDEKQ3rWsLPkhpvjJ51mqYAkwBKZVRhGDDq6QGt4
	 mspOOgSA0KR7uET0+Kj/+X+c8onxFSp4fhSwsUpNH9oDfsulhthvQ50NE3kGcV5dvB+xi
	 VjP+y1n2BBFF8qiRGkwYtB6+KYABHW9MUhx7Wjhgc6DP528h3HY1iFeDxtQv8mIJu748H
	 sJioT5IsPEj+wO8mEtVvMLkt53p4ytUeWxhtug59HKKdlKaVWN1vs5Q4hxy15gZNEVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930475;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nMf7romRSoYM16XkOwxFLvR4Nv78VqfTucUqdhwuLcY=;
	b=vsdHJMcs9QEOM+h7hW6sGtieFCyE1Udk3GbofZwLKN3vJMHdEw6ByqWMxTE44GBdx9Ft
	 fdtXC9VTWqSrkkEWDn5U8aRi18/FGPuaXOQrR4yaXjWws48R7OiXkLmohoCdORPb6/SKQ
	 DPnqiUPXOoOQYHiIQo0QmV3FjrIPY/AMq4zmiQZClbyoK/6YDhfZHq4WZgQCw6i9DO4Yi
	 1yfG4Nwz+Y22EvdRmEaaUZm35rqGJKjxkKl10Qej/p2NwByQGowpH5h1MlcqQ4vUvmaLI
	 3Q2R35w8oWrzkpCQlwuDG85AjLO9UTCIh3YBA6iCm5rgrEFbRw7n5/3WWNluM2qIH4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 866FD1F000D9;
	Tue, 22 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930475;
	bh=nMf7romRSoYM16XkOwxFLvR4Nv78VqfTucUqdhwuLcY=;
	h=From:Subject:Date:In-Reply-To:References:To:Cc:Reply-To;
	b=UGf9SzsTwHcO3MJ3xAnepOvlzGvlqswqSQyWNBSEF6IwWP/dAdlwNI6a9mavkakiU
	 E/FhIU4b9YqHnAJMb0c73ubiwXZCgKUEVvMlm5tL75lnUISkdyT2wQUknin/I6F/8g
	 YNiLXCaGN/sAnFZeae5NQq1MTy8jzhGX7MbyotWQkyaroJ0LxNUFSYBEBj05rGD/VE
	 +Z2q1G/aOOYZpEsWmk4Im8KOj1+4xlrb/PANgqEPXQ7F4AnU0vsRqVKwjZqprRH0RC
	 tg1dCzFtqCmiWQ84qnGqp2rhcScmxZaArfuJMjCrE1AG+4rd7aeuSS/DMYQqRN/NkT
	 /7yWYGMXEouOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14038566D4;
	Tue, 22 Dec 2026 09:07:54 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] clk: meson: Add Amlogic SC2 clock controllers
Date: Tue, 22 Dec 2026 09:07:52 +0000
Message-Id: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOg9KmsC/2WOQQ6CMBBFr0K6dgytphVX3MOwaIcpVKGYFgmGc
 HcpunP5Jn/e/wuLFBxFds0WFmhy0Q1+A3HIGLbaNwSu3piJXEgueAERBWD3ADwhl7WVUlnFtvQ
 zkHXzbrpVX44vcycc03tKGB0JTNAe23RKInMGT/MIP/sual0ch/DeF0086f7LJw45XAouVC1IW
 TJl02vXHXHoWbWu6wemR/6r1wAAAA==
X-Change-ID: 20261219-sc2-clk-c3c16df667f7
In-Reply-To: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930473; l=3692;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=vBbOo8Z6vJkqRNL5d6zAG/2wN9c2DAAhyswrlbUS5wA=;
 b=wVplOaq6jL/f+lON/MsLkQT/RL9C5Dljmyi67J/DfndSP3MXFzCNQxp9OCQhSNRcqqNulIrye
 bh8o2b5smooBhz/8DjCE6dkcVoWV8uDvR9zOxL9ysYZqa7KFbM66ZHp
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

SC2 and S4 need separate clock data while sharing the common code [1].
The SC2 HiFi PLL uses a binary fractional base of 2^17 instead of
100000, and SC2 lacks the demodulator clock control register, which
on S4 also drives the external ADC clock. SC2 has the same HDCP22
gate and HDCP22 ESM and SKP clocks as S4 [2].

Keep the common clock IDs and definitions. An optional second table
fills holes in the common table for each SoC. The same lookup handles
registration and device tree requests.

This series covers the clocks needed for initial SC2 board support.
It does not add the SC2-only PCIe PLL, DSU or additional peripheral
clocks.

Testing: Checked both binding schemas on next-20261217. Host-side
checks compared the S4 and SC2 clock tables against the original S4
table and exercised the HiFi fractional rate calculations for both
SoCs.

Booted the combined SC2 series on a Jio JMSC200A. Both providers
bound. The clock summary listed the HDCP22 gate and the HDCP22 ESM
and SKP clocks, and no demodulator or external ADC clocks. It
reported 3612671998 Hz for the HiFi DCO and 1806335999 Hz for its
output. eMMC ran at 50 MHz, SDIO at SDR104 and Ethernet at 100 Mb/s.
Unused clock and power-domain shutdown were disabled. I did not
change PLL rates, enable the HDCP22 clocks or test on S4 hardware.

[1] https://lore.kernel.org/r/e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com
[2] https://lore.kernel.org/r/25249fa0-cb0c-4102-be2c-9e37f225ef1b@amlogic.com

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.

---
Changes in v2:
- Add separate SC2 match data for both controllers instead of reusing
  the S4 data.
- Use a HiFi PLL fractional base of 2^17 on SC2.
- Omit the demodulator gate and the demodulator and external ADC clock
  paths on SC2. Keep the HDCP22 clocks, which SC2 shares with S4.
- Share the clock tables through an optional per-SoC table instead of
  duplicating them for SC2.
- Split the common helper, PLL and peripheral changes.
- Update the titles of both binding schemas to include SC2.
- Link to v1: https://lore.kernel.org/r/20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com

To: Neil Armstrong <neil.armstrong@linaro.org>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Yu Tu <yu.tu@amlogic.com>
To: Kevin Hilman <khilman@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org

---
Mayank Raut (4):
      dt-bindings: clock: amlogic: Add SC2 PLL and peripheral controllers
      clk: meson: Allow SoC-specific entries in a shared clock table
      clk: meson: s4: Add SC2 PLL controller data
      clk: meson: s4: Add SC2 peripheral controller data

 .../clock/amlogic,s4-peripherals-clkc.yaml         |   6 +-
 .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   6 +-
 drivers/clk/meson/meson-clkc-utils.c               |  13 ++-
 drivers/clk/meson/meson-clkc-utils.h               |   2 +
 drivers/clk/meson/s4-peripherals.c                 |  23 +++-
 drivers/clk/meson/s4-pll.c                         | 129 ++++++++++-----------
 6 files changed, 104 insertions(+), 75 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-clk-c3c16df667f7

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



