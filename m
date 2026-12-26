Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407D7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 02:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZcieYcz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dW4hbTm8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=; b=jZcieYczwVM+fmoZFKbNyOb8O1
	D584S1IVI5FdTB/pOw4yFJ+C5YvyKcuGtrm/PhYk0k57xVbRaqiN8EDRnkoix65PP9nHV9R1URqQw
	CcXGNMBGdCQr2A6NKNTL4Q2HdO/GdQmnhFV/4wbYz4GIHmTldnX4whA4JSHZNVdqvgNsJAdOWzhbb
	Kjjbj/AtPmeau8emiH6DPG6F87tIV6IPeYC/G6l3qjKfSV/i1g4jMkVvGQVFSjJ6u2QrobhdSDWNG
	CQOjPp+3jxTGVTDR7TRUakGnn4RVbQHZnsI7npPDZlCsjMR3xZvqHRUTQ6s1wPi8atky9/wALBiil
	9Ob/0UOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHrN-0000000Gwfg-3gmp;
	Sat, 26 Dec 2026 02:50:17 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHrK-0000000Gwen-3ymt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 02:50:16 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38d2a81304dso905728eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 18:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253414; x=1798858214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=;
        b=dW4hbTm8uyNTiFsdR8vzpAZGrAP51440pyYGvqbYlwD2FrGjOm5XM7GmDyLhUlgC8i
         RA4c6Ht+nqWPidbzGzv+DYwf8QBN6OXJA0+gzNF/MsVakyAh478PHcEoW/5I461lJ9iU
         iR6KvG4/GJZj6PDDsmrGmOi8dtvSwvqOWQgIO4MiyCPez53g1Z3p9bJXACthg++OmnBc
         XIjIZZU3Q7RHkjXSWurhH8yWCUOsL4bVQUAF2HIiIPaWeFVBj+VseHb4vVSekKVEm5Az
         o8WnTs+t5vRjYvtmcO2SlgHXaTXcO4OBHogWyNv5diAgkQljKA+sqsPeYtAWvseExfYE
         eFhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253414; x=1798858214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2EDDmQMr2yqgagGTJsSILnRoDa7OCRDDRchhG+In2U=;
        b=Hdd/vP60KLfd7LikvkQIQ8vrwxADrsnWhNmFb22KwGHlMR73DS2//FXMN0xgYmp9JW
         z/GiDYV+JyvYzvafVSWszC2+GA2EMlasWDwrTdhHocOrh9MRp+M4PXrZ5PzPvoNlOv7m
         8C/j3upQZW8+GCJ5K985w9kU77VCnIaGUhJVhbSmxUC7v3ebwko8dbA6/zfZ+DxKskpQ
         86pghD9vs1nmKckF2rkJrgad35WuFgsbxjfK03eeVYuv7gIoKjWaNjNyuZ3p/BqFNfRQ
         Wbjx+K88DEmUuvcLuCYvvDApxfE/pcSL1QW/O5sF6gUYWDXcy0JoddaaOpBmrw8Ele7/
         1Xcg==
X-Forwarded-Encrypted: i=1; AL+hErGi97Swu30lUmDuyIdhbVt5tjcQrtFQuKUojs6TzkkurWNvzvcYvfZv0qWVTy+MGScrQMgC1fDoEXvrLNSAGtFs@lists.infradead.org
X-Gm-Message-State: AB4q+uEclNgNZOxqKzwYd19l7TYH0qEGZBJbLXrVpuJj8DwyDqtXXZY4
	7A1EoxEgIHEJfSI5ZxDMB1+r/y7X8FYGAYP0p5Sxn6FQBPCwnQ/NsPwVa+BFk769EYc=
X-Gm-Gg: AZFdTZe0S+kB+VgDymBx6A2av1Bwza6WP3aFnRR8BoQnowRLhDJLjOOo13zStqoOH5n
	SUKQmP77PZqj/aOzH0XEEMMMui2uJP5xKR2ml4s72xtIKDBdSP6jCnsTZ/SiV/nAaK6+oujL3X7
	JiOi3npmU9mGDGJd4KPs+UpOF5clOFpehuEoLlo0btXaYoOuDVbzumiuFqTu2DpG1B8AOZkH8QW
	9L8Hm4nrDiEgZcUT7edOfgJg29cm4A11zwX0UkA+FKvJyeNVhfFaaqa9Il8fBVRFsf7VQRsFS0K
	LNvs9LKPcuyuQMqTH76tbLSp8HB81qnEX6dDkG+r3LK0dpoU5FnYn+ZKbt1MInnqpVSyUhknBTg
	wclZSdcZdOMeBAwz2aeW0Sb/P7KPh4AWDws3BbVJg0MqnNPNS3ibTG6Qf3krrAtdW25g2+w/csT
	KK1ZI7KXgj848TpwUE6D/hOcPfdiPAT2Qf9I/8V/Ht1rExmTHJ8vxgnREh1EUMxM99ZEO8RnUuj
	lK6p5F3xIVec+yi/i9bTnK3RNQ2fZShHyegNG7KF02TA7OzhKPIhdFjx0mFkjuu8FHejroIx+eT
	8ACu0hnoyl5rUIDlROPQyiVt6o60yNRTZW0buFFz864z9TpMhQ4DPgX0BSKzbt7z0Eyo1I8jFcF
	x
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr18714616eec.10.1798253413601;
        Fri, 25 Dec 2026 18:50:13 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm61127128c88.9.2026.12.25.18.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:50:13 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Coia Prant <coiaprant@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: rk3568-photonicat: provide PHY ID for SGMII PHY
Date: Sat, 26 Dec 2026 10:50:05 +0800
Message-ID: <20261226025005.3903917-1-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_185015_018035_FD1EFC2F 
X-CRM114-Status: GOOD (  14.66  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SGMII PHY on the Photonicat board (YT8521 at MDIO address 3) is not
reset by the bootloader on this platform.  When the kernel's MDIO bus
code tries to auto-detect the PHY by reading its ID registers during
registration, the PHY is still in reset and returns 0xffffffff, which
causes the PHY driver probe to fail with -ENODEV:

  rk_gmac-dwmac fe2a0000.ethernet lan: stmmac_open: Cannot attach to PHY (error: -19)

The reset GPIO is already described in the PHY node, but it is only
asserted after the MDIO bus has been scanned -- by which point the PHY
driver has already failed to bind.  This is the classic chicken-and-egg
problem for Ethernet PHYs on Rockchip boards where the bootloader does
not perform the reset.

Bypass the broken auto-detection by providing the PHY ID in the
compatible string.  The first group of digits is PHY ID register 1
(0x0000, the OUI MSBs) and the second group is PHY ID register 2
(0x011a, the OUI LSBs and model/revision), matching the YT8521.

The generic "ethernet-phy-ieee802.3-c22" compatible is kept as a
fallback.

Fixes: e977e7f46472 ("arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat")
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
index 0de422d67342..22f1554d52cd 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
@@ -361,7 +361,7 @@ &i2s0_8ch {
 
 &mdio0 {
 	sgmii_phy: ethernet-phy@3 {
-		compatible = "ethernet-phy-ieee802.3-c22";
+		compatible = "ethernet-phy-id0000.011a", "ethernet-phy-ieee802.3-c22";
 		reg = <0x3>;
 		reset-assert-us = <20000>;
 		reset-deassert-us = <100000>;
-- 
2.47.3


