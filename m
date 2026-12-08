Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07E9606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ED1//BED;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSlacIXp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=; b=ED1//BEDcY8iR5oorqoWMURh5v
	761o4O4zT/OEblvXR4fFfhRZnM0foRtyAEQl8QYR/6siR7KH+bxwiK5jgxNdNUwALiA+2Ro5n1fbc
	xZN4+aW6kez36ELufkPt8M9sPal0w5HWvgFjU3byv29oUfyBgviA30jVC5kixyVeNJLdn6/O5RFpO
	8LIhWe39vRJE4Gh36FaERScfX7Bb5B35jRhyB0/+EoO3p9ST5MpWJ/QzUCz3aDgZuUkWUFdopQuds
	whETmloTF+DSyZKeW47oB8QVA8+IPtioaRosz7udnSjORUbC7SCU+0HK4fC1PZsGJUMkD1sRXEotd
	G+wgI1aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaknt-00000007xpj-2Lrp;
	Tue, 08 Dec 2026 02:19:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaknr-00000007xof-2cUv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:19:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1AEF543450;
	Tue,  8 Dec 2026 02:19:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796696379;
	b=nAiHy0F5MbdBOhs3EAeGJ2LEMY3JfmM2YMlE1LRaSpTdxDrEGYn8JPmthThKJxuhdQaj
	 yH72/ZLJ5LYmQMF8sKlZmomhSpakn3L7O5G96Kda9KMwZFt8X9rL92W+iAa5d8msp9/E6
	 HPdGQa8F83csDSymEqWf21aFMpi9nz7J2ZJYQIqclzHwSJrkMUrIJNIUobsMWBwJO86Yi
	 6BuSOKYJrAl9fcJt2wiNJSEH+sOELLyLiGUDkZaH4P6ULDmoWmPmmFdhf31STH0TpcME9
	 q4bcJDhFkP2+SKPRNJwsAUVenvZp3BEg5oBa44tUd2Eic9xBl2U4FVjudm+q4wPdvQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796696379;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	b=SxOzlVLUzq5YUQw6f7+lis7BmawDIfaw9RMUZVjXyRDi/2eEIfSuSeJuvL3pmXDMcj97
	 yYdyVshy3mVy4HY19Wpk0JfgBI+6UYHnOQJGzhCyFEPwAec/h9ldLa3TV4F3soyvXsnpE
	 /D1FilIRAz02nthfEKDTPiddAt0mewQRo4MaAc9i80w254YVJM34tZXrDTGRrUhjZFu//
	 mYJynGVICGu5GfyxYIVuWu+zZ18jyEsrwm7kV4orxDQ6QwEzpch7LLA/544Io8Qk3gARf
	 YBfThUGGnaJd9gzd+GNB2prLlIJJi36RA07Jr7laKv4nTi0Jkh76YMHPu3tKIegaqtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEB401F00A07;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696378;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OSlacIXpaNtSxGSa72g7zM37qe0SSp7tn81h8IKWvXuJDc4l9upVSdURxYJwyiS1S
	 VYL4fXEHJKjzQcNY9NqW6nIGo2rn4YN4k+GQAZn4RP1fbuTSX+gZJ4mB5xjl0L0cFn
	 2IQ8m3Afq89MrDSII3IPIZrVbJPui8N7NOuIT5wkL+9BAJ21F9+1qEulaBx+wbg7ni
	 vupxHgtbD8hWD1yks30EQDTWIifz+xil0MxSi42sLRMRGndyh6bWDtMlv/NaWVLRJt
	 48Mw+VnO/HnJWrPUekm76Dspi4G39biekPbnqkddRRxEIo6S81XD7dJg972y4Q3KYL
	 GEKT4PC1rahsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AB71510BF;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 20:19:38 -0600
Subject: [PATCH v3 3/4] arm64: dts: allwinner: a100: Add I2C3 pins on
 PH12/PH13
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-k5c-dt-v1-v3-3-e133fc771748@gmail.com>
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796696376; l=1346;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=9BXrjqfrfff9F1Px569KaCSMgIZrH64PZ7wwpIZcxgQ=;
 b=4OpwWYJ350pL56nLTyy6u242k+6Zdg7DmmchV7fDAqtmSJ3x1SJN5aqmOJ8JHVVJIW9fTm01x
 1+7z5y3xVpDBlsjxUrBK4gMKxzWkBxpoxQz8GsS9+RbLbNTKgPDBJzB
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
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
Reply-To: rajanyadav0307@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rajan Yadav <rajanyadav0307@gmail.com>

Add pin setting for I2C3 on PH12 & PH13.
The KickPi K5C's RTC (Real Time Clock) is wired to PH12 & PH13.
"/omit-if-no-ref/" keeps the setting only in boards that use it.

Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127; no code changes
- moved AI note below "---" line
- added Andre's Reviewed-by

Anthropic's Claude Code (Opus 5.5) added the 6 lines in v1.
For v2 it rebased the patch onto next-20261127;
ran dtbs_check, a W=1 build and checkpatch.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
index ba6020989ce9..8ce214db1e5f 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
@@ -210,6 +210,12 @@ pio: pinctrl@300b000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 
+			/omit-if-no-ref/
+			i2c3_ph_pins: i2c3-ph-pins {
+				pins = "PH12", "PH13";
+				function = "i2c3";
+			};
+
 			mmc0_pins: mmc0-pins {
 				pins = "PF0", "PF1", "PF2", "PF3",
 				       "PF4", "PF5";

-- 
2.34.1



