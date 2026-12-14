Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56368606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yYMTcCCw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlm3Ky0m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=; b=yYMTcCCw6KLk0W0rvx8oXeFqt+
	FxJ9r1Dq+4/CcWWKeTc8HJE4fbqziCBfELpe7yuuC9EKBq0X/VLoi8g/HEvnhM+8OB52uIo6W4oVW
	SBa07UOLffq82p3ztJ8CAIwro4dVYFlBTRFM8YepYj0YIAF5tKATY9fS1WVc37m+2qPiOg7IT7CuF
	ufRE0a2mYZT0yfCHoKMNYKBEB8DnopICM6DmuNK38VpSmGgUd+IFy1lr6XAXOSqIBQ9pYUU5Zfflu
	vXx+j4h4KF2GvSmhltHKcYvmVh2040wPzPg4hcibYJLKeCvrMPxuxnnOgO9rCcGCmMe0R3KrGZqYv
	H4RHQXHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEGl-000000091Vo-1CtR;
	Mon, 14 Dec 2026 22:11:43 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEGi-000000091UE-3PAZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:11:42 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1b546061d58so204863c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797286300; x=1797891100; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=wlm3Ky0mLGjzhiUy0TJ9ecUKczD2CJ/sfWFIz5/GPMM4a50f0Pa63orpa1Rmlj8VwN
         KDPHeCFqqCvuGNSZugr6oVz1W6FtlItCryI4oM+RuWjghLBImrdrzE7I+MVYeq5xI02C
         XjaYQEmipCUSskyhJoEbdw3zeqfaJ7knmjfZT+dikFhncsdPoj8GJosTO1m88Pg8VI1t
         HUfIaWpKxyFDNRYcFZ43/EyVeMUhzUr/MVQXf0qTUWCiaHmuBfLdPhUln0mCi9d+V/QI
         FGXKPNKS1prSrA3S+LxMqVSzVqlUn1TqKeP0m3BpFVwWjUS4CRzG7FVCf9kpISd/KqCZ
         Oi7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286300; x=1797891100;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=Iq87v/lYyGhN37KH8oX5aIba8tBf0DJz9vNvBpd/txLQ+nag9esjvqPbLDQxVZmpL2
         DY4AtRiOaoVAv5PkjvHxNWk1AP3a6BCDResswcubM+cT6y2UAmgugUrFtWQF9BifJX9/
         xfL3ohwkda15oBHKbLVZKdhy0wRoDk1a2/lt0GMNUbpO27WnFpwONp4k9S57W8nUTiX5
         xSy+r9p+ISavcto+28yFr44JcO80aX3aQRH9qSyb/lodUvlc1P33gijnTOPVbG+jAdiZ
         c3Jqwe4oh4rT0vhPFJ+2BYBemjBtoh/YuyMb6A3vkM8hzeDHJ6uwlNteP+cjnek9oFZA
         ViZg==
X-Forwarded-Encrypted: i=1; AL+hErFh29knpEzPmkMqtX2izmNG6AK8ihXx/cVlRVZv6Zg7nKwYSX6awIomBkXmpxdzzEDSdpDvH4XD0i+30VUtDDuM@lists.infradead.org
X-Gm-Message-State: APuU4Z/gU4W3UAuq/dp7jh8OC1GnBOPdiLSYMUmTePm06n806uKQtveZ
	TcnLMNrlALT/ysAqivhK1HEajM2C5AyMraObBn/vE09Y0znqIG8ABdX4VFCcz5P1wV8=
X-Gm-Gg: AZFdTZdFSBopoIUVttEzgjYFjSCncyfaXVgbnLE+uXAg+mwig03lpiDJNylwooPP4mr
	GHZlVrDek/67C8HZr204T6y1zQgRtPJRHegRI+880mcnsYw+KPzq1BQVwoVsHHEyeeyBWUmFen6
	8+iqnP+1IV1rxZmdunuMQbo6gfYJPPioGpVA5CDrPYr//OaSjex0vo21MTmNcgZLvmTLIf2pC6u
	+Ampi+a4uD5Vh6xinYKZk+upbsiXVD49D1UH/SIV16rsr20xAMYErmra7S70gtguhIBtS48whLp
	LwpnC288lWyY4YbSreo/2l02fDkXwRIQhJl1087OiQzrnXC9/oub1KoksCiDgVOLfcYONcLVMmV
	0JgBcysGaA4RGC5D25KA4EiaQNcL1w5vKRG30wdIdP2URy2MBeV1xSdOzPR2JxkA1l40W9alS58
	77IU72+HjJRuhejogpIox/jF2ypp2YbweTwpPnBU+HPTWm/bsNdn/yUX7JAZRqMZ2hz22XJvWa7
	yYFrgcUXW/04n2BWM0N6dPCPluGAulbJ36yThIHbz5W+YFnrlkHO91O7s1lDa6qjQLZKql9lokE
	Wujm2rEiwAl7E7+dm0K6u4oN8eNDJ7Kmn0Fzta8kBOSm85vaJIH6W9zg3aHACDYa6ruPl+iBYqp
	kJDfGwkOUnF9CJEEcIi7UYQ==
X-Received: by 2002:a05:701b:465f:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b62529ee36mr5553551c88.19.1797286299802;
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm27162302c88.2.2026.12.14.14.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: allwinner: sun60i-a733: Add watchdog node
Date: Mon, 14 Dec 2026 19:11:38 -0300
Message-ID: <20261214221138.17409-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_141140_853063_85996657 
X-CRM114-Status: GOOD (  10.80  )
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

Add the watchdog at 0x02050000. The address and interrupt (SPI 106) come
from the vendor BSP device tree. The vendor driver programs this block
with the same register layout as the A523 watchdog (control 0x0c, config
0x10, mode 0x14, key 0x16aa), so the A523 compatible is the fallback.

Tested on a Radxa Cubie A7A: systemd's runtime watchdog drives it, the
board keeps running while the watchdog is pinged with a 10 s timeout,
and it resets 9-10 s after the pings stop.

Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
The compatible was added to the binding by Nguyen Minh Tien's patch,
applied by Guenter Roeck for the watchdog tree:
https://lore.kernel.org/r/20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog
Without it, dtbs_check reports the compatible as undocumented; with it
applied locally, dtbs_check shows no warning for this node.

The same node (address, interrupt, clocks) is in the A733 dtsi of
Alastair's U-Boot series, so Cc'ing him in case he planned to post it.

Tested on v7.4-rc6 + sunxi/for-next (c9700803), with the A733 series
this board needs. Patch based on sunxi/dt-for-7.5.

 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e22223797..1bb30bd6d 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -214,6 +214,15 @@ ccu: clock-controller@2002000 {
 			#reset-cells = <1>;
 		};
 
+		wdt: watchdog@2050000 {
+			compatible = "allwinner,sun60i-a733-wdt",
+				     "allwinner,sun55i-a523-wdt";
+			reg = <0x02050000 0x20>;
+			interrupts = <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&hosc>, <&rtc CLK_OSC32K>;
+			clock-names = "hosc", "losc";
+		};
+
 		uart0: serial@2500000 {
 			compatible = "allwinner,sun60i-a733-uart",
 				     "snps,dw-apb-uart";

base-commit: 2f8e02bf2c902f1cd995dbd770c6c13ee8e65349
-- 
2.54.1


