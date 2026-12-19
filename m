Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAFC606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 10:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lPo/CPBR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUq/sPE3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rFvMJa8yRN9FjagZ7ePgXKGCwUJJgK1tSLZY9eK/k6E=; b=lPo/CPBR2Xs1Ev9BagIbufw1+V
	OEpYb7n6MwE9mIFoTXVymEbLYodyjhU0sCUMoGieOePWvFqsgfmGPDRKrHKUMoRKbPt02CoMwLx4n
	9RR6ZzeNgw1Q8HoLazhTs2Gzf/TNijQDkCj749r11q9maO12UoRSp1G7+w78R/WXgbTcDwJllNtOB
	e3pZ+c8l+wA5PuKSrKkfL2MEpS8yNqo2sq4GPsX/eW8+KY3CZCkj4pamXkfyVT636CEsg9ZRhTHS4
	vqh39nYQ/9QXxxbHvGc6XCiilPaQboVwrSzujup+jk1M2oaogSt/9wjOqwilqHmKiyA0vwgk8PMOe
	dYVYoBtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes9q-00000004d4Z-42sx;
	Sat, 19 Dec 2026 10:59:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes9k-00000004d3h-3f4s;
	Sat, 19 Dec 2026 10:59:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5368D60D31;
	Sat, 19 Dec 2026 10:59:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677956;
	b=AiXayCWXwx/uX2GEVCR6M2PW1I+T7EuDWtgFzRzkofGs+qsoqW2ywXs/KEUhLMbQpIoz
	 LXCEpLKPPa0DXmIccxJmHT0px4QS538D5kXxRlePG6Y2GWcqBZUyZJI1NABQLVPAmCSPA
	 TQ5KFk7+aYNzUgS6FMvg1ckB2RzC+ZGTcRKZD/V6v402Y2v3f8yCWWORbajqQ6uh8TzvE
	 /U4sRPSlJPHPnHMKTXcRw+M0OjjO+ZlkXIw1t1GkEywRb4mxG1N65YEi1g+TWxl6Lx1HZ
	 ZOgt0+Bf3nMI+YBUydn7+eGGc/HFa6ejSh0GXO3dVY+4++D2mwJd4mJQ/ZzghKSl0BQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677956;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rFvMJa8yRN9FjagZ7ePgXKGCwUJJgK1tSLZY9eK/k6E=;
	b=0W4Q3s6cxcxAC64oCGaga5lxSebhOjXrV8NHXp2Ad7KmOt+EQIlO9PbW1P9fYe//VEBz
	 RLnuyE516X2GgRsMrjXbIb3fXhpS4VVgvbenzZrkWWH6x9dMWHKNarVEIngJoFSHHiBQY
	 ipCEoDs4l1STcUB+86YSgcG/cefMQ4PCKN5AATymkZZb9fI1YbdQ5IKVuhDOQN4HluC8T
	 RNmgR7HFopb4W188F+jvt0gP9EaBshcHsl2u1Hm/C/y0u9397821dvjbbGMAzh4s2pHVd
	 e4JZ5asFfZD9L0HqNJDNOuOi8EK9pCutcXXjZyp4IaMeTVSbzLIz86Ad/D6pI7nBkZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D7AD1F000DB;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677956;
	bh=rFvMJa8yRN9FjagZ7ePgXKGCwUJJgK1tSLZY9eK/k6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hUq/sPE35zRWnWKKpWCNe/oTj0p58yThdRtuFYvysYxXAGDSKXRQ4Ia+F2rMVLNIu
	 da+nolfWFgC5dVuGbrf4ERoDJKLqXeJRuSjN6G/DmetRtlEkiQF66djHAOX1uGemS6
	 SJtur5DNI4M7Bne7moF78b1tM6PhhO16pX3FkEYaB5+0O5h3sA4FwgrdwT5diR8vT5
	 n650laFGfKn8Nktj8BvyY9/GK8vcoWZjbKmeTu8BvuPS4ur49Bt/Owr4DYvJH8MqZI
	 G+5CjvWJyKe/F8D0d3tY9FEx3BgOGEh35I3ambp75naSHa1pgD1lyAbHdQTvVug1wx
	 YvndkqwxHOFmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19E9755826;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:09 +0000
Subject: [PATCH 1/2] dt-bindings: reset: amlogic,meson-reset: Add SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-sc2-reset-v1-1-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
In-Reply-To: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677955; l=1165;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=+00sIEGVoXxjqMtnDlrBc3pmj32s/1JYQzOFUKOnhuM=;
 b=RI8sL0+wx9d/D9x1kWBdBmyxCnffD2AVoAmvzeQfNUHXoG9h6k2tFg7iCh4Km5ZCS1wOja9li
 b0aiQcsjxkQBxze78BmLDocnLrpFtEWZoKT9ZQhyWAmkz4FK3NnAZuM
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Add a compatible for the reset controller of the Amlogic SC2 (S905X4)
SoC. It has the S4 register layout; the reset lines it shares with S4
have the same indices.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
index 150e95c0d9be..6b8e36dfbaf3 100644
--- a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
+++ b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
@@ -19,6 +19,7 @@ properties:
           - amlogic,meson-axg-reset # Reset Controller on AXG and compatible SoCs
           - amlogic,meson-a1-reset # Reset Controller on A1 and compatible SoCs
           - amlogic,meson-s4-reset # Reset Controller on S4 and compatible SoCs
+          - amlogic,meson-sc2-reset # Reset Controller on SC2 and compatible SoCs
           - amlogic,c3-reset # Reset Controller on C3 and compatible SoCs
           - amlogic,t7-reset
       - items:

-- 
2.43.0



