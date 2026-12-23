Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68848606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lx+ri+rq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+s7unQm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=; b=Lx+ri+rqKSwAHKF0Oqc4lpXQh1
	sve4GnOIZIr8uupETP5SVZUbub24TwUoarPEoqhOTwhzuedxYPG8kBniCNvpvWk8cXFzTRrCQTOub
	pKWccGmYuo2JzVukXon+ZnklMahNCR5xCNNT5Hj1CC/LtFLOrl8xTQCWO76d5WhM7vIwddv21D+qk
	jFu9JC3miD1Ll3Fy1XeUvvZDJw4yYQu4uHvHYgagyfSWVogcYf7A7Ibyro1xxUwZJWT1+w4aMHB1N
	4Hk4/vc95XDST2yqPZw/bACtCpLXiXuajEwWOnj0LG54wpV5mjjSqG2FwLBHgIXNt5YhBgO09D557
	kXaNKhZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLsq-0000000DOZn-2pyx;
	Wed, 23 Dec 2026 12:55:56 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLsp-0000000DOYz-07XZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:55:56 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f71d900664so15621695ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030554; x=1798635354; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=k+s7unQmVcJeQeKXl49DfrXy+BqtvsZ4EdTJp/7g9dzA76iPnvFwhVdsCjY7RuaWYI
         s5sHfMBuGkIv/I9zmvJpwZeAQu73Vl158dyGpnpUoUW1ccsFqldmlfojKH7soreaWTQY
         XRAcYdtGEtKutjUZfAKWT4kCH/K1t0dy9YOlJ3Pujomg0oLi7q3chBgM9b6EIShCnECW
         pi0K8q4+RoyfOcdJysEsqlr27Ssw/nLwiXGXljdjKXRCGmM5GWoFR+4Id7ur3eBNfQ6/
         puslmMBKx9+/07Rfg/LzWUU37pwF3wl/GSPcX/Pj3MRqChvPeUey8GjC9shIu3RBytcl
         KZ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030554; x=1798635354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2C1a2LFuG3ihE+U80tRDEjZFowekDX+kYmH6jD2QerY=;
        b=sWdZHA92JHtvwkcDGR2+igfgZ6IqlcIGYqxJThl98ivGOq7TpWc4UzciQOm6sSFi3/
         yplaWG9sk25QvSZLgJZsUX+u1JT09ylIbky/MZkWIl0+XFXSPnUDQWEkWzosnS1W55GI
         M+a7E8zsUI62yvY6y7UH2YnMmIFGm9hfUa/2cjJef5tjhRu86RuXYso+9bxvHo5hAnTh
         Rsk6qbau9lCHNuU91FutNp6J6br2qCNBi+8pTby65V8cKSZrZamDH8n8MqujwqzRu1vr
         IGcNtdCBNllj6U6uhiWUw0IHIBfLG3s/ZX5xyW3VYAIDQX3u9PHW6CdZJ8mVJi6X7Dik
         O8gg==
X-Forwarded-Encrypted: i=1; AL+hErHU5sPhgO8nQejA2OXsYrrboSVMGen6mXEKEtR524klK/BeopZVytImEaqU+dm8LoHzkLyObKH64BY/GvF97CrW@lists.infradead.org
X-Gm-Message-State: AB4q+uHAQFIa81LTS/q2Uuc2GJJ3PN7mb0Dc2732xXNXrg56Qz/NASVO
	DB5gm3unAMvWiMgEu52XM1JvtIzvY3DUEBlayOPi0iildu6WY77U5/vD
X-Gm-Gg: AZFdTZfoN+AZKH6WnzhG+BcPXVdaEAp7tCl11lqOsklmWfiQSQmDqBtO+n7LwxcSpOk
	vo9+SU4mB+a12aRu2xD3p7vEDwcIs9kXXRJwo0s5cP4R0fot8084ODWZyPhLvDPqlwFAgKIGsH0
	5/FKQOCcMk0iH1g0B43xzu7O+GBpPWIjlIEOD17BDF+RYj6lNrPv7y1g+gBexMdx7fp3EBE25qC
	762fv72hZ3nsfKWI1PNCxQvAsx9gwtIfc/7QGr6YdYKO1XfD/S64/C3N4ILmi9qDIzliYpNrhom
	W4XBnHD933wN/EE8eyKyyBhzIs+Eyrn2SKCmhnnXWiRdeh6ynee8/3ywh/7LzKqwgHz2ArxJVKq
	ygwpy5MvZ+ctSCFfy4EFV4kRxMAKUPy8OPikjugKG+2NgYhJmbA49hWQI9/Ff5QGpVqayBTZSSS
	yxSWnFO/AkZbJNA3nPoaf51PXPWGJN95xSmE5+8VKnMlEsYPRTn9obcPTidZdEOKTe79jLNgQxg
	k6YgzLH+omBSjBsOitaLfZh2QgJnPEVjzgp3HHPfPrO6vIZH6YB0AEdsw4zegoLQbyb81ld5N9L
	n/tdb7UAmqmL8rByAdHFAOgRi29TZ6GHY9uwrVk0RKmbthHvNY+y1ZO2+tsC4WweK0922KC1dEh
	fGUD9NHupjAQTW5TwVhS82A==
X-Received: by 2002:a17:902:fc85:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f772356d9amr45959095ad.36.1798030553821;
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm62820715ad.35.2026.12.23.04.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:55:53 -0800 (PST)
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
Subject: [PATCH] ARM: dts: aspeed: bletchley: enable PWM and TACH support
Date: Wed, 23 Dec 2026 20:55:27 +0800
Message-ID: <20261223125527.1800305-1-chou.cosmo@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045555_068222_C8862E15 
X-CRM114-Status: UNSURE (   9.09  )
X-CRM114-Notice: Please train this message.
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the PWM/TACH controller for the four dual-rotor fan modules and
add the corresponding pwm-fan nodes (PWM0-PWM3 at 25 kHz). Each fan
module is driven by one PWM output and reports its two rotors on a pair
of tach channels (TACH0-TACH7).

PWM8 to PWM13 are not fan outputs; they provide the step clock to each
of the six sleds' stepper motor drivers, so only their pins are muxed.

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
 .../aspeed/aspeed-bmc-facebook-bletchley.dts  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
index aaf7450f57ed..a394fac10df6 100644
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
 
@@ -1582,3 +1602,34 @@ &wdt1 {
 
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


