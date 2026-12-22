Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718C6606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OrxOanYD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTgVAV22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:References:
	In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:
	Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=usRsRj3zqd4PFQFU8stJw6Jam/eYTnmlp2OYJbRccHw=; b=OrxOanYDRegOHl
	oFT7mxoT3uTgaopPRBxMWJTJjpDQFl8i/j4XaV8L20/eyA8x8rSwWtL4ZtMmezDPq1o63XcDHwaOW
	nZ698IHElJzoT8MjIPyT27pvslpaRNgHkzF8paH3dVfvD0kYGHau73agPE7Uzla0+sKT2BPT8B9J6
	yq0dckndhuHi26B0tHUyHHFLOzGslq5aIpQmtBF6oUHkm6kLjiRUtosTsXTO98eYZ0T9zwjBojCru
	QSXs61mh/XlERjbkg/GNXxAbfBD/hUlc/3wmt1hXvAGkY0IJ/r24bd5s1R+uuMzPJSFC3AvV3Zpe6
	gQNCksrvP8Qi39Ppw9Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvrx-0000000ACz8-3m1S;
	Tue, 22 Dec 2026 09:09:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqv-0000000AC5a-0cCr;
	Tue, 22 Dec 2026 09:08:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E237F45212;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930492;
	b=XT7Rn9/J/hWxkddC7Whbwxpi3XT6EhgaHXuodVmA7cLsn95a5oZCKK8rzJXx7wJFR6hy
	 Kffz/pPMsjfu3X5iOGTHZ5XI92/ljXWMO2Pls17rTxiaR4d1P0VO9i7gXVQEOI/xj2b1P
	 dfw5XD+b6uw35kooLgQiolM5ssF476G/UAeRxmvV2j2nQyJYjIOdVrv7JfJXVebPe6yGB
	 jL9wvz7rKQ/OSQQINNWJDOMfd7bTsg5KKZzOsi8zZA9qqnR7GS7CZ31Eh9gsrnbwDi0rh
	 jscqiq2B8AnsL2bkjvTtUhEAx0l8HbCQRNZ4acgdsc1gSJgoMAZZOQ4t2DSdXrw0D5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930492;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=usRsRj3zqd4PFQFU8stJw6Jam/eYTnmlp2OYJbRccHw=;
	b=cYF20ukNa7QNGhQs9ssALWctYpyCh/ij9LQzO4z25Trqx+GmZ54S2EKJQNsfbJzDwzdZ
	 pFpNf/czteRspLsZn2m3swQxCj1SR6VLLR/0gjNSGAO0Pi3ZJVY632Tk0kGWBrwzntu2i
	 e4DLR3zeVnn3fEDHGCpi6v4bX9OoUJTEfqUS2wE3MqAhXkxANnthl2FYIExIEAzOD1BSU
	 R3y6ruz3+uSJty1u2hir2Y7oZL35h5yVenK3UGdgXzvWOX8J+oY37fNB9J0uRiqyUbuK1
	 ex0Sf1Ky/JYKT63qBTiulFVb1nPC7rgA9fCR2dG6MnmWEwmx3c2jaK/lktjeKTyqmnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C4931F000D9;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930492;
	bh=usRsRj3zqd4PFQFU8stJw6Jam/eYTnmlp2OYJbRccHw=;
	h=From:Subject:Date:In-Reply-To:References:To:Cc:Reply-To;
	b=BTgVAV22QS4GmWPMeSVfZU+XzL2UP+X4wvZ1mgQe0tiTjnY3zB71M2g236ngfNhtN
	 o+QM/TIBvbIb3rxA5qdar/+S50N0bbDUsm5rvX6jTCVZmFXa4MOu3v94nRhbxEPcRf
	 muSK6Y+6VQw2WF1LBEMfZ+v/YePbAEHvYlVKaFog1eWn9WBeHWW7FKTDqAdwvXQus7
	 0FU5p9BE/BVvTAYDb3hNlNNbqDenGz3wD0KEn9pb4uRozbU4MuBfsqwBo/0BS9HPIN
	 9rM1Iz9rGBjAK1PyfLEOAykNY2dmPMrSZ/74R8TCSgrHa5c5WMz+F+7xaqDGoy6iB7
	 XnYKvDN4FNzWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD5EF566D4;
	Tue, 22 Dec 2026 09:08:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] pmdomain: amlogic: Add SC2 secure power controller
 support
Date: Tue, 22 Dec 2026 09:08:09 +0000
Message-Id: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPk9KmsC/3WOyw6CMBBFf4V07RhaiEVX/Idh0ccUaqQlLRIM4
 d9t0a3Lc3PnzN1IxGAxkluxkYCLjda7BOxUEDUI1yNYnZiwkl0oo1eIisE0aj8K66BppNKVMty
 IiqSTKaCx66G7d1+OL/lANWdHbkgREWQQTg05yjZZg8N1ht8LnmuDjbMP72PWQrPuz4KFQgnMc
 CG0lhpr3vYpf56VH0m37/sH7qIcLOEAAAA=
X-Change-ID: 20261219-sc2-pmdomain-88bcd3cf7fa3
In-Reply-To: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930490; l=2474;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=VoI70P3FlglUVLv4e+i3ayv91RAP5qZGoRCODbH1Mes=;
 b=1xjrOr9wTPtI1AtSg+6JQyzxWAkBZxePUb9VoSkcp3ETCZ8iSK1nSg0EM5bl8kfeBJJh8Vzka
 MtDkXLEfk5kDGse5CqIZcJDOzkyDh1PsBziw64dKL3CK51prmIPQnLx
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

The Amlogic SC2 (S905X4) firmware controls 11 power domains. Add their
IDs and the SC2 compatible, then register the domains with the existing
Meson secure power controller driver. Keep the Ethernet domain on for
wake-up, as in the Amlogic vendor kernel.

The SC2 device tree needs the power IDs from patch 1. Please make
the binding patch available on an immutable branch if needed.

The ID header in patch 1 is adapted from Amlogic's dual-licensed
sc2-pd.h [1], keeping its copyright notice.

Testing: Booted the combined SC2 series on next-20261217 on a Jio
JMSC200A. Unused clock and power domain shutdown were disabled.
The secure power controller probed and Ethernet negotiated 100 Mb/s
full duplex. Suspend and Ethernet wake-up were not tested.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/include/dt-bindings/power/sc2-pd.h

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.

---
Changes in v2:
- Use amlogic,sc2-pwrc in the binding and driver.
- Use GPL-2.0-only OR MIT for the adapted domain ID header.
- Move the source reference from the commit message to this letter.
- Link to v1: https://lore.kernel.org/r/20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
To: Jianxin Pan <jianxin.pan@amlogic.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-pm@vger.kernel.org

---
Mayank Raut (2):
      dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
      pmdomain: amlogic: meson-secure-pwrc: Add SC2

 .../bindings/power/amlogic,meson-sec-pwrc.yaml     |  1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c       | 25 ++++++++++++++++++++++
 include/dt-bindings/power/amlogic,sc2-pwrc.h       | 21 ++++++++++++++++++
 3 files changed, 47 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-pmdomain-88bcd3cf7fa3

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



