Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA3E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 07:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z5L4QMUw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx6alRk8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=; b=Z5L4QMUwY/aSTO6Vhjs08Vv5Vz
	hU98rA/BiTnDsgIHB4/zQLNgQJRmy9M0GxJ5+aub+ZU0T5rnvvXalC+vJSlGych440VQur+HJamdf
	W8WQdkd8c2yF/+t6pRP4lzDcwY0ADhM/hL+16ZVbFRqCNTNrmJ/3vfzOuAdebqWb7Xko6peMs0en2
	zp4JDLHFFFwI2vzQG6smqMF8tXDu5jRy8ZiKmp2GtidPgTxIY0cvYGvTg7807XINKFunppYue+uLP
	4ILCqjmpjFkT6l50fUryoxedFzlma4w5MMc9gnmnyecWejsN/xHT45g+NfBUU00s7RZ/ZMPTHYwC2
	1HHtAXbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjX6p-00000000wuD-35Vi;
	Fri, 01 Jan 2027 07:31:31 +0000
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjX6n-00000000wtT-1nXu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 07:31:31 +0000
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so4783110a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788688; x=1799393488; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=;
        b=hx6alRk89K7TxlayqgFvd9b4ca34Yi9mBYNUllQPDG1LBSA+VruzvKUPx8KG3/GzSk
         VZA5JWRtVT9FAqXQzT6jhZJAlQmimQnoEW1jlawVjChlgjyIVWjmgNiReo5CElk3IA9u
         SV28qVgxijhAExhMP28UZAu6XgU5h1kWD6AibRIsBobY5Jso5XQQtRoyz0LgjLGwZ0M6
         xRUVtrcTPpmUkjpXkKKHiFcddfPMSDw01eF7aAOGubeitfh6OAPHjpQtVf9pvmMADLYa
         xub7OQIZLG+IdMVZz3PpYUu6QBS1+vZ32W3jwW464avTEhSIQGg3p6kXiatjdnnMjvy0
         SiKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788688; x=1799393488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzYc1cb7DgYITMxZ0b+m+fXwgzHzwF/gxwohgPrrC6U=;
        b=whPs8sRkrhLJQR853Ytu71SmRyd6X4byGhx0leuGSbYRT1xbKF2DZdHSkhcHQ9/813
         Y52TYcEY0s4J1eYMYm/dazQVslCq+MJPyG7pjFU33JOfqOXYuQv9tjdNeTQnmScejICB
         XSvhI/UEGT2r9PhGVsVO+MLS6gdrUlJ0Fuuo+cg35rX5uxTQdbl6qTYyviSbRvnHwYfU
         I6xiMazrTejwbpn/nBjoPtvu9zKyo5Ep157tnzLP1WKOGlJ49EQYAygGTbcjb02E3sgn
         o8eTYW3LL1jTeQtnDlaR4HDDBLUKdAt74pfsNgh8GXv8xL/lVXFJjsU/3y5lzTU6e/Q0
         E9cQ==
X-Forwarded-Encrypted: i=1; AL+hErGrPkazNB76xLYVsEGi76BrNM4dAdn6TlVdryn93zA1G3qpRPsYAnCd7WWOioCao7XlWHK2+HXWnBGo9ynSACMI@lists.infradead.org
X-Gm-Message-State: AB4q+uE64wymy2/TqTZbzPiSIrsfcNJ9m92lG3+D0Y8XqLzG4qP5DuYB
	y4ZjQb7AgQy6fv76aBaRyLO7rmnVzrGp2lmGkab7y2i0mkkfcfX/M3BkZxzM9OlJTYiNV7ew
X-Gm-Gg: AZFdTZfTUiSpruZXX2aZog9dOMbK6xV01i8d6n6Dzji+sLo7fpigWqohB86GAlyhlLQ
	8LYzficX3LIF9D2cldykMTNZm1tt3ZXW7Osqcp1Zv/jSbH3FyIjeuXdIyPLKmcKGXcGjeyV3FR+
	eSHcEgmvgD268D3JXpSMkHJcgLAfd0M8MJmhQ83wtpr+bhD7Z1KVTyw1zKr4fl2wF1ElDDgHGBh
	+m1VNzNB7kYH98ygqMJMEgYe3S7pNXcN4B91c0+aKW1Gl2jRWcNrIP4beWreQDbrScwH5ioHbwf
	Ee5VQRCQKDaseML3npGuyPF5HNqd1lQS44kqHqaXjnT3Xqf/f8/zVV4wg4nTtjsnEtgfxaYsBhP
	d02f9UkllUPhTRdyIpvicrKHyU0kEwjrKhJ6Nen3lIS1shoV7RnVzBURLat32PD4ueqE813N4Fb
	Le40eaDeCeHxLPpWujLFDrl4sIM6CepUpIVUMSKbjhPZR5V6WQQsTD0KPiagepxJ8N1QOpfzX5H
	e30+y2exVxPm63/ifLZ3C3DgMbSwqhS+yGHGNUUHx83L0BxExSkKMGsaTXG6nEVpWq5pTVg/H3B
	nnc2D7qki6T0myNdxkSWvv6qm/bxqggtpC0yvjl8354TCb/BjsIPZrVbi0FZt9XzNmZNHt3YgTu
	u6GGEOA==
