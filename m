Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A03606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lXUFxP/e;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsMBkPlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k66NoHhgb1YcDUPwnmf8/plfR6XWmJ8VSFAj/uxJm2Y=; b=lXUFxP/eujhjB+RBahd4T5d28P
	dpmWRj57o39PqHFqstGErFJOJRHtN3phXutG6O509f+JiMSAgpCnkA1VpU2Xzw+tzALbR3e//BlXe
	2QfUA5xyi4gf1U/MHK74qKU1JQdNBWQvWukKiIWFFkmhX+OS48W1k/ZGCC7V7tsvjZrUoE/GYvNyt
	4HqxrnmSH8IcWagcJke6KOiH2GG46ePB8lH51J7j2khtiLB0JTaM7FtseW1tWnaZVqoXbWSAUbLpR
	JCTH+1mW2WGev7EsDN7MH46K0SMJNnmGl508YVPI0+6Q83TMUErfLjjQIt2xmT7WBFK4B2B0sUW5x
	SwH/SF7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCsC-00000005tp0-3HkL;
	Sun, 20 Dec 2026 09:06:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrI-00000005t7K-3CBy;
	Sun, 20 Dec 2026 09:05:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36BC56114C;
	Sun, 20 Dec 2026 09:05:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757535;
	b=UPO+AoQNprqDvALSuRowvlGv04FAZkLo1iqpzW8x0RlRH2cGucndc6DhUHlheYR05PVz
	 Qw1gHV1JjxT2uxSH3tMSyBo59RcG+ne1hMFo6XlBQG/stfvOfx1jw+Ykhca5AUokDqPSN
	 AwPoYBYjl0I1vxrlwZjTHiAuCLBDTYgA/tH6ZDhr0+TpUlbJY6lmsCL8O09F0rqnCgpBS
	 8AflLNYd5bIMgYzMAyFpLJdc/USl/8l/JfDCGkmo5+SFj/sugAVZQ+FV4M/xRKwbqPVtY
	 ypZdN+x5D4o7YncyLpvLHJ/4SlAusFyOmJvNkP2x7SawmjPDRpmCJKQoauiTOzE9S9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757535;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=k66NoHhgb1YcDUPwnmf8/plfR6XWmJ8VSFAj/uxJm2Y=;
	b=Mx7vk+LCkOXZ2fzhrYUQknwUvtCPtoS0e+Eht4zTNrq+6UjpwuO7TRDzB46aY2cSrpUS
	 s+IXwooaG4BqA5Vtlsyq9PHd2wINnf5eKgL5Ttgk2R7edGZnqJAK660gBnhYQ2dUgo7P4
	 PJwVCp1JYaOmCga0vtADRkUyEYX0TFwsZU8st0cnQQwlww3DO3tMKBuhEFmZsAuF/Kw3C
	 NwsKPUQ4Hj1Bw5gyRCP+mGN+YVSf6LOJuaBQRDxMJscolWlGCRTKg0p8n1w8gUnGU5KKg
	 muTt5O2TvsYCB0/c5KPFWkmnBKRX3kjwkJtQfTOEtk7IpMcHaYCZ4Zr1eR3GdpzGdEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DBD91F000D9;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757535;
	bh=k66NoHhgb1YcDUPwnmf8/plfR6XWmJ8VSFAj/uxJm2Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UsMBkPlUZfvyWYMYVD+7Rmx5CVbE16m9BewhGz1hLciornIfAHeTK/lJLXfJU/tUQ
	 HoBlMqaFz+6A8NyzeEp2WhzTSFeJBiIvHWF2/xV07R/0sLOfN3CLpYxN8Q4gk3Czdc
	 7gOdXBPy/1PWMCC1xnCA3ujf04k/WC5V5LCg98FzIQZ8NpzirzGEjjdt5iwJKXsILh
	 L51484iAt9H1ERSUiokSlYjcp7nAy2ceOKOMra/skecFtY9m925leMvRpbyQzOiOUd
	 zHg9vJPAupKxLb4wCo2ns+dfyidx8O8oXYIjtFz9TeBKXSI2ZSDEafl5A3hv/aOWdh
	 93Rwp+MgY0lUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDDFC55BE5;
	Sun, 20 Dec 2026 09:05:34 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/4] phy: samsung-usb2: Add Exynos7420 HSIC PHY and FSYS0
 clocks
Date: Sun, 20 Dec 2026 09:05:33 +0000
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2O2wqDMBBEf0Xy3EBcoxF/pfiQy0ZTUNusKYr47
 01rHw8znJmDEcaAxLriYBHfgcIyZyhvBbOjngfkwWVmIKApAQR/jjsnPVGaB57IAMdtnxdSMmc
 jBcsNNFZUlccaNMuaZ0Qftt/Evb+YknmgXb/efyPiK+Xt9aoxowm5XaYprF0hLBirUCnfaplP1
 K5xulJayDaTR+WcNAiS9ef5AUFy3YrQAAAA
X-Change-ID: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a
To: robh@kernel.org, jbrunet+clk@baylibre.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, sboyd@kernel.org, s.nawrocki@samsung.com, 
 cw00.choi@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 peter.griffin@linaro.org
Cc: neil.armstrong@linaro.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, mani@kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=1789;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=80c78w4gOhtrMRGc4yp+93g/Y5Cq8wvHSsEeRB56ynY=;
 b=R1W8MlVujbR8wULokaI4eaKGp9mYI+hipz7hIAInb6h+t1QKNA4MXfAzxL/OxByKWzRoTViGl
 jeHytCoCDYADikTFlteeTJtosy631npTmdV46pAyMYg0P/7e1vwmfK0
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Galaxy S6 internal modem uses the Exynos7420 HSIC link. Patches
1 and 2 describe and implement its FSYS0 clocks. Patches 3 and 4 add
the nine-clock PHY binding and driver using the common clock framework.
These pairs can build independently. Both are needed to use the PHY
on a board. The PHY shares a PMU register with USB3.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (4):
      dt-bindings: clock: exynos7: Add FSYS0 USB host and HSIC IDs
      clk: samsung: exynos7: Add the FSYS0 HSIC and USB host clocks
      dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC
      phy: samsung-usb2: Add Exynos7420 HSIC support

 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  |  52 ++++++++-
 drivers/clk/samsung/clk-exynos7.c                  |  77 ++++++++++++-
 drivers/clk/samsung/clk-pll.c                      |   4 +
 drivers/phy/samsung/Kconfig                        |   2 +-
 drivers/phy/samsung/phy-exynos5250-usb2.c          | 123 +++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c             |  72 +++++++++++-
 drivers/phy/samsung/phy-samsung-usb2.h             |  14 ++-
 include/dt-bindings/clock/exynos7-clk.h            |  13 ++-
 8 files changed, 344 insertions(+), 13 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



