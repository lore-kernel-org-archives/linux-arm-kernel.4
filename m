Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D6E606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nIr5ta0f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq+4V7OD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=; b=nIr5ta0fzQCDHynzWCh62ZJYjY
	zf+pL946mNOXqmIpPXTVSOwBR2mzkoqGsb24YSie+l/vcmU3ra9zEPUDcl+bjWpGrol7UZIlLHwb7
	4wCI7z4piZe6evbddl62PjEW2T2PZgErO+iLiX6F8hihfJOAt8NqkY9qi+51fw9TvxaIjHUdj1yaG
	TOR5LA+Thi/Dvv5O541poPKiGiI6uVzhhgBDR3HqIjx9gAIUJPEuIPF9O0zyQa1YvZsaPSbOh0Bag
	ZzMu4ELz6lfWRDvcbe1MqQTwH/ZFwLyP8zoIJvcSqrHWcRisGws3B7nmubHszLY8g2UJZN8lqgBMx
	1mFA9WrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZVL-00000002r7a-2wuc;
	Fri, 18 Dec 2026 15:04:19 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZVH-00000002r6D-1Qg7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:04:17 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so556836f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606253; x=1798211053; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=yq+4V7ODTLRReevdC3E4W7RnTnNg4RsLuCddzUOlYLk3W2JVGNAbAg2GLz/Dut7kSW
         zbFetW3HBiy7fWKh8OtRPVrAeZ1NWkobvmjST0GRF2nyzvLg5XGfv7EBpSjgDqubfQLH
         Od3nWGOiyEdBubuxMSOVO/BlIRPtdYKvCQ/ZAb5mu8OXP8o4ddX+3M1khJZNxskhMY30
         X81opEABLEk8L2QEvEkY7HCyu8dCuA4FSzeXtgFJMeA3GhKN/tMyRSTxHZH6vUzG3kXF
         fVtWxHMrCmaNK2d/JhIAbGOqVccg7HOexv8+gcEcFhYO++aQk5+gGnF4w9FF0Eil96cR
         JMbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606253; x=1798211053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=hLVNflJ/cglm5fdBi3dd4B5lbXibRrufER/YTKhATNuJJ0hKfbDpMlYgaxfw/VBdrn
         3OfKN8APCEc4JfW37WeCgwLat0t3MhjLMH44xTFs0fNhujFG/3Z10cY2uz6jm1b1MhjL
         1lC57S5wOW2vA0DLXlfcXpWKPBubwYCHemAhr1p3KhZrDeODZaj1ht60+OOivBiJouzI
         feTIjsQgGz7TD++/ZqWTUIk/UzJceSNxwdRYbmp4d4oGKCHsLMmWWYknwjZHDThjpVEk
         NGuljt9z3Hnc9b9tRxd/XPk8eOsmKiU2GlDxJ49Lxfrs1A1XNYjFYq+OzzFfjNuCO77O
         w+0g==
X-Forwarded-Encrypted: i=1; AL+hErGHnzX+3BS0VoArFNN/fSkktMMrMuGoRGa+yd8nvkJjB46/lCly2OpHUrpNAv9m39t1v84m4zIuVNngi2XQBQU2@lists.infradead.org
X-Gm-Message-State: AB4q+uEqkK4WJH3ryfgIk5ETZ5aWJc1yePi3KIa3THesr8EcUXo03zxp
	ZrMRjw5gmdzrlIhj74/EV3NmZj/cNPPLd5xoTd1X+b37k+bbPkrTCb7F