X-Received: by 2002:a05:6a20:7343:b0:42b:ed72:4302 with SMTP id adf61e73a8af0-430dce390f0mr27448609637.30.1798788688137;
        Thu, 31 Dec 2026 23:31:28 -0800 (PST)
Received: from DESKTOP-IMM9V9V.tail754a39.ts.net ([183.234.199.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm13244522a12.26.2026.12.31.23.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:31:27 -0800 (PST)
From: Yutao Zheng <its.ithaix@gmail.com>
X-Google-Original-From: Yutao Zheng <its.IthaiX@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	John Clark <inindev@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Yutao Zheng <its.IthaiX@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Fix SD supplies on NanoPi M5
Date: Fri,  1 Jan 2027 15:31:14 +0800
Message-ID: <20270101073114.362096-1-its.IthaiX@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_233129_475243_11F7F9AF 
X-CRM114-Status: GOOD (  13.02  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The microSD card slot is powered by the GPIO-controlled vcc3v3_sd_s0 rail
(MICROSD1 pin 4, VDD, switched via Q5620 from vcc_3v3_s3), while the
SoC's VCCIO1 domain for SDMMC0 (pin 2A8, VCCIO1_VCC) is supplied by
RK806S-5 PLDO5 (vccio_sd_s0, pin 65), which can switch between 1.8 V
and 3.3 V.

The controller node currently uses the unswitched vcc_3v3_s3 as vmmc
and the fixed 3.3 V card rail as vqmmc. This prevents the MMC core from
switching signalling voltage for UHS-I cards: on a NanoPi M5 with an
SDR104 card, the kernel logs "Skipping voltage switch" and falls back
to high-speed mode at 50 MHz (3.30 V).

Connect vmmc-supply to vcc3v3_sd_s0 and vqmmc-supply to vccio_sd_s0 as
wired in the NanoPi M5 LP4X 2411 schematic (pages 8, 14 and 16). With
this change, the card trains in UHS-I SDR104 mode at 198 MHz (1.80 V).

Fixes: 96cbdfdd3ac2 ("arm64: dts: rockchip: Add FriendlyElec NanoPi M5 support")
Assisted-by: Codex:GPT-6
Signed-off-by: Yutao Zheng <its.IthaiX@gmail.com>
---
Tested on NanoPi M5 via temporary kexec using the same pure-mainline
7.4.0+ Image built from 84298131257d (parent 4282ca8931bb), changing
only these two supply properties in the DTB.

Before (4282ca8931bb DTB):
  dmesg:
    [    6.496954] mmc0: Skipping voltage switch
    [    6.960394] mmc_host mmc0: Bus speed = 50000000Hz (req 50000000Hz, actual 50000000HZ div = 0)
    [    6.960578] mmc0: new high speed SDXC card at address aaaa
  /sys/kernel/debug/mmc0/ios:
    actual clock:   50000000 Hz
    timing spec:    2 (sd high-speed)
    signal voltage: 0 (3.30 V)
  /sys/kernel/debug/regulator/regulator_summary:
    vcc_3v3_s3 -> 2a310000.mmc-vmmc (3300mV)
    vcc3v3_sd_s0 -> 2a310000.mmc-vqmmc (3300mV)
    vccio_sd_s0: 3000mV (0 consumers)

After (84298131257d DTB):
  dmesg:
    [    2.394210] mmc_host mmc0: Bus speed = 198000000Hz (req 200000000Hz, actual 198000000HZ div = 0)
    [    2.434864] dwmmc_rockchip 2a310000.mmc: Successfully tuned phase to 78
    [    2.434874] mmc0: new UHS-I speed SDR104 SDXC card at address aaaa
  /sys/kernel/debug/mmc0/ios:
    actual clock:   198000000 Hz
    timing spec:    6 (sd uhs SDR104)
    signal voltage: 1 (1.80 V)
  /sys/kernel/debug/regulator/regulator_summary:
    vcc3v3_sd_s0 -> 2a310000.mmc-vmmc (3300mV)
    vccio_sd_s0 -> 2a310000.mmc-vqmmc (1800mV)

Three 16 MiB write/fsync/reread SHA256 checks passed on /dev/mmcblk0p9
in both boots (tainted=0). Signal voltages are from kernel debugfs, not
an external meter. W=1 build of rk3576-nanopi-m5.dtb had no warnings.

 arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts b/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
index c6474b5b955a..9496c9bc19d4 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts
@@ -964,8 +964,8 @@ &sdmmc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sdmmc0_clk>, <&sdmmc0_cmd>, <&sdmmc0_det>, <&sdmmc0_bus4>;
 	sd-uhs-sdr104;
-	vmmc-supply = <&vcc_3v3_s3>;
-	vqmmc-supply = <&vcc3v3_sd_s0>;
+	vmmc-supply = <&vcc3v3_sd_s0>;
+	vqmmc-supply = <&vccio_sd_s0>;
 	status = "okay";
 };
 
-- 
2.53.0


