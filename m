Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9482B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OqopAVuj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZidGnJiq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yR7aSyH0YA2C2AS+6Ys3lVjOBz4p9Dpu8+K2DZ+hWvQ=; b=OqopAVujVZ7yQqwg3or+2p++nE
	uvYzmDX3QdkLsUsMMOmlMj3qqaA+AYO5ZlP8Mlyg85Q0Q7QT7Rl3Iq22TyTmXrXK2kXEjPiMWCX+0
	bMZYeLgMEPM/F3Vsh70CW77NYsq4u6MerQrsUdMy6jXS3ldm2ZzVdD+qxTUKUCJqlv43FOt+ZAY5/
	VkUaSwYDGTR7XNGdZ8yzeIn/G6k1ZqIkYNMZ5Z3f7iwWKap0lzABB9TKl5ExLnPELQBtpd2h0iq/8
	ripUs4ejyeQbYIdYKYwmC//Kib0aFAFRnZcfwQJjyi0I0o1z35bq1L6r94uYVKdQH+PuNbNJJAphp
	RXzYcUIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYena-0000000AVuN-3KQ3;
	Wed, 02 Dec 2026 07:30:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYenZ-0000000AVu2-1xn6;
	Wed, 02 Dec 2026 07:30:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C194E4473B;
	Wed,  2 Dec 2026 07:30:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796196640;
	b=hygZ0Lrm+V25I9JATSulTOEJnijgcn4TPJx4WEBxaVBE3+FybV6PLcWeUDJyDIrOCy1p
	 OMSN7gDrG6Qrx4lcXYvB9N6cIXcVhk5rOSSSLNS95+mTCFBMViZvfSN8h/UwSE2pZsa/x
	 LUd7JbyfGfpyQaqdb4RnXGC1TJzIDhU41ahaCnpfOrmfcOAf/Hbi+tIxFx/aie8Iwflbd
	 Z+hgub0sQcfQMK3XT/C7wlKkEexa/zrHru/2dnH8tx07z6xwX+QvEU23rB2f9FzP/lf4q
	 cnq2BcluZiw6bw+7PDe/VaR7b0JolVTeaMRRgiC5z8i5F6oylndX0tzl8A+Q/SG42zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796196640;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=yR7aSyH0YA2C2AS+6Ys3lVjOBz4p9Dpu8+K2DZ+hWvQ=;
	b=jaRsraUswjGCuLW1+0hLKIKmMiTRbv/XJcq3h4/5cR5mDVNcQRi/YVrQSc4JD2sCbhMm
	 b7BVJvKg1KNqd+gvl2CiYHRfwrFU9MATn/nHIPa4EXYTDQKEBJOdiNlcC1JNxEII1uKN1
	 hlR29coG4j8+rGuAxjg3vnPx2GsjdiI1V0z8gBE66sSNFqkUNScEDOdb780CFZXVptJSt
	 iGUhhKIxGe2jfRWI1AS0yNkZQPPSI0TeJSmyUNQz4e/6W2x8QmE0VmfoupQsEMzUBYU8K
	 eHgkdeIQKWumiZVwnwV/UiwIyUIkT/CXQJLSl/13S8NEM8C/kp30FwQ9iryG3CF9S7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2C921F00893;
	Wed,  2 Dec 2026 07:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196640;
	bh=yR7aSyH0YA2C2AS+6Ys3lVjOBz4p9Dpu8+K2DZ+hWvQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZidGnJiqA+VmWtoAZUYdlKdCLbdWx4UM8GORhvfj17UWj/74NrQkKVCXB4OXA00Xy
	 jT9eJnaLwVetqaF9zWegYiNsdaDVztNDVcHw7gy+0SyyFR61wgzzRcNn4HwBQH8STS
	 bUgIo0qCUPV3bYYrUANJjeFZipShxdMkuS9fZ4TGfkmrnp2JDj6S16j/+LNNRLIPuP
	 22gy2D+yQArzemk0uV1rxeGdIaOyLQqIO20QuHI5TBsCl9Un0tsufW+6raRlXUbAfe
	 RfdHr8m4Git4Om10T9ETiiH6a7KPq8inJEqq7/UQfdVtlK8QA46le4n5ZsOyAlpiwX
	 Njf8rYGLiVJXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40CE64F2D6;
	Wed,  2 Dec 2026 07:30:39 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 02 Dec 2026 07:30:37 +0000