X-Gm-Gg: AZFdTZePw7+f9bP3k8bCU9GscdALO2aH5JdIYFPwz5wb3hQks3RCxi9RpC3uhkKGC5/
	ZDUYZiU6kMBbBSIBj1KC7f0zWrGsBwre5rD6c7v2R97c7xqKZy6ix+RTFAfKPnKlrEJwYHNd6jf
	LKLHInBTCQ4vwP7EAO015/i9Vzenpt2ZFJlCZpwcyOUExxNb6HCnaRFHbgc6Fy7yFvM2e8KZrBt
	yP6FmV9JLpOmLq4QQHkb6Ha2oSextMY+IrMEYpvGcghbaLetANPxOF7zJGCUi6g4eHLUsysj0mw
	yu47WDWOMTy2kT8Dbw0tRHBc4iTEKcgzMbNea+vgHgPBC9V3Gg5i6usbEYJglhuz/m8nXuAhmQm
	6gxmAI6h2Sup8Ulp0Y8VnkHROd9Q/MSCtPTL7Ceoi6NXucF+VS1moa7JHqE/bH7M5cK5O9wF2KZ
	FtXygHHlI/m8o1WyfIDwtxAoBonDAxX4xYer5IWhsznXXWeVHtzyNWm/5ym2FeVXx3Fzt7z8LEL
	w7uVUKcnrl6d2Y+9YZM1ExkUxWDkP3gA73SKLwOaqBWHuBKc/Fowj5GzGy7VEWwMBBe/KR7Oj1S
	N53gjoFjBUtgQv0y5TceNMM2Ua16FDgjSpi1qjR/a8VYbHHfYJEBFx90qgzYY1PqgvQIwkiZ3B4
	FZmKcfg5soO7j+E80IC9Z
X-Received: by 2002:a05:6000:18a6:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ee5041daeemr379477f8f.2.1797606252805;
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm18806074f8f.42.2026.12.18.07.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>,
	Jimmy Hon <honyuenkwun@gmail.com>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Fix hym8563 interrupt pin on Orange Pi 5 Plus
Date: Fri, 18 Dec 2026 18:04:10 +0300
Message-ID: <20261218150410.104673-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_070415_395923_97D7E0FD 
X-CRM114-Status: GOOD (  14.52  )
X-Spam-Score: -0.6 (/)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Orange Pi 5 Plus (verified against official Xunlong schematics
V1.1 and V1.3.1, sheets 08.RTC/FAN and 11.RK3588_OSC/PLL/PMUIO), the
HYM8563 RTC interrupt signal RTC_INT_L is routed to GPIO0_C6_u (RK_PC6,
ball T29, 3.3V PMUIO2 domain) with an external 10K pull-up (R229) to
VCC_3V3_S3.

GPIO0_B0_z (RK_PB0, ball L30, 1.8V PMUIO1 domain) is actually connected
to WIFI_WAKE_HOST_H_1.8V on the M.2 E-Key slot, not to the RTC.  Using
RK_PB0 with &pcfg_pull_none was copied from the Orange Pi 5
(rk3588s-orangepi-5.dtsi).

When GPIO0_B0 rests low, binding the level-low HYM8563 interrupt to it
causes a continuous interrupt storm (~4,700 RTC IRQ/s and ~28,500 I2C
IRQ/s on fec80000.i2c), keeping the threaded IRQ handler in D state and
raising the idle load average by ~1.0.

Fix the hym8563 interrupt and pinctrl nodes to use RK_PC6 with
&pcfg_pull_up (matching usbc0_int on the same PMUIO2 domain and the
hardware schematic), which also frees GPIO0_B0 for Wi-Fi wake.

Tested on an Orange Pi 5 Plus running Linux 6.18.67: idle HYM8563
interrupts drop from ~4,700/s to 0, GPIO0_B0 becomes unclaimed, and
scheduling an RTC wakealarm fires exactly 1 interrupt on GPIO0_C6
before returning to idle.

Fixes: 236d225e1ee7 ("arm64: dts: rockchip: Add board device tree for rk3588-orangepi-5-plus")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
index 1459866..572b892 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
@@ -189,7 +189,7 @@
 
 &hym8563 {
 	interrupt-parent = <&gpio0>;
-	interrupts = <RK_PB0 IRQ_TYPE_LEVEL_LOW>;
+	interrupts = <RK_PC6 IRQ_TYPE_LEVEL_LOW>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&hym8563_int>;
 };
@@ -298,7 +298,7 @@
 
 	hym8563 {
 		hym8563_int: hym8563-int {
-			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_none>;
+			rockchip,pins = <0 RK_PC6 RK_FUNC_GPIO &pcfg_pull_up>;
 		};
 	};
 

