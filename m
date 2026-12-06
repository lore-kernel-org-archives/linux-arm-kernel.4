Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B92606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 11:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SZ6d7MNE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfxGsyTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h9/YfU8hAAogatMrjbJ4n+NFjy89klzZE5sOYB9oooo=; b=SZ6d7MNEt00GQRHjzOfdH/SUoP
	smK8KWw8nF3RGoHUHA2gpUMpkvFNl6i1mIZPHjrNxrmF1cD7y1J2Yd3bQAocnh/U69/3S5erXt/Th
	Z5N24qokMVLEU5ORmYVEjk7eaRpincG2EzyHU/sS4d50PvsAgIL1mW60NS9qc97iOHOtIujA9e+Lz
	MXzNldmsSkErnjXatWop6fX1dsMeSXUYyLBbKU9BCkQKJUpRb33jwmqpUhuukLJaamSOnvjY4bztv
	Bb5V2YJTB5iicBZxuU935fDLRR8lu8arFetqQzpbR7VxaCsZbvWtavW1CJgFSV81PEDrHv/ZjyxGh
	ZU9RyOfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaA0B-00000003UmL-2iku;
	Sun, 06 Dec 2026 11:01:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaA09-00000003UmB-3nqT;
	Sun, 06 Dec 2026 11:01:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D107360DAA;
	Sun,  6 Dec 2026 11:01:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796554912;
	b=Pc3pg22vB7bQFdPJMFBbKwY01aVGPZCUsqIQHN0Zzblvryyzx4m12s6XQDFKxuorlhW8
	 w6OCByJh1mieipw6QE267UudD063N0whm9omFnuVUp+tU1BK4VQvAcTJb6/OzwjE4IOVf
	 trCa2eGjeUZBjn1cvUsjELRT6fX17MTcmScKqRqXMf6p1tA5Yo99c7eN1cZcl2iADvOd+
	 T5yrq2OlDSIzs96qs2qwznJI5Yiaf8U3ZVC2EbmLCgNR77oK4ULhU1mOa0Fkda1SCEn4W
	 7bg/v2x1ZkGaHJSbFY57Q8hQiEWTLQyG76+flhJRFZlULNA2jZE31H9zrF+cVT26o4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796554912;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h9/YfU8hAAogatMrjbJ4n+NFjy89klzZE5sOYB9oooo=;
	b=0gLLWZVIvZ7IygoXqbJtJBcX4E2/PF7maEohIgNDPvrVzW7yxwHGhx9H3gRrcc80b3sW
	 WyaohBlTLc8Fbkwc2NT8QEiheWMmkTG2nuNZArhTwLedLqI6OPh13DvGmiiJtRfmaWDw5
	 KHUvNZ2ZuUt93LybmW4GLvZw7Lpi4ZX9qpjuEaHnkzf4Pb3AISd3D2584L/1MWm7PV5RK
	 0yzx2G0vNyMfzCk3YFPGUXnbg7MGMa2RLSt1xZ4x4naMLk3BvmYl3rfOo6Mulzy1V3tb2
	 3ln1YCnQeOtodK4cUSi+g3nSPMA7Pi5p47wBpIeCIZczgthIMaCde0R9iV0t/8vXmbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 084421F00A07;
	Sun,  6 Dec 2026 11:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554912;
	bh=h9/YfU8hAAogatMrjbJ4n+NFjy89klzZE5sOYB9oooo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DfxGsyTjeaaEYALPKeEBx1ms20Jv+NyqTwOSKkE+0KOc8c/Qn0R8QTGMuOvd1rNLz
	 AwCiQBHsuT6rzkRK9hCQ7ZOTCUwawRQHw0D0eOL1iitNvHlyRUL4+Ocyoc7KVLC7ni
	 AdgBXYcfDAm4sWGKPJa4s2vhPm9WtR9F7AgPPatuVOytfegIMtpCrp5dmz7aSYnZlR
	 YOInbSj/HIe/ySMvjBvKIckqHPhYPUkQhS09TRTNhkKAEskH+9my5ANggf4NMYloch
	 N7rpYkwtq1vKt5Y8ZZFwbzhm3HQLM5dF0t19s+rNPp/vgSPH/hYQrjDoZUr6/NxU+M
	 15fp9R/oQ3uWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59BA850711;
	Sun,  6 Dec 2026 11:01:51 +0000 (UTC)
