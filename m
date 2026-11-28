Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A33606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 23:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lXo5ThYv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Av/owrfv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hX7uxMggWEilth1NIxxGc6EzKaZczhIZes2qGD9MMi4=; b=lXo5ThYvRn4nJKNSDcABDWjpNq
	rnb2QBPOXtTB3k3qRuGuVuCJdVkxlzPAcTdXtB51CRm9JvGw27RvRtjwys146mUP8PYUS+GPK98AF
	QT1hlAtnE1nqszXx8XSD3WPW3xydKUBLz1Ux9ytVN/K/BxJnOpMiI54YSz2SZVBx+BiWGNvICbA2P
	BBdGqic/JIgR8YbLb8cAxHlzdtdLFhfGsko1CcmuymJJu94XI391cb0MM461fJT03NgoSP1Hlv46P
	C9WrWjA02emIuxzPmX0z8zbZAUZu/etaD8Kgw/pLH61F/WLyXGVnckoqr9bWGOkrFLQJIjO7YySNF
	tRS5+DQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRum-00000001JOo-3q8p;
	Sat, 28 Nov 2026 23:33:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRuc-00000001JMt-32z8
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 23:32:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 778E844942;
	Sat, 28 Nov 2026 23:32:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795908778;
	b=HP+BJs6QeKErsNF3i1Bk6/DwVAxye4KdWm9oo3m0c/IzxGobPTBm6Gt8cxq6Ju8FwVXn
	 lff+WI7WjM52uxPM06mweDpvc6iwz6+zl+YNbHw4RyGbg2n8yddZMJeLtpN1XSVKpl/OS
	 D+Ip5Frgim7X2cGwySDNzUnW0ldXp9LeEPp5nvh68Hkr1YaKRY4H/94T4w9KtTAKjbUEp
	 1Kdm8Kg218JD2kDeE3bOLGRWC8YCVcjgBIUOwjqvvcn6ViVzcB99lYMqWCOQyPxuKwFX9
	 0GuA5ExKU5H9pJ3pjpWve2UaaEPZrgBkr/XvtJG4CtS2F1TEjgEch6fm9tMB2YTPNmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795908778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hX7uxMggWEilth1NIxxGc6EzKaZczhIZes2qGD9MMi4=;
	b=VyrvL2ATlnuCCXwfBaJTZ7D24jjEIn1J2BEsYqzpqwlLjMcs4r4CsrwSTnIKjCuUplaG
	 avUUOhkuEkahBBNLO4Y4arYgh2igbK1OT4h5g2zwFl7xUBCaFx2qbYudkOUdNoe5uVosQ
	 4E2U7pdqwfPZWxEsk5ex4+y23uK+15qYhcoHVf80pthGQxhj46Y0p72gRE45thKCGn/ME
	 zu9Ajanqdcsf68ZkKbh+1j48BVGqNaFlR0G+BJKjd3Q+PiEatfTgst+Waw/u4HGZ1k0MP
	 SkEdAtEFdtTCYhMPgUwqhe9DXMT19S8J5DriMC2ZlIg9Gcd9PzJMFTcOUhUEKAfoNYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1B211F0089A;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908778;
	bh=hX7uxMggWEilth1NIxxGc6EzKaZczhIZes2qGD9MMi4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Av/owrfv9CcUi39y8OwYpOEUzW41g+AmaDmlfumxFLh8GphXKhU823ChDCRcsGlv5
	 TvdBUyXLdkgo8EAK5335+jmsbknn+srAugukFSOH0PvoeAcYec5RKyuDp5MwD8HOYJ
	 7YRFi2dnamp8tRtiGbp7wQpF3tSxcGbWG7l4AFPbYrTQG01aUqypMrFZcyQivcWx7C
	 De5/F+gn3k8Y2r+ujaXdtAWDmCun5cwSPLWxtmvlV92yaom+ZE79J+qM3N9ZrGZFFB
	 FBQMbXaDBDxM6GbfU9Im7mrgRX+G5UZajU53tntGhkulZs9GXRHCLcoYRxAriZLVbO
	 GrskpxjTb4M1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7EBDE4E2BC;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:32:57 -0600
Subject: [PATCH v2 3/4] arm64: dts: allwinner: a100: Add I2C3 pins on
 PH12/PH13
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-k5c-dt-v1-v2-3-eac2647049cd@gmail.com>
References: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
In-Reply-To: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795908775; l=1346;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=Wj2ZhrXUK+Nov7yo3N6SjKe8vDCkbkMgQ946xvMDykQ=;
 b=IHjeE9mMSb3KGUZGhk6bSlF6vDWTyJkGtn6xmCHiVfQl9ripKn4t+DpR9krG+atJlAdhUMVjO
 +i+2t2R2ZN4A7PQdQuPF/iFh3q4IEhW2Ctr12sGPh36D0kGXDNMuVeE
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index fce91dc2c280..3b53d64f25ee 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
@@ -215,6 +215,12 @@ pio: pinctrl@300b000 {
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



