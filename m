Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8DE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 04:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+iPi+UA;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=L50RYvEn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SR3KjQ4T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eoLTj06RTvhNYwXeIG6ZV5wKo34WeIKJJLFMlM1fxpI=; b=D+iPi+UAsJO7RRbCEQ8gpK/mNj
	HRFcg1iX49Q8fqsQau/+LyGH3P52CWStDlvz5S68QyROoMvFTun5aBCn9F79O5FcWG0BSIYk5lyCU
	LhnuJ93uuAAHRrfR4gOd5HeOb7n6x31ibf6cI5d7QSwK//jNRVReZqw0MIB5R6OweOi0oxbpuV5wP
	TVlPrJuZaor2x/5NzgNqbWeih/3YSkFqvRMZI20Tp6ymhgKiL+y2xNFcAy05tisOcthdL+FoMJhtS
	W2hBgjTEuUe7FVooNtYj91PLoNOfb1QmP/AOi7WxrZBRRBgA054RdAfV0R2ktKpEpszW6zII8CfOV
	tkFvAMbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemDe-000000042z6-120b;
	Sat, 19 Dec 2026 04:38:54 +0000
Received: from flow-b5-smtp.messagingengine.com ([202.12.124.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemAw-0000000422G-27Sw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 04:36:12 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.stl.internal (Postfix) with ESMTP id AAB8913002EF
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:36:01 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 23:36:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797654959; x=1797658559; bh=eo
	LTj06RTvhNYwXeIG6ZV5wKo34WeIKJJLFMlM1fxpI=; b=L50RYvEnqEVq2yBGx9
	5dUhFFJHC/7M5VcHekqMMMyyDuN3xykVIX7xN202jfFVHRcWfJN2TCia1tkSZtsc
	reQ7Xm2HmjxVFvjEGVIDObI36zy07rF5Ac8Z0IaJTwT0rk+cuqVeJAqcuVK5QDUF
	5A7IzKpiTDQXLu/zHtkPv/yVVmdE+JtqGQPCV9tRAmlGStgTL6G4VYOwhiDmZjRl
	B+fFubbzEXX0g4ri10FEec2CknQQuSKECULb9JOMkbdBCKwe6OgXHTnbvSbd+423
	g51Evh93JCkd7s7nfmRFW4BwTgZNtm7BqjbtV/RAntbw0FVBlxTCW2b/K6Sh9WOF
	o78A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797654959; x=1797658559; bh=eoLTj06RTvhNYwXeIG6ZV5wKo34W
	eIKJJLFMlM1fxpI=; b=SR3KjQ4Thp79/+bkpB4f2rhwPXApex7/KX7fSXCvLzqe
	9YGTiNI8v1kZ3pCsvX6jhKKiQRoW2NIMjQ4DPfzdDPoooKfzqhEGvYgDRUMrDGbb
	s/DPyFezO0QPxz/JZ83Dyu53qqSZqY/A14OJTTWj3MIuhxMDRJJew1twlmQjQHVi
	2ugfFG96y1bhMldeLEGDKbPkkPGE04MLWZH1QQ+awSCe3b7WoYLMBhq5SwJNg6tD
	BYFS1Qdk049grOQQYkpgDcAK4LKVssoXshI/yr7gbG0ExN6d0qz2y1a30A+3xlT3
	JmOEifvLbQH85wxxOaGK5gN41n1qVBnN4PZ2vOs+OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797654959; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:ai5TC3Pi6aMHkx1K9adpz29oU87Zn11vlpr+6jmk72LPpQR
	aVupxtZSppYK4MURtgVAlVrum+RnWbZLhuN8jvZfZO859QlMx4KVevoz4NxQVrDj
	yndTH7ucZFSDZ+5gWWAYSWQI1KvdgmD2aqMORcOXSWVn51+hGm237egJlxlraT02
	qx++2nyK+d82I1FxDdrQeADY7cNgLCpUsTHwoVd9e8VwuW60c6tLad0w7beZsCWt
	r2a4MVivRZBkj8Ka9H3QJmlv3VCysrmY7ilLn6UXu0d4sccl8zbplZ6k64hhuQNX
	su1xX+tCJrha3dB8VdJDiT8q3XADSNYS502DcTw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ogVC1BPJXrvtP6bQXuWs2rdCQ18L4vMQWNmBtgNQvJY=:zaMb8GLBe3dPJnuBI/9yFDC+Gc5wx+A4wL/P6Vx7P9Q=;
X-ME-Sender: <xms:rgkma7dDXJYf0elcMRt2yW3GjJpMU-7Dxpz_Lqt0OqdJXxaL1osE8g>
    <xme:rgkma9m-s0lmSG3_8aEecijGXKBz_HBurnOmFWdV_iu8Zuc84E7BVn3ImSJQ_G28m
    AdRge230MAPPMjLdgjVceaa_LsLbHSlpviGZhDwFLuQueWiwVJuDQj8>
X-ME-Received: <xmr:rgkma4_Jxj_ajmL9d_0kraKRu_95gNC3rm9GC7--R6lDuTZrL--qi0ie98JounwTSwnVdJgKCG2cdwpoU9t4UP2L0oVaIzjG>
X-ME-Proxy-Cause: dmFkZTFbhWcaeQHOLg2LwM0hRwwnt64OyQVeV2/PQ3c4vaRp6mg2ekXgb5ug8pju3+g/TH
    MqcEg7EtO4t55OAb42Y3/aAXeDeGWSS9lKe+3hdShRy11MbnBjj1SOyQf5KsKW8RpGfkiz
    RhsZR2+3QPzPZDnAkLGNpGCaktsUblX8SBjze1YCa4QIbeaECqnervVjDY00WNeDMYxYue
    2S0XKmg0r0wsHyon3uWoBWgBIwciFpSiULK4KyOEY9+T3nLirUeSHEDhpjn58VyAT2I7+n
    R3FmTxG/iZWHj+Pqw2uROaae6gEa+yBv+A2Vyqy3DFCdFU4Dgf2Qw5LSBZQyxs4eolh2c4
    LO/nMQ6NHaUnH3kWN0pUnvsu0r0lLLMkM7kOkjUqPLucyOnpmyOTqnPqRPPcip9zP3yBlF
    LfO5jURLW9IVAW7RvokQ5FQ01kFd9f8DoIQhVzmldXhtwioQURG55iwnEEAVYtb0IYCQ4u
    wFIMd+2ltMzrkB3TPw3X/dAFo7S+6SHx/MvmjGz/il5uywTil1220eXp8BQxUQgeXKlj8G
    LKEa/cYzhTEsEbNgYprqHr1isDQmxD+ONiDWujIIdLLmfMswOSSZRhpK7Si9IRZqd8UViI
    RF+/4PF1uZXqfNNW2A2McfXvJ1cmi+Go3kJyUiWlz+4/wpD7+/xKet5q68Yw
X-ME-Proxy: <xmx:rgkma7Fgwxkt_zYBI5IRsTXjz62wEADzMRkqhCxgA0070x5OTLfhRw>
    <xmx:rgkma0LRAc8tzKsmrHzLjG66R3Tv5OA9mGY4K-P9xR2CTx_gJS_CaQ>
    <xmx:rgkmazmJBgZG70zO7tDCOQG0Z1s3vG5PjWS0r7a_7QV9z9oIOA-mkw>
    <xmx:rgkma1yoyPKTitvil4KCVrGv9xWpfqomgxB8E9EhdbHxdNsKZQ7bow>
    <xmx:rwkmayhEg1OyY9X2NLtJaQQK_1azv9CtSkJE6ddL-wx95uWed3I87r8R>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 23:35:56 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Subject: [PATCH v2 0/2] arm64: dts: exynos: add initial support for Samsung
 Galaxy A6
Date: Sat, 19 Dec 2026 05:35:31 +0100
Message-Id: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02NQQ6CMBAAv0L2bE131aKc/IfhgHSVKgHTLY1K+
 LsFY+JxksnMCMLesUCRjeA5OnF9l4BWGdRN1V1ZOZsYSJNBQlSVaQMrG0Qxb4i01bst55D8h+e
 Ley6tU/llGc43rsMcmI3GSej9a5lFnL1fl/66EZVWxlimPdaUH/DYxnsl7/UgUE7T9AFM+v0Kt
 AAAAA==
X-Change-ID: 20261211-a6lte-dts-ee3220d054e7
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654956; l=2478;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=zaMb8GLBe3dPJnuBI/9yFDC+Gc5wx+A4wL/P6Vx7P9Q=;
 b=tcjtJTS9HWmpUdG3mzzyFbA2qqMtQgTPwbxdgr0JslTNfM7RnfS/bsPCyoJgFGqJeZf/c7uWP
 V0yaXbFLd2CBUY5rkwidVLlec3HmUuEFi9QgwHw/lJB4LLTOYXwfE7p
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_203607_449688_8F7E8FC3 
X-CRM114-Status: GOOD (  12.33  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial devicetree support for the Samsung Galaxy A6, codename
a6lte, based on the Exynos7870 SoC, along with the corresponding
dt-bindings entry.

The description covers the eMMC and SDIO (Wi-Fi) controllers with
their power sequence, the Zinitix touchscreen, GPIO keys, the
regulator based vibrator, Bluetooth, USB peripheral mode and a
ramoops region. The display is handled via a simple-framebuffer set
up by the bootloader, so its panel supplies (ldo29 and ldo30) are
kept always on. Values were cross-checked against the vendor kernel
for the device.

The S2MU005 (charger, fuel gauge and MUIC) is intentionally left out
and will be sent separately once the extcon driver is merged.

Tested on a Samsung Galaxy A6 (SM-A600FN) running v7.4-rc6. eMMC,
display, touchscreen, GPIO keys, vibrator, Bluetooth, Wi-Fi, pstore
and USB gadget were verified on real hardware. dtbs_check is clean.
The SD card slot could not be tested, as no card was available.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
Changes in v2:
- Remove unused pinctrl nodes accel_irq, hall_irq, wlan_hostwake and
  wlan_enable (Sashiko AI)
- Use interrupts and interrupt-names "host-wakeup" instead of the
  deprecated host-wakeup-gpios for Bluetooth (Sashiko AI)
- Link to v1: https://patch.msgid.link/20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us

To: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
To: Rob Herring <robh@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Kees Cook <kees@kernel.org>
To: Tony Luck <tony.luck@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Łukasz Lebiedziński (2):
      dt-bindings: arm: samsung: Add compatible for Samsung Galaxy A6
      arm64: dts: exynos: add initial support for Samsung Galaxy A6

 .../bindings/arm/samsung/samsung-boards.yaml       |   1 +
 arch/arm64/boot/dts/exynos/Makefile                |   1 +
 arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts    | 531 +++++++++++++++++++++
 3 files changed, 533 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-a6lte-dts-ee3220d054e7

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>


