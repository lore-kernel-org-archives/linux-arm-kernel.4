Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609E6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZs11cnM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beAirGnV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=; b=qZs11cnMeQiXBb
	4Ogt6zLaQkgsMsafc6+ITSaHjbQvTFxy+cWeV25nmw2N3Q3mZj2pd+FdqBL0msN1un8imxobfpvIR
	8P2mApLzOP5Yn3bngW0HzrP5pzq2ATrFbCbfZlXbFvSdt3Sn1Kd9s06S1936adBBoSZP4E0KZjSb3
	2qXg2jpq7hcTeyW9CdwkZkK/yCFcsinupWWYKwiaXa5YJV6H0gsae1eoNPDtA98hLoskqXQl/HKKx
	FyBomaV9ayQkap8d8xh+5LeE6ZnyBh55RyQthEV4oftKTr3gQEDUphEPkieIXU/oGeg49QG741bsS
	PEe2UFB679pIlrvOPI6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCv-00000003VGR-3pPO;
	Tue, 29 Dec 2026 07:01:17 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRCn-00000003V92-1pBH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 07:01:10 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38af265f23cso13208659eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 23:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527669; x=1799132469; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=beAirGnVAwQbJAoQq5EagjCIlNuKepjIY3dmVVh/Kse0Qt3z1FzJNBVKfXhNlh5qD9
         LCGaiwgy2nhL1oUg5zgs++PNJe6Ot/r/aDb+H0IR4Ejd0XHxbr02CyWQbfdWnF46ABcl
         4cmCC5eCbQR5SoMyioYu1uCpWLNvSabBd/HjumaWeIvBsZtyFfdlR29pDtwXnOpw18tP
         rfmcl/nxHg/PvIyNc8shf3GzTgJcDyLqnKv8s/DxE8rKc2v+8v6AzYoUDAk6bh+fj8eF
         IRAoVJM7Tv4T3ERjIwhyBxcl3xeBL+MB8ekCAkPRWRdSDLVleJbj1IJlkYovcraVNJNC
         uefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527669; x=1799132469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=qPKbP++6//Ivpdknd/8WbCRt3/RP3aQiBdkG35cn8/Q8bUydHXLYSyofsiOps+Vy/2
         fnf7bxtkqxP0K9WS0yIL5S5GB3bB5Vn5NIIDZ9/l+hplb6C+VfnNbNAifC3fXdn+6OnC
         8B7eFk3hZkQCTyJeDxRKzq87vG8tGap+OePh339+CrU+CKztrxT1gM5mxUd/Veh8xzuB
         GCAo0qnvIF0OS6TViU/rzEM6hrztmuJSLBtHdW0UhUPcyUVLa/4Tz8Lrbjj8yOWF4Wl6
         8xj0YBhbFK1qEdsUEqN/7HoStSTk8cSqlj3/x4F6MnmWoo5RbjZs9guGFiMy0LNqks3D
         fIUQ==
X-Forwarded-Encrypted: i=1; AL+hErERDtegbK3Mit9sxnjviTMGAEgpXQ/UnhrCknlp/K4YO8Ro5sXLgyc2Y70qCj5dOyXw+d5WVbl6V02Dv3mRlpmX@lists.infradead.org
X-Gm-Message-State: AB4q+uEIN/cGDVmmNDLKb1zT1O8WwG15ItHK0VRXEnqoc97SbCXZ17cN
	B7Y9YU4NofKHsicHgYHaWLhiZrjQmZ2Z47GL5eAy+gKXTpUwdy8VnBMW
X-Gm-Gg: AZFdTZdR9K9IyV0qRBtoBKeFfxpUjk6VMwIEIGBf2AQK/e+WGvdJktixC2EwMpD6/NJ
	P3UxIrEFhaBRRbFF+YnOgIfCgtUUw65n1SWk4jAHtqdseK+MnCWEbw5aBgx4T61tWgNaCuYwJOX
	q9hBYHwqQb9Ot9jpBs9sZdGaVnQWn/iE3rGuTSzEk9+Vclqp45PfDzC3aHIrXxX25VFslCc2lcu
	A7SApi+arDIGCqC0RbiLbBIHl/jouOW4Ymv/zbTrMh3pW2CB+o0lLsoFEcIU4hWAxvhNzwiqfJr
	agrtiwQpAA2heEypFi1yK/wezpbFt8PSHnMa7w+jumZPbe10GbG+1mw6pNFIGI4QyHWM6hkfn+j
	VxvuBly2WGG6PFw5vuOPMBou15icoBSQ/eSBqrrHpiYNdjSdMq3QQ7Ke7vWtZqEurm4MBxdXiTi
	iwPBpCVXhb/yH+yAQBEOs54+Mwjz/FhHZR4lajPYoL/xZEDORSaHeWzHCDp+m6U+k7UIaApUKRX
	OK3/hvVsRKL3wiZA/pUHzbRtfWJ1PEs5TzIcKb83HxBsDpDQEex6laygJO9egrr5VFwK8jGHPQZ
	XYjvkOd32+2c25djwdxop/N+Rw4ptmjemAwE6nW7Z9Dx3GX6lsFvQakTnvpsAM0A7aE=
X-Received: by 2002:a05:7301:e26:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38b182ceeb8mr35182230eec.9.1798527668332;
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:25 +0800
Message-ID: <20261229070025.647-4-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_230109_509204_A0D46B90 
X-CRM114-Status: GOOD (  13.88  )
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The board can restart immediately after a power-off request. The
Firefly-RK3399 rev. 1.0 schematic shows GPIO1_B5 (PWR_HOLD) feeding
the RK808 VDC input through R78 and D3. GPIO1_D0 (CPU_DET) goes to
the board MCU. The MCU also controls VDC through PWR_EN_SYS.

The current device tree assigns GPIO1_B5 to the backlight. This
makes shutdown depend on the backlight driver deasserting the line.
If the driver never binds, firmware can leave the line asserted.

Use GPIO1_A1 (BL_EN) for the backlight and list GPIO1_D0 followed
by GPIO1_B5 in the PMIC node. This follows the vendor kernel's
release order and 200 ms delay before requesting power-off.

Sashiko flagged the unbound backlight case. Claude Code and OpenAI
Codex assisted with the investigation and patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Link: https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..7932b7c7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -27,7 +27,7 @@ chosen {
 
 	backlight: backlight {
 		compatible = "pwm-backlight";
-		enable-gpios = <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		enable-gpios = <&gpio1 RK_PA1 GPIO_ACTIVE_HIGH>;
 		pwms = <&pwm0 0 25000 0>;
 		brightness-levels = <
 			  0   1   2   3   4   5   6   7
@@ -343,6 +343,9 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>,
+				   <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;