Subject: [PATCH] arm64: dts: rockchip: Lower the SPI flash frequency on
 ROCK Pi 4A/B/C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-rp4-spi-10mhz-v1-1-1aaeeee61442@iav.lv>
X-B4-Tracking: v=1; b=H4sIABzJD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbVGCiW1yQqWtokJtRpWtuYG6WbJFobGRmmaIE1FNQlJqWWQE2Lzq
 2thYA1NP5PF8AAAA=
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Stefan Nagy <stefan.nagy@ixypsilon.net>, Dragan Simic <dsimic@manjaro.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2878; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=mQfz5XksPxkM/3p5lYr4bYSQ+5uPH96rDXeoV4fJAIU=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNn8J+XOGp3YuHFj8EOreqYLh+42+qo73XA1DFNVuR55i
 +2K/eq6jlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjCRH80M/1Sb3//fE7/s0LYY
 tmMhanFnso4cXGU7vVo1Ore7Jfqk6XxGhrZgTd1bZ28ULfNIP3238fzxnpYUDtXzrLt/fDzXKLZ
 9FgcA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

On a ROCK Pi 4A (XTX XT25F32B flash) running v7.4-rc3, reads from the
SPI NOR flash come back corrupted from 16.5 MHz up. With clk_spi1 at
198 MHz, three reads at each of 9.9, 12.4 and 14.1 MHz match a 4 MiB
test image written at 9.9 MHz byte for byte; at 16.5 MHz every read
differs from it in 90k to 450k bytes, and at 24.75 and 33 MHz the JEDEC
ID reads as ff, so the flash is not probed. spi-rockchip caps the bus
clock at 50 MHz and divides clk_spi1 by an even number, so the 108 MHz
now in the device tree becomes 49.5 MHz. Raising the drive strength of
the SPI pins to 12 mA, or setting rx-sample-delay-ns on the controller
(5 to 45 ns), does not make 16.5 MHz reliable.

A Helios64, with the same SoC and SPI1 pins, reads its W25Q128 cleanly
at 24.75 MHz, so the limit is not in the SoC or the driver.

Go back to 10 MHz, the value used before the commit in Fixes. Tested on
ROCK Pi 4A; 4B and 4C return to the same earlier value.

Fixes: fa16d7a820e4 ("arm64: dts: rockchip: Increase maximum frequency of SPI flash for ROCK Pi 4A/B/C")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts | 2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts | 2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts
index 32d6bce5e3d4..f2530339593c 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts
@@ -19,6 +19,6 @@ &spi1 {
 	flash@0 {
 		compatible = "jedec,spi-nor";
 		reg = <0>;
-		spi-max-frequency = <108000000>;
+		spi-max-frequency = <10000000>;
 	};
 };
diff --git a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts
index 55285c7c6e54..672ff0b1eb6c 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts
@@ -37,7 +37,7 @@ &spi1 {
 	flash@0 {
 		compatible = "jedec,spi-nor";
 		reg = <0>;
-		spi-max-frequency = <108000000>;
+		spi-max-frequency = <10000000>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts
index 5dc5505b58e2..12d4a4d95783 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts
@@ -49,7 +49,7 @@ &spi1 {
 	flash@0 {
 		compatible = "jedec,spi-nor";
 		reg = <0>;
-		spi-max-frequency = <108000000>;
+		spi-max-frequency = <10000000>;
 	};
 };
 

---
base-commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7
change-id: 20261202-rp4-spi-10mhz-7076c8a3269d

Best regards,
-- 
Igor Velkov <iav@iav.lv>



