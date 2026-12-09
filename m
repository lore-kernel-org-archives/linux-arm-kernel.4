Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB310606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i56kfa7f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zqpd023t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+/lZc6faVXBBx+N7JyeAZ/806Sq8j7G5QjsBI4epdlQ=; b=i56kfa7fg6w7R3
	J46R1qtvwujIs4NewGNx8ybEiiTAAdJ1BM9/5BKuzmBjjCKKBiUucWNG1XsqCAQe77nfbWDRnorqz
	/4JEWhQZlI5pg2RB+Fby/vEod8y2WJFnkE/9qOiVqYyR/iC8PhhWyc4t0Xvf41li4u/VbIkU6L1LR
	eaygNa5h9LUoJk572ZXpkhqnU44k7pNPLKvw0cX3RkTqiX1t/yk2BMPCutLUT0/HEI1hadvgWgnd+
	1kKLaN6u/d1kmi1/zw+NYQsMhNP9Mu7X2gACWh4ZIQtZWN1C7NMgtNc9C3X39/S3lbCzuuXNLe2dU
	FU5RkOsbJLkjCg8QGG4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJjA-0000000CTOP-3r3Z;
	Wed, 09 Dec 2026 15:37:08 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJix-0000000CTEa-34g0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:36:56 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so10242765e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830614; x=1797435414; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/lZc6faVXBBx+N7JyeAZ/806Sq8j7G5QjsBI4epdlQ=;
        b=Zqpd023tymNDr1mvi3cAs6HhEPspPX/QJOxrjgfG0sXp7B/ZTlAWadxqEQTIbQNK9t
         0Dx4Me12upAE8GQHPNUUDuTwpknLpVFJ0xXbbKUVV48IdoDJ1anr2UJC/tS6HEbjCWGr
         Ald1ORvvTHGUtDiY6kjDDingwph797VspkwbZSlwmENlTkBVpCRP8xsNZ7XH17o6f6T2
         FQ7kLRu9TVR2T5hl+2usfURNinPrwjWn0VkklCbSCBduX5ezAuOGAc/5bER3fP89bddl
         5i+p9o9HjTk2FOAIepy5igLDYhQNkRIX9SW0sCuG/wX6rW/bW/FntnLEHmCytsAtzm/u
         CzMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830614; x=1797435414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/lZc6faVXBBx+N7JyeAZ/806Sq8j7G5QjsBI4epdlQ=;
        b=dMWBCczaVSuuuwHMSlVxaXkgxdkBtyoEWYY13QX5a4tZueb79PXE9sl+QAZO9GLdfe
         VBHL6M9fspTATURG4d8tI6Wt19eocTfYAlcCi1PR/K/tMlF5Let8EqTU5ItyVBpfvs3U
         U+bcRYLGk5K8kwAAMHtBQhbwJQuNb9GXXY5vPQ7XdGG/7wjDUKHr2MA2Muc/Tf9mZ6Jt
         5aeF+178cirrREKyttk/kHsRN6AafhqCJgkWPfDPA5se8SsaA+p70b9lclJnxf4ou5gS
         SRyz/hooiToCKEtmr4hJ1mdS0juaFtcOetrvandhKruBQRa3PZg/1wAxYFzZkVBPBV2K
         +t8w==
X-Forwarded-Encrypted: i=1; AL+hErEM90l9WDrAeP/dFaxBu7CVSQd2wCx1KrZfS9cusJmKV4XWW3NLqMETrohd1sBpkwSZFLUitE5v4P6hsJMdFmd8@lists.infradead.org
X-Gm-Message-State: APuU4Z/7lppZnoGem6X1T+pPlmOk5HcjELjd7igG4NLtrMFclRpY+q66
	Te6FED8zuP0hqfHWHhtWpd8mpk0Z3/TUYdULqGKCGkWBfSPzKCmJGtAn
X-Gm-Gg: AZFdTZfogrYon2jjzYAe7Jt5iTa15rhhs+DwmoYQIuesarkVyeBMJAVs1O4aI/SNQ7u
	u5iQkYYnHMEv5/l6SR1Ph7x2gWVlIDV+OLdi0hfvrPjSZejjYBm8qxrdVZ6AwMkUz6FUfzU/fAs
	yP4Wn0uS/17UJ4bZpd0b6e8ClVk/E68V2ZLUPo6s9xkwNiMDiU+hImrFCxhnjCCY8wC5DNe7jAR
	PWPvUNI9mkEDsNj7kHy8PQ4BLUCYPO+2KbO+8LCRBc0hABnhF+ybRbNsgNb5iLjWNvlcMiJTfFP
	0UGCjan0k17ZRL2X0BGw23tG5uT+1E1MXsqqMfT9zMjvyY1fbxGDlptRZ4Mb+GrXXBiwAx8ESe5
	Dr2QD3IsyMf0cNfAG4zrK/REdXrOe2bFpJv99Ij+S4EIt6oRVlRBR2Vs0eM9e5tr1CVVwBSVEmc
	PmTXyIb4kcGGvNtA/8wjRHGWwjLXrgAHUNECzv2wbqJae49vFpb0/1HdGjz37aYO92h+hhJCcWF
	peH/8NR3s2XtY/q1gVHOOKUJ1XD3XI7TZKQzqGBBOUTtT3GjG4bReZxkWuvl6YdHsVAWm+QsJuJ
	nSv2zqFKXeRk37UVO2n2tgvApNhrXbAryNNLGTkazQykmfq+sAb69E171a+qOFa2t4KtP3sa8i0
	2Pw3jnA4BasZgxCCDTyieHMb5UIKEm7IZimvEsVuZxsQC9PIshkvSXrlpi6RVLRTgsIamjb8Agy
	+WQ7xLsfhSSYYj