From: Tobias Merkens via B4 Relay <devnull+tobias.merkens.bayern@kernel.org>
Date: Sun, 06 Dec 2026 11:01:30 +0000
Subject: [PATCH v2] arm64: dts: rockchip: Add SD card power-off delay to
 RK3328
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3328-sd-delay-v2-1-fb1262882ea1@merkens.bayern>
X-B4-Tracking: v=1; b=H4sIAIlAFWsC/yWNS27DMAxErxJoXQYkLctyV71HkQVtMY3axi5E5
 9fAd6/tzu4BM2+ezrRkNfe6e7qi12x5HBbgl53rTzJ8KOS0sGPkQIwByldVcQRLkPRbHkAUPVG
 SrorBLaufosd834zvh3+2S/ep/bRq1sYp2zSWx3Z5pbXnkJCRhDm12DY+AJNq1/ojNIICHmMHs
 a9rYF83nBoJXgVwy5te4KY2Ae3lLL/jYGr7fjy7wzzPf4UNByrgAAAA
X-Change-ID: 20261206-rk3328-sd-delay-118411dab386
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Tobias Merkens <tobias@merkens.bayern>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796554913; l=1603;
 i=tobias@merkens.bayern; s=20261206; h=from:subject:message-id;
 bh=rmIvEf2q6/f/zT7V3EkuiXfJ73FBJgRt46JedqfaFo0=;
 b=hF8RYwwvDaf4bborEw7gv85ooDExkQA7zLk25ST1G9r3Y0Rpg/EDAFAtBh+nz+rlZySYQYPVk
 biDA4CqMz1iBE+mBKNpQW3pKiJ1wtJCm5eo1a2GrRou5/Nx0rTmBrou
X-Developer-Key: i=tobias@merkens.bayern; a=ed25519;
 pk=NAfW9h4kOowd5pLzSpOvPBsYHMMgTrtHAni4dVWfe5Y=
X-Endpoint-Received: by B4 Relay for tobias@merkens.bayern/20261206 with
 auth_id=1761
X-Original-From: Tobias Merkens <tobias@merkens.bayern>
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
Reply-To: tobias@merkens.bayern
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tobias Merkens <tobias@merkens.bayern>

On a NanoPi R2S with a UHS SD card, every reboot hangs until the
power is cycled. The board boots fine when the MMC core waits 1.5 ms
or longer after it switched off the card supply.

Set power-off-delay-us to 10 ms in the sdmmc node, so every RK3328
board gets it.

Signed-off-by: Tobias Merkens <tobias@merkens.bayern>
---
Tested on a NanoPi R2S with a 32 GB UHS-I card, on OpenWrt kernel 6.12
with the delay backport. Not tested on a mainline kernel or other
boards.

The change and the commit message were prepared with Claude
(claude-sonnet-5-5). I reviewed both.
---
Changes in v2:
- Move power-off-delay-us from rk3328-nanopi-r2s.dtsi to rk3328.dtsi
- Shorten the commit message
- Link to v1: https://patch.msgid.link/010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com
---
 arch/arm64/boot/dts/rockchip/rk3328.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3328.dtsi b/arch/arm64/boot/dts/rockchip/rk3328.dtsi
index 26c9f4558e..d552131632 100644
--- a/arch/arm64/boot/dts/rockchip/rk3328.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3328.dtsi
@@ -945,6 +945,7 @@ sdmmc: mmc@ff500000 {
 		clock-names = "biu", "ciu", "ciu-drive", "ciu-sample";
 		fifo-depth = <0x100>;
 		max-frequency = <150000000>;
+		power-off-delay-us = <10000>;
 		resets = <&cru SRST_MMC0>;
 		reset-names = "reset";
 		status = "disabled";

---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261206-rk3328-sd-delay-118411dab386

Best regards,
--  
Tobias Merkens <tobias@merkens.bayern>



