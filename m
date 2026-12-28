Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934F4606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p92Q+4ua;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EG7DAL/t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=; b=p92Q+4uads/EzhBEQwqivtg0UF
	EnUx6fUqmDesLlm9viNc+VlgyiC3QpoqlhIQJR86IXglsss7aZoO090jeGr8KSmpkEO90ibA/UEIm
	okFuHZfESyTH74R/fT5PTixvrWVImal4dCoLJaTlsKo4j5xIH/Tnpvhw2GSIkTTW5iTG9FrzNZn9K
	40zeHlHik5p9WKxZa0Y5nLizNfEn4dJJLQ3slAoX+MRFgqTbjipTDUPYfG9UbXv7fyoKJeDb0704R
	vYbVZj7u0iH48d81zgrcp3UqZexRkH7qfa6CBmKElJopeL3mVdLo81GAHP6ATHIGKEuzvwfEUlR1Z
	+RtITUTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3cv-00000001eEZ-2AIt;
	Mon, 28 Dec 2026 05:50:33 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3ct-00000001eED-1ufl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:50:32 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso2251312a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437030; x=1799041830; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
        b=EG7DAL/tK2g/XelbOioBy+BhVg0vY3xXzS1qp/htP3JW/KcOccpHQtMF/n3U2mg18W
         pN5UH6/PwFRTXLZufRK0digscqr1uqXWUZyuEbvll+kaR5auHr/iKkMXfpW0JF4Xph/M
         ZQF3BYP97E9Gc8rw51l6MmtECXmxhmTGap6BWrO8AOaKRTf34qpFBPpUDJFMooWg4Q+t
         YjejJPLaaOOQaEPdDK/038NmS9px+jcCaFrQ3rlciHhG03MTCma2qlKs7uT42MzTFXV1
         2CXlX47ILoLGwVuWW48a3g3oU+WWzisLJL2qfmpYleZA3lOnpusupeJufXG97MqMFQKV
         SmiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437030; x=1799041830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yqXjSB8d1gSOjBOuFg2Yz4Sb8YjkE0mQoLeKZhkMT0=;
        b=qDQg/pvqyDln14jkCRKzh8v4dCbRINuI8xthjzjsTvlXHpCBVo1nmkU14Br8HD0Eqi
         E1ZDtfbmkCMxBdVsStTeqAXamx4m2lcChldKgMF25HY+cvqkMkAAfHKj++YEcyCat4wX
         8nwrP/M1gtZMymCjWd/dtonub023rOQfSQHGyFybq1tKG3PxWhUiIzz0Z/cJWBiIbBxh
         rZWdn3acSo1xwbe/Y4yx/4/tu0OAmz5LaH+5d37YBiqcKAbQ2p+QD1hxL5hEivGo/lEY
         cFAhjorUoEo2vWPGA0gc/pQMoY9AbmvfOC5gn5k38kbg4FEC9c3y7nAevXhSllDQirKH
         qHcQ==
X-Forwarded-Encrypted: i=1; AL+hErF3+tX/MjJQBpTnEWvMfwknJNFbebvAFCz7DIQo5AKweEvSYmQLYx5FDlZXKt7rYhMzGG4plrYbPgL/8rtmUaup@lists.infradead.org
X-Gm-Message-State: AB4q+uEuVrX0oMy51VHaioI5sSIE2KawfdjI/nYh/42KWsAjVXO4gVjq
	I/jpBc+CLoD2L/IR/YHWdn9uFh0GuBnUvda/Qnrr8xL0cyKSI9fDTRalR6nfBQ==
X-Gm-Gg: AZFdTZdtgXFoEedmb01qezN0zT18AOuQX8WUgvbJQffJbNGcT4kiSb+Cu1lh3D1ocYc
	w3w5+MjN6VO8dCVNUpE30b6PKkww+1DVkr6tRParUT1wAEa29iFgzQtiFYMaH6oIK1/SULoq5X+
	SPorcdp6cjs/TPXxzFtpO1vcw+USkmB8qE+PvIfT7fByiSA65jW4QL6iXAsnimI79IjIhyU8xxw
	WSv/Ezkm9FUVmMIZNBO9q6iklTi/1bS8CPOIzV/w71N2zh7aqZNdeqPegMdePhguCCVtDpvj3u4
	GSbHeBH453ssKSAZTs1B4LOARgeT4uLhRdXus6KSLKIYxTPVTphldwMUd++CmPs7nBmVPfavPLp
	1AFAMuA+3h02MBsv3h0ftXyaqDj3UFGWO1Sc8ZLGGFgM1OcmBQISK3Ma7HuCCnm8TZ0FxgfCc/8
	n+HI7+9YeFbEXHov5e6wq3gkYjobhcCgzo5eA7r/RCtP34YcETicGy8F/0u24Yp5xnWDCn65dtA
	PYMVszlfhWZG+BRSGKcbUW5DSpom+2a2SZfUQHZYOlROo2AWZH/er826G0atSRUVMbAJKq613EQ
	+WPJywiYnHx57jpDkFt9viwfqUIeIXOavfaKFuNWW1f7R8iniR5xn/ZsIkhKZva7Rr4Ve0R5/ss
	tG4dEgywBbRBPU/VVGY+e
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr14045396a91.49.1798437030239;
        Sun, 27 Dec 2026 21:50:30 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm12446141a91.3.2026.12.27.21.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:50:29 -0800 (PST)
