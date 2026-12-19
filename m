Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68499606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 10:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oRVBdBjr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4x4o0F4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RWSrzN4Gz5CDUOe89XvsbsFK9+12AmTdL90hQWV8v3U=; b=oRVBdBjrJOqCW9FvkUxBZDy5zI
	SPBeBbs0jqQyB5h57HHgjz7JM4jJiYc1AgDNoS0JPPkbx2sh5rHl9XZBldldsEklol9V8utc1F93h
	TFf46ZK/DfI9I6Z7ZisH6+qAmZGaSoqNNXOZKeBcBvRVES9IFczUGFCFfmQ6TEIqONdrGnXlXaVF1
	vSsIk4lnb7zHYx2VYVKhnybaTH6Abb/LHknJZj9+AbJ4snZqx14FjDWZFGBB0Ff4RgkcXw5j3SGRN
	3xoeG55zRS5l2BnbRxm+2IRRhZP6og49IfJB+Wv82uOseEtrl5vMgv5mf648Ho72bCNFyTEr6QbIL
	h2fauUpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesA1-00000004dAJ-27JB;
	Sat, 19 Dec 2026 10:59:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes9k-00000004d3g-3zmY;
	Sat, 19 Dec 2026 10:59:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40470601D1;
	Sat, 19 Dec 2026 10:59:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677956;
	b=LYCxUyaXBkD+6wX7hbdrd7i70mSiAIKoVypwfiv/2jsrGYZYC8hF+WKGSo6uaaZZhiQ/
	 3bWU5zOxxzIbAkv6AqDgGjX07h0AM4VZRzF8joeqqSLygNrdj+CBZGJvhkQBRvbuORl0d
	 OfMHJx4P1LObQ43uI4U/8hY+dSHumgkvJH0D4edafuw/KYDLfJdndwMnM5d73Ejf6P/Bp
	 IHNE7u9yEK9fULBhSb9bGkCO79y4kMTG2F0LAwTUoBINXvV3Gsh2dYO2w8XOlXitP50bK
	 E4O7R7C8lNfdHlvTC20xfLMR/Mbtp9CIRaJmesZeRLv9faaf52Cjnhf0Yv9anovleZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677956;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RWSrzN4Gz5CDUOe89XvsbsFK9+12AmTdL90hQWV8v3U=;
	b=X1WtSvKFWJZMoh3Xf96g2Z51xUHiKoNqYFDuWQ1MfF50N9qurJh8VN3mBMia8gZuiczL
	 mOumttlTaWfMzUOUDqznQkwlj+uErYAiusyppRvPyMgO2PAOmXrP+A4W041NNFHiDHZYe
	 yAlDLvnpeWE1AKiujlbK3ynOuDAUz52tShV6hxIySES0/rCPNbaUWZ2DRw58OfAe+biK/
	 Wd9ffr6aP0QdvYYRHoG7girFgedblLjtL3O1VnsZqSEjxOGDvOPG9u0LH0a89nF2t2YQi
	 4d4KroXbymBCiQAV7UDfN9U3qzgX6JVK9BrK2+KJuTJ0jlQrMRqJD0vcrZu/mU95/tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 730F91F000D9;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677955;
	bh=RWSrzN4Gz5CDUOe89XvsbsFK9+12AmTdL90hQWV8v3U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=e4x4o0F4Xk62FEGwGiYndN7y52qG1pAYnY5ZXJxsgrcN1UGtq+mQIl9sqP0C5n25Q
	 do6B/wMXvLabJNkA4+8mDwKWEp97UyPfmVXJa2OcrXLJGHE+vXherpMwsFSQ3gKoUs
	 H3r9vnPZMS/FbrqHP2MJm/cooRQVusYcgrLyVk1JSVSc5yOwgalmEgDrZCdqN13xlJ
	 r1cgTh3gKj65XIWAjVCCt0q6WmCXNxvKSwf4UNwt6a9Meull4i4PexxyS30C6Sph5x
	 BhLjV82UicgZwYO4+zGcwJZM8Y1ZTmzfu0/TRAugN2woDcvGHGgFrLVUvENYtqfxhS
	 KCcBhtPi/GNng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C9B0955804;
	Sat, 19 Dec 2026 10:59:14 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] reset: amlogic: Add Amlogic SC2 support
Date: Sat, 19 Dec 2026 10:59:08 +0000
Message-Id: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHxjJmsC/y3MQQrCMBCF4auUWTvQBBvRq4iLzHRqx0WUTJRC6
 d1NrMv/8fhWMMkqBpduhSwfNX2mGu7QAc8x3QV1rA2+98F5d0Zjj1lMCnIcXeCBqQ8T1P8ry6T
 Lz7re9rY3PYRLA9qDoglSjonnNjWKjphkKfj3T7BtX3ibNm2UAAAA
X-Change-ID: 20261219-sc2-reset-cad16c5cb06f
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677955; l=1102;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=q6KWkwDRX7XSDYmCvbQF5wcJIEJprdt10pWyu4Cougw=;
 b=d+t9UkRV8z1J2nE7DNxZ4N8Yq17GKSElikSiA27cTGDV3Gjl5IE+xnVC98TEQ/AHCq5cTcCj8
 L/RCB352+E4CwRqRCRlpwEiXNBjt+Za5YEYO5vpiHJVii9jiCCJd4xy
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

The Amlogic SC2 (S905X4) reset controller uses the S4 register layout
and the same indices for the reset lines common to both SoCs. Add the
SC2 compatible and reuse the S4 reset controller parameters.

These two patches apply independently of the other SC2 series.

Testing: Booted next-20261217 with the combined SC2 and thermal patches
on a Jio JMSC200A (S905X4) into Debian 13. The reset controller probed
and SSH worked over the USB gadget link. I did not test each reset
line individually.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: reset: amlogic,meson-reset: Add SC2
      reset: amlogic: Add SC2 reset controller

 Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml | 1 +
 drivers/reset/amlogic/reset-meson.c                              | 1 +
 2 files changed, 2 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-reset-cad16c5cb06f

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



