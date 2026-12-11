Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30A6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNoJ2LpS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AgOMR/qU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=; b=HNoJ2LpSVIIwIC+XemMiFVNJoO
	D4yHYObJmzy+r8SvE3d8/OV+jILkqevoagjbUu+CVZNMjZSxDu6NSLTD1Th6diafjwWQW25CxajmC
	b8LifPSoL0Pdq3hGioDi5FuB8IudhASLHX9m/bScf398+PBw/uPPar5uWSYXYF844KaWveOcbl3hi
	Q7DOOWPyVS9x3eY9A/jq2pt2OyeBL7Z6dT2dDCZ1zIsoa6zYX6zmbTeKV44opuYH46xJI9WTGvfem
	Tq3131s4NuqNpcTkZQAxOpnsyJowa4JAlxN1Xl7YILTKsE1qD4e/MqKTgiVZLzCCun95j5rhZUDfJ
	IPuMUm5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc62n-00000001lLl-3r0W;
	Fri, 11 Dec 2026 19:12:37 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc62j-00000001lKS-2oyH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:12:37 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce14f644f55so580344a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016353; x=1797621153; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=;
        b=AgOMR/qUPRjTQFDFPwv9wz+fWtgoi3pmqyfQvs08+108hS0+MAqxJpT1gIt4N03Nq1
         0hCVSaNzvUcOlur6kwdh0bSVA0thwH1NO2xb+xV2HDPi5s7w0x+zLta9kuMgwB88XaGI
         thBT0DuHkPl6icQ4RHMMZQVTgpmkWVFi3w+25zXwFJ+w0IhcXRuQ+N0rdioXq4scoIzg
         TAN5AkdPuVKSsN4bLlKhj8SipDWj0Bad3QLjstTu/Px4F9S+PpAZwRCi7/g7lDVKsAE1
         DHzzkAb5u1ELlJB8JFCIaSFx3QH9o13cw1TgDwX85P0BX/uL0478mf1vt5ndJYLYyyDr
         67fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016353; x=1797621153;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cvPNiTsaMyoK7ZT5kmUDit3xb7+1NkPuKgi68Ey3MdQ=;
        b=b+vKbzq3yZateqsARGRzwMME7XSof77LlNjLOTyUNEyeYl+aMIVXFNjNbQ3earlzxU
         jI5tjhNzvIktW2rEXoErpVk/2G3/wN0m9+TCtu+squgq38OnzusXJ658TwkChf8UEqQ0
         B0Y1xaq1/CuaC2rzyUETXRzeqOLZMU1hDbp9vjbExBxJj4tU7J/LWRsDWU5YoQwdq2cS
         IUdVLKO2qpZKiA7jqFb2UxKCFCV/Trz9oQvwX9pIzAdQ5E/VIiFVJVxBCM0NBkjsjlLS
         Lk50cB+7IzhgwLvJUvE53EV454QCxzheHMqTQ8zWfcrcja2ZaJ0PFJpGSjouo4mBoHMP
         LI3A==
X-Forwarded-Encrypted: i=1; AL+hErHtXMsSwAFz/gRv0xPNN9OcYH1hHYMFAmutiffBpjbZmKldvEOU0IWm65+thuEDquKhcjmPYb4jInUG1dv1W2fB@lists.infradead.org
X-Gm-Message-State: APuU4Z/11rgr/lgkUSA1SC5kvB+9iL/8FbPoDpF/ls+rNNc96zgI5aX0
	Wu46wJHYih2ClWAnIfOtKKKMqZbcrRR69LxLFYfimMq/VOnD1JLN/vM5gyUG72vzXk8=
X-Gm-Gg: AZFdTZemK7+YZTjS/2daZz/+yYfkgleDDmmF2zaxVoEvU6qanN79LiiHHWTc0l74CEJ
	CYU+icRTNKywIbDP2JwTtOAopoptCWpgivu0Rab0Wd5UyGlJB4pFUS8+Cj7sgpckfwxcmLTthCd
	pGRCmz7zYxXloqrrf/UAUMR7kj+i0hKTsjuiClyrFIrgjPqGxUtrEQVt1k8J7HHkfMPOIp3MCAH
	SB5QERcXbvkSdxg6hRUGmi8bP5NFo5UtYYDbmBHekhjQUu4HT004aZiMUmAKtCp7oJ2IC705jvD
	GPZZ9FGXu0zxSOVXDFDvm59s5R0po2jKzS1WpF8d/G66WAeRDy9RBqmaHGckak2YCI6Jn0cMBL3
	XZCCnFr2r73Fc1zTUUgZ1ZhK/k6EURWeu35vsc2OU4OWEKQpQ0BeytevZlxy0AN8Dc74Vz4m+pi
	nq9CGz3yRczHRU//zdjwk8X0zpKLz6cTqg2506KzGvIXnZHYErXoA95xuXM5yGeRHhpRUO6GOxo
	mjjjUnDlMm23gHyDGIU+0L7sgLVwvBuH7rUIAO+NJgTx5tZVt4u/eufQT7QrS3Aqh08w3ok9R8Z
	B5kEv0zaPOS674QiTMbo7so99iyL8KdFsdMSYhD9VWe6cvs=