X-Received: by 2002:a05:600c:4f44:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bc0ecd649amr66051735e9.4.1796830614065;
        Wed, 09 Dec 2026 07:36:54 -0800 (PST)
Received: from cypher.home.roving-it.com ([2001:8b0:fb11:0:3889:86e0:d449:e2e1])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm55783625e9.5.2026.12.09.07.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:36:53 -0800 (PST)
From: Peter Robinson <pbrobinson@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Peter Robinson <pbrobinson@gmail.com>
Subject: [PATCH 5/7] arm64: dts: broadcom: rpi5: Share the AON GPIO line names
Date: Wed,  9 Dec 2026 15:36:25 +0000
Message-ID: <20261209153639.727669-6-pbrobinson@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_073655_841275_CAC2D827 
X-CRM114-Status: GOOD (  12.60  )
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

Move the AON GPIO line names from the D0 stepping .dts file to the
shared 5B dtsi. Both revs of the 5B have name the signals the same
so this brings the functionality to both so they're the same. The
C1 board has two extra lines, AON_GPIO_15 and AON_GPIO_16, which
are covered by the padding of the first bank, so the list is valid
for both bank layouts.

Signed-off-by: Peter Robinson <pbrobinson@gmail.com>
---
 .../boot/dts/broadcom/bcm2712-d-rpi-5-b.dts   | 31 -------------------
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dtsi    | 31 +++++++++++++++++++
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
index 3f8955560c82b..5a8f558d7b677 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts
@@ -7,34 +7,3 @@ / {
 	compatible = "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0";
 	model = "Raspberry Pi 5 d0 Stepping";
 };
-
-&gio_aon {
-	gpio-line-names =
-		"RP1_SDA", // AON_GPIO_00
-		"RP1_SCL", // AON_GPIO_01
-		"RP1_RUN", // AON_GPIO_02
-		"SD_IOVDD_SEL", // AON_GPIO_03
-		"SD_PWR_ON", // AON_GPIO_04
-		"SD_CDET_N", // AON_GPIO_05
-		"SD_FLG_N", // AON_GPIO_06
-		"", // AON_GPIO_07
-		"2712_WAKE", // AON_GPIO_08
-		"2712_STAT_LED", // AON_GPIO_09
-		"", // AON_GPIO_10
-		"", // AON_GPIO_11
-		"PMIC_INT", // AON_GPIO_12
-		"UART_TX_FS", // AON_GPIO_13
-		"UART_RX_FS", // AON_GPIO_14
-		"", // AON_GPIO_15
-		"", // AON_GPIO_16
-
-		// Pad bank0 out to 32 entries
-		"", "", "", "", "", "", "", "", "", "", "", "", "", "", "",
-
-		"HDMI0_SCL", // AON_SGPIO_00
-		"HDMI0_SDA", // AON_SGPIO_01
-		"HDMI1_SCL", // AON_SGPIO_02
-		"HDMI1_SDA", // AON_SGPIO_03
-		"PMIC_SCL", // AON_SGPIO_04
-		"PMIC_SDA"; // AON_SGPIO_05
-};
diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
index 60a6f683d1ffd..62c1f9ced80e1 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dtsi
@@ -64,6 +64,37 @@ wl_on_reg: wl-on-reg {
 	};
 };
 
+&gio_aon {
+	gpio-line-names =
+		"RP1_SDA", // AON_GPIO_00
+		"RP1_SCL", // AON_GPIO_01
+		"RP1_RUN", // AON_GPIO_02
+		"SD_IOVDD_SEL", // AON_GPIO_03
+		"SD_PWR_ON", // AON_GPIO_04
+		"SD_CDET_N", // AON_GPIO_05
+		"SD_FLG_N", // AON_GPIO_06
+		"", // AON_GPIO_07
+		"2712_WAKE", // AON_GPIO_08
+		"2712_STAT_LED", // AON_GPIO_09
+		"", // AON_GPIO_10
+		"", // AON_GPIO_11
+		"PMIC_INT", // AON_GPIO_12
+		"UART_TX_FS", // AON_GPIO_13
+		"UART_RX_FS", // AON_GPIO_14
+		"", // AON_GPIO_15
+		"", // AON_GPIO_16
+
+		// Pad bank0 out to 32 entries
+		"", "", "", "", "", "", "", "", "", "", "", "", "", "", "",
+
+		"HDMI0_SCL", // AON_SGPIO_00
+		"HDMI0_SDA", // AON_SGPIO_01
+		"HDMI1_SCL", // AON_SGPIO_02
+		"HDMI1_SDA", // AON_SGPIO_03
+		"PMIC_SCL", // AON_SGPIO_04
+		"PMIC_SDA"; // AON_SGPIO_05
+};
+
 &pinctrl {
 	bt_shutdown_default: bt-shutdown-default-state {
 		function = "gpio";
-- 
2.56.1


