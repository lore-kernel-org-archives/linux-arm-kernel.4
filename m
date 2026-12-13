Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814FC606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FzA99hvH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neQL6Qjj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=; b=FzA99hvHbJUZMS/Zpg5LI5y5QC
	4TX9Bx3JTFxeQUqIZRUkVtxIHHDI74d221ZhD0drfwVm/UHr6Kju0RLseN7jOwhptegPo9d5P3Tc5
	mir5gtvk9wVG9bbVRVSXLiDHd2/ezGy3JCyqYSzgF1gkkmeg+rbl2c0lO+1nwKYezWKVDRQupDTwf
	V19bURwoGDnQARAifGDkCBCKLBqCcMF78wrCsrt9elErt2MHrXFhcoEt2Wb9R/8vwjDF1tTxDtKi9
	bUMUcFD5NKoe2iER5wQQM7OSNoMoe5cW5aclxoJNuF0Nq+oBYrbF8BzQyVpvFjnygXgeLPqsURe61
	6t55OLMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrMs-00000005lyS-3z0v;
	Sun, 13 Dec 2026 21:44:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrMr-00000005lxu-2Bu8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 21:44:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1893618C6;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797198268;
	b=084IJuT6ByC4Ug5FLvrR6+BS+mZ7JBKb/I+f+vWHlDl/wZDeOglf2V26rbw3myTw/Zu7
	 KpFtVjl2pnZM3YkcNTsICJGIYOLaETVSUrKBkJ/J/UB9iDrDn8ELErcZpQePzKO2ehl9a
	 s7qXIIGUrG6PfYbzna4l0HtjqF9NOaxvx04aVUMXvL7vRtglrJViaeyTUn/zgN1xrQnoi
	 EYBqtgp/NO8m1wxZruESi4LjRI/VRiwwmIjdpQiy+FL6NXBumh/3mvhVbecltGftRWOIW
	 L9ecxFOYs/nQs5mASGFu7+4RYWoQlXgPeaqgXFTffFOWLFfC3OzFGSuBmfgOn5q1Z/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	b=j0vcOsDQaEFLIkRpIX8Eo0AAwH8LoXgmZv7BByidHEuknvSOnnZ9yD7Z9d5dzCFCZMJD
	 k6FnOgnRDJm0PFZuS5EZiQw6NMmHBacGc+Z4XTPDqGeAD7tuI1x3LvIh0quwTv6/+IQZH
	 IKGVOOPNoE2I3gESGlWz1M7Uht5h0s25r8jOzcEDAdKveoMGljnH70i6I4Et6wc3O4YQc
	 /uAgcK9XndmJxNum7OZQ1aTaYycvQEODcVZD9sNCvHmqdaPU6IuaPyv+U8U9KuQfSeeBB
	 8vAqhsAJoFdGibynxT7A4p5lixh5sQF19UbHzcKSUfUdYfVTrlLD7gQR46TUHlJtzFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 055EB1F0156B;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198268;
	bh=D4yGG364elfKTy+9qsNC72MOTfyUWMwlMKIWsVuwOcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=neQL6QjjpYDKWm9HP21P7rfjycVRtoSWBv7oisErXxSpk9FLC3XbD4IU+O5nhhb48
	 o6k41obZLqSZRv9FypIMd/WFf2UQu3d+QOxvYsMabAKT+khW6+4Ctmo1DlD5GXN3oe
	 eUChbr0MFDtWz2Dhc7XzLPxNGm6P+/+Ka6RxApRFTEB2I5PSqZbMeqXXb0fFAIFeJX
	 0QwlZWYrBZ2nGdnpLYkZ1adiV3LtDiuWWnWqfdPU2UTitE1pZQMXkJUsXuGM0/MBDp
	 elKm6s42LISnT4KcfuMs67kkIUjn8jEVz5ij9dsAOp9n1PE0J0D/hXFhfbN2MANKdY
	 ga5cVGiJwx17Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8247253704;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 15:44:28 -0600
Subject: [PATCH v4 3/4] arm64: dts: allwinner: a100: Add I2C3 pins on
 PH12/PH13
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-k5c-dt-v1-v4-3-9405dbdd8940@gmail.com>
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
In-Reply-To: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797198265; l=1346;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=9BXrjqfrfff9F1Px569KaCSMgIZrH64PZ7wwpIZcxgQ=;
 b=rxFs1iwT/t0YrcuwjZZfnbM95p/UrbV5xo1Nsy3KC16RoQBN0YE/v4FUQFwCuJdgFe6VzVdYT
 A/Tl08o5vzGCwgYp5iMCym4twoa8jFsv64Bp+YUAxh68FNq4uVWtH8L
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