From: Cosmo Chou <chou.cosmo@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	tan.siewert@9elements.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	cosmo.chou@quantatw.com,
	Cosmo Chou <chou.cosmo@gmail.com>
Subject: [PATCH v2] ARM: dts: aspeed: bletchley: enable PWM and TACH support
Date: Mon, 28 Dec 2026 13:50:21 +0800
Message-ID: <20261228055021.24152-1-chou.cosmo@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_215031_518550_9A4C3C5F 
X-CRM114-Status: GOOD (  10.47  )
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
	USER_AGENT_GIT,WEIRD_QUOTING autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the PWM/TACH controller for the four dual-rotor fan modules and
add the corresponding pwm-fan nodes (PWM0-PWM3 at 25 kHz). Each fan
module is driven by one PWM output and reports its two rotors on a pair
of tach channels (TACH0-TACH7).

PWM8 to PWM13 are not fan outputs; they provide the step clock to each
of the six sleds' stepper motor drivers, so only their pins are muxed.
Drop the unused GPIO line names for these pins (GPIOF0-GPIOF5).

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
Changes in v2:
- Drop the unused GPIOF0-GPIOF5 line names, these pins are used as PWM
- Link to v1: https://lore.kernel.org/all/20261223125527.1800305-1-chou.cosmo@gmail.com/

 .../aspeed/aspeed-bmc-facebook-bletchley.dts  | 56 +++++++++++++++++--
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
index aaf7450f57ed..2b7369787741 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
@@ -205,6 +205,26 @@ iio-hwmon {
 			      <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc1 7>;
 	};
 
+	pwm-fan0 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 0 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan1 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 1 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan2 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 2 40000 0>;	/* 25 kHz */
+	};
+
+	pwm-fan3 {
+		compatible = "pwm-fan";
+		pwms = <&pwm_tach 3 40000 0>;	/* 25 kHz */
+	};
+
 	sled1_gpio_leds {
 		compatible = "gpio-leds";
 
@@ -1471,10 +1491,7 @@ &gpio0 {
 	/*C0-C7*/	"","","","","","","","",
 	/*D0-D7*/	"","","","","","","","",
 	/*E0-E7*/	"","","","","","","","",
-	/*F0-F7*/	"BMC_SLED1_STCK","BMC_SLED2_STCK",
-			"BMC_SLED3_STCK","BMC_SLED4_STCK",
-			"BMC_SLED5_STCK","BMC_SLED6_STCK",
-			"","",
+	/*F0-F7*/	"","","","","","","","",
 	/*G0-G7*/	"BSM_FRU_WP","SWITCH_FRU_MUX","","FM_SOL_UART_CH_SEL",
 			"PWRGD_P1V05_VDDCORE","PWRGD_P1V5_VDD","","",
 	/*H0-H7*/	"presence-riser1","presence-riser2",
@@ -1582,3 +1599,34 @@ &wdt1 {
 
 	status = "okay";
 };
+
+&pwm_tach {
+	pinctrl-0 = <&pinctrl_pwm0_default &pinctrl_pwm1_default
+		     &pinctrl_pwm2_default &pinctrl_pwm3_default
+		     &pinctrl_pwm8g0_default &pinctrl_pwm9g0_default
+		     &pinctrl_pwm10g0_default &pinctrl_pwm11g0_default
+		     &pinctrl_pwm12g0_default &pinctrl_pwm13g0_default
+		     &pinctrl_tach0_default &pinctrl_tach1_default
+		     &pinctrl_tach2_default &pinctrl_tach3_default
+		     &pinctrl_tach4_default &pinctrl_tach5_default
+		     &pinctrl_tach6_default &pinctrl_tach7_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	fan-0 {
+		tach-ch = /bits/ 8 <0x00 0x01>;
+	};
+
+	fan-1 {
+		tach-ch = /bits/ 8 <0x02 0x03>;
+	};
+
+	fan-2 {
+		tach-ch = /bits/ 8 <0x04 0x05>;
+	};
+
+	fan-3 {
+		tach-ch = /bits/ 8 <0x06 0x07>;
+	};
+};
-- 
2.43.0


