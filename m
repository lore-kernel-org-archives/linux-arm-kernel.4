Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD678606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YK8PgG29;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFl06dbm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O5myOevqnF47mWlkNBydfX76c1ixCh+yun7aAA+cpY4=; b=YK8PgG29AGzLSesOhBge9892wg
	7qTtzs/oZgVLp6BpOhi0CqXXU/g/+pFdLcDFMcdleAXx3m0pU+TDHFfV5f8HPNNAk32NT3NBAbsYb
	3qvmarTAHVJsYrMgdqOur8gInh+vMftI1QODHknfIeDCohI24+7wc15CaY14Dcoasg9dJGiGjYQFT
	0RFmuJHkR9T3yoCO/WCr3WRCpCaBHvG0wAMooN0ziXh8NM/kKR2GBjw75k5ScsNz7A0GFW4oSMuWM
	KnL2PFKWFXCYlDE2AoA6NAvv6hNHleFw+xex5j2Va9ticilamIHCvXMcZmsgBpiJ8HdxY4PiA3AfQ
	UtPhnFlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsYK-0000000HI9z-3AtF;
	Fri, 11 Dec 2026 04:48:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsYJ-0000000HI9R-0G3V
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:48:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB16B42AE2;
	Fri, 11 Dec 2026 04:48:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796964494;
	b=CLNWF9hv6oApHEoGzohODzfJw6tHysiG7mCgG5CKjaLkAN4xRF9QX1ukANEWXGzlwZKS
	 1oCClZAk8UoZcoNU9+nGG/3Ub6RL7bUjcf+6XX+S1mLlEyHTIdUd6VVnNZ3kHEerHp7sU
	 ItDgO4bAZBZ6Y8UFYV7btCr1xzZPNdwDHOjR1W37x1XFfvf2gboXu4vkQdWs7ALW9b32b
	 /p90tSQYk6Taq1qromMe44bmw3Ly5qLQvyM595lwf+ONWgKIRvEqAHB0ciw3h037HbRi5
	 /LhpoIK+xoarl6U+qmex5+IDL0v/SldkIiUNtKELn9wrYVgseoHsaKj6q4RoP9kF3Yw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796964494;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O5myOevqnF47mWlkNBydfX76c1ixCh+yun7aAA+cpY4=;
	b=aKlYs/aFT/avcc56oU2iUiXLnH4OpPcI0zul0NiJwQk8YuvF+oACEinAXOpVBs9ItwzM
	 IeHBuR3/qI69ZbIj1TBbHEKtdQhxfwN0JD/kTtDG5ygrMxw1yS5oM82GqHqdkxmCWrFuN
	 RIrGC0BDLZ34e3lFCe9VTF0JhVSLRolTGQIta4fvk50017oCAnpRacEDUNJ/hTo23T2xT
	 vlQFoMB7VhbjlhzbbJLuUCByX2E05ainVihv21fqdABJdfsvbzhyDzxWeST/Hjb9HDBBv
	 DFKm81vjDiXoGelYVaRXnTU28sG2WVPdi+in38JIdYIaypgyRr5GN5odKUV/PolcuLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07E6D1F00A06;
	Fri, 11 Dec 2026 04:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796964494;
	bh=O5myOevqnF47mWlkNBydfX76c1ixCh+yun7aAA+cpY4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LFl06dbmyU1+ubLGDHvC82ZI0QEDuaImClgRhzkK2YSbwseCZ5nlKX90cMkWtnH8U
	 hkJWFTSZbThHpDRvHbmaZdHDMFxjRRAv/f8UgZBH9Hah1NxUhC5DbCd4mzFyT25oAp
	 8yeONoebm/wIPlBXjh3jLqCJI8bcsFJigrDrl3K7/L9o4PLB6hM7TtGFEXSWLn019L
	 jLjLED+mJ1d/K8e+p9itETBt7+dejF4KBBUgVJhyzpvM+/dEm5l2STWnnZTI/GIK9f
	 p8/xpyDsnJgeTCnddH8SJlGNzqVGeFmD4MLxIFQISTd3T3pGEjlofNCkqtC9RaK797
	 oegScF44eVnuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88273524F2;
	Fri, 11 Dec 2026 04:48:13 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 04:48:13 +0000
Subject: [PATCH v4 2/2] arm64: dts: allwinner: orangepi-zero2: Enable GPU
 DVFS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-h616-zero2-dt-v4-2-51730d5bcd90@gmail.com>
References: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
In-Reply-To: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796964492; l=943;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=2VPQ89LdbQIbYeJKcI9d/UV/x0hgMKQXQJH7Qt7dD5E=;
 b=gRWfMbVPEr8Wz+Dd836E6DWm+Og4VlmT7CV1a68g+umcGYz7SCRrNOw9V1jtxD2Sf8pw1F6JO
 nzoRBoXOGY3D7ej/jTlc3poH/GFeLIlikXkvKxI2pbOWO9T18E2SKDj
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

The Mali-G31 on the Orange Pi Zero2 runs at a fixed clock. Include the
H616 GPU OPP table so that the GPU can be scaled between 306 and
600 MHz with load. The voltage window of every operating point overlaps
the 900 to 990 mV range of the GPU supply (AXP305 DCDCC).

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts b/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
index 7053b725e3b9..cb096817c461 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
@@ -7,6 +7,7 @@
 
 #include "sun50i-h616-orangepi-zero.dtsi"
 #include "sun50i-h616-cpu-opp.dtsi"
+#include "sun50i-h616-gpu-opp.dtsi"
 
 / {
 	model = "OrangePi Zero2";

-- 
2.55.0