X-Received: by 2002:a05:6a21:3b8d:b0:3e2:13e9:fbdf with SMTP id adf61e73a8af0-41f31f871b1mr3867733637.35.1797016352534;
        Fri, 11 Dec 2026 11:12:32 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce195c5bf22sm2175373a12.9.2026.12.11.11.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:12:32 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
Date: Fri, 11 Dec 2026 11:12:23 -0800
Subject: [PATCH] arm64: dts: rockchip: fix vdd_cpu_b suspend voltage
 selector on rk3399-firefly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
X-B4-Tracking: v=1; b=H4sIABdLHGsC/yXMQQqDMBCF4avIrDuQSVrBXkW6aDJjHRWVpIoi3
 r1pu/zgvf+AJFElwb04IMqqSacxgy4FhPY5vgSVs8EaW5Ilwtg7V1XYaJRm2HFlxjAv6JGNZXP
 z5K5UQr7PeaDbL10//k6L7yS8vz04zw8nUFnnfAAAAA==
X-Change-ID: 20261211-rk3399-firefly-vdd-cpu-b-d02d05b13416
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Kever Yang <kever.yang@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1945; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=90RAaU3ulYoaPBWoRGj5lLatqnqKvBLIsl5z3nnYgxc=;
 b=kA0DAAgBWTcYmtP7xmUByyZiAGscSx/IX2oLo0IM6KBnqognyCKywwFygvGJCDtu/7Af4XWrI
 IkCMwQAAQgAHRYhBHuHRg4Wkn+p9b/xDFk3GJrT+8ZlBQJrHEsfAAoJEFk3GJrT+8ZlLmgP/3dI
 f21o0p9YA78Qsjz1FaeEy/0EnxxMN/7pdRPcdIefa/U6wDCpvISWl0APyzD3SqCqTwA6WkXyeaX
 wXiKsAPnnmy+REIYaQ2dHrz6EuNvN4alvcba1zf7tcmADlvA4UDssjogxV17eCzK+iLSv0VI5+0
 Yd+C43cKc9311mLomrSQyc3ad7SgQXWy8ITWBBJrDsOXlbJUqpjcI0TtP7u3H+Nucb7HZvI9x1d
 zAG5zds5QP4NtKC+2rGm9M1X/ZSFHKBOCBJVOqqlA+Fe6NMAvC6OmSqmKJE+nbvTgRHiHohjnIg
 8Hjk8dGByUZl0oBMY/F+UaZBjywElOVsRRW5cHAv2panKDW1wFfwuJ2Qs3Ma0lqrO5fycHe8JcO
 U4WRRCwBRGSKubAheuHvafpn/0teyDx2DF4zORCi/NPt2c+OXdAAjxto3Skps8ihS6WAQBe3egg
 SgXaXR2GfUdzmNPo9F950hlgJYnzvI8KXwltONNDZzPoDD0tVK/59o0IQVFKeej9Pw52RpERLrD
 IDp0QmnaYY6Zwutt+5ZMerQ/o8U5IcOkZgW7S0aFL9vJ/WknymyiDYD7/seHnKP2r0hMxn0kM2a
 VGmui/RAvQjUxG+IPGlxELKCdBsnH0o/xWULTxUzkM03kD3ur1IMzEWWw3e07dHhJIr7RMyq87l
 Jp5i0
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111234_144925_89E4AD9E 
X-CRM114-Status: GOOD (  13.75  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SYR827 that supplies the big cluster (vdd_cpu_b) has two voltage
registers, VSEL0 and VSEL1, and its VSEL pin selects which one sets the
output.  On the Firefly-RK3399, that pin (GPIO1_C2, vsel1_pin) is low
while the board runs, so the output comes from VSEL0.

fcs,suspend-voltage-selector = <0> makes the fan53555 driver use VSEL0
for suspend and write the run-time voltage to VSEL1, which has no
effect.  vdd_cpu_b stays at its boot voltage while cpufreq raises the
A72 clock, and the board hangs right after the regulator probes:

  fan53555-regulator 0-0040: FAN53555 Option[8] Rev[1] Detected!

Use <1>, as vdd_gpu does on this board and vdd_cpu_b does on every
other RK3399 board with this regulator.  With it, vdd_cpu_b follows
cpufreq: 825 mV idle, and 1.2 V with the A72s at 1.8 GHz under load.

Tested on a Firefly-RK3399 with mainline U-Boot v2026.10 and Linux
v7.3.8.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64b234..54967d881cf7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -519,7 +519,7 @@ regulator-state-mem {
 	vdd_cpu_b: regulator@40 {
 		compatible = "silergy,syr827";
 		reg = <0x40>;
-		fcs,suspend-voltage-selector = <0>;
+		fcs,suspend-voltage-selector = <1>;
 		regulator-name = "vdd_cpu_b";
 		regulator-min-microvolt = <712500>;
 		regulator-max-microvolt = <1500000>;

---
base-commit: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
change-id: 20261211-rk3399-firefly-vdd-cpu-b-d02d05b13416

Best regards,
--  
Kevin Hilman <khilman@baylibre.com>


