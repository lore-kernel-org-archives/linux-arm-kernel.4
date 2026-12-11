Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABDC606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KBRIDzBd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JykFi4gi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=; b=KBRIDzBdKtzFP0ReZ8DSNZqtrb
	TN8m2C29wOP3ZrBBr76ri0pAKC08UFzeBhnjP/8RLWcLJsIiamjyRBUnEbmMWuiCQGtr6GtcUf5hj
	m7DQAtZ5rQnEkbYVzMHLL94d4HCqJFKmGdrJ9MjsXPgMfjY58tdYUTt5ISys6BKA2CjoeG/sGRzsH
	P/ziOGA9uvt1IUw7Uapm3c/sP9LSxjpYZICXTFDHyx8LrOR9gnNpe4TtIuOdvLE2lFIqo48Y2kOrf
	S/kkK9dkmyarJVBC9ojSMcx+anW/UAdX/1LMaZHId63co1EL06xy8o/Oykaj+Gw+jC+D3EeHhhiI3
	l37JbEJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrnl-0000000HEKA-2OmL;
	Fri, 11 Dec 2026 04:00:09 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrni-0000000HEJJ-3tC5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:00:08 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso140683b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961606; x=1797566406; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
        b=JykFi4giFiY8/x1+woKjid/fcVJ3p8TVQkVg986hTjxK7TNHnlBaClrL2vCSzt43tQ
         j4n6R6IhEC2n4gwBdr1waz0qeg+m9sV8idnlyYEMIl47TKv9oi0JO+fvXR1OAJZnNRMv
         awJrsLBopwy4EOf48f0rbQZ/hLkfBud5aezJzJ01yfKtMSy+afuApRlROrH8t+ccOD5E
         jHn7kvPCT8om1m+cspVGADJLvg1N2Hm8hqpJ5Iz3AnrEGsP+L1bjW6ljRsoNKaxGn+Tz
         stbEyFaCSWc79ybttWdDNMJABfsf9zOJU9j6obg4sS5oYrZfG/c9z5Z+RC1vUEZH1Ew8
         oG1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961606; x=1797566406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
        b=rgcvAvjtCoparBbIXodbE18iV62i3QNXvAgMbyeusVBCTLBLJauFwfitJb9GHkeWog
         ddtH7NSUsOjtRz232SkMbW1f/t9HbTEZze0dAlapA+hjwzhRAWo5ro6EIcBNu3xsp3l1
         +lMb3vDIFHH9jVjkiq1ov8/Go2iHMAIyCPfjtWmm1nAtBAgtmNX91PsboNS3qQxdWGN/
         LkVu1czAa1Ws+z+s7dPLI0oYldmCpQlo1lMokffOW67outVtuKH3fo7kTjh9zP5wGO20
         6/UKMT559U6eUKZuyIv6Q+n1YFN50M5A5+sPkJF0EBhlrjUhRj17AG36ikWJ7QavEzYT
         +i3g==
X-Forwarded-Encrypted: i=1; AL+hErHWgL+Y/iDGGJ625La+VCe+uiFlduCAeuB1kRxkQwDjXY8jyfgUZ1F/uAGf5JfYR9alLCw4/oScEwPkiQkHlfDT@lists.infradead.org
X-Gm-Message-State: AB4q+uFtjVaurXO8JyWher6dy1U2MvluzEK7Z8Y4HYAFLlb6tKyQIJX2
	QO+f1PE4bPMPSjDhpp4ANZbQkwwzXIgbRSFCtIN0tDpn46PmcYxLV1XQ
X-Gm-Gg: AZFdTZfrpJ0OrEBQAaXg98+UJZUVUBSZZ0vBJlTHgadwqpkR1cWUA0Zj9EVkzjGvGWy
	C//sXsUCKJCAM8hc6a2zM6y0zzYruimjyvlLoV7lQoV75rUUoS8b9liVoQ+3w6SM/49nlUFQYaC
	BvbGbB1amgo/AsnQWG6PpJ2H1L6M8DhFPHWlFeHHbuaILTFAztTAMJK2UZVGzEzO6gWfh4UjIwm
	06pQp8udiPZBlchLHxPhbcMPizCreiNOvcXA2/yAoyEnKHCbPhZf3C1fiSRBGdkFHZepvMh0pKh
	vT6vpbDhlqq5obbKQS5feBgYRS9gSBy2nGuIQwBp4MtHxOLPcy94TwyIY0TZlZ0EMD/3VdW+A5B
	DrL4Gih0NviOG2hamTkbacD2lU/o4Q041nTKsRhUMuiqjeOdF4pDosOQLFg0SAk1HyXAy6esJ8O
	EJf/fV33UjFeM0d47fcFr5c/aPIidasMBmCDbV8/N8yxqeBXUTWNFP7GjdnOKebPoT90V74SjGD
	ej6hTW8JmpfIYorORQ36VFH7jjJ5ZMIgZ3EOL5TrFn3P6nIrRe7BnBnB2nHvXBShKr2N9d/USgZ
	xkNVIvEjjkSKgDik8Es3PSWnP2YSlGv9Grqs6wssGLee2eUS2GhywBWMy8ryDWqGAsvRZW4=
X-Received: by 2002:a17:90b:498e:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b8ba1c66f2mr839958a91.7.1796961605693;
        Thu, 10 Dec 2026 20:00:05 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm1130156a91.0.2026.12.10.20.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:00:05 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: robh@kernel.org
Cc: krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] ARM: dts: bcm2837: clarify Zero 2 W pin configuration
Date: Thu, 10 Dec 2026 22:00:02 -0600
Message-ID: <20261211040002.52296-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_200006_997807_80C54E70 
X-CRM114-Status: GOOD (  13.07  )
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

Document the Zero 2 W's GPIO43 Wi-Fi clock configuration and UART1
routing to the GPIO header.

Clarify the SD card GPIO line-name comment and spell out Bluetooth
in the shared Wi-Fi/Bluetooth include.

The SDHCI node inherits pinctrl-names from the shared Wi-Fi/Bluetooth
DTS include, so remove the redundant declaration from the board DTS.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts | 5 +++--
 arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts b/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
index 85cf594724ef..adde7820283e 100644
--- a/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
+++ b/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
@@ -87,7 +87,7 @@ &gpio {
 			  "SCL0", /* GPIO45 */
 			  "SMPS_SCL",
 			  "SMPS_SDA",
-			  /* Used by SD Card */
+			  /* SD card */
 			  "SD_CLK_R",
 			  "SD_CMD_R",
 			  "SD_DATA0_R",
@@ -110,7 +110,7 @@ &led_act {
 };
 
 &sdhci {
-	pinctrl-names = "default";
+	/* GPIO43 provides the Wi-Fi clock on the Zero 2 W. */
 	pinctrl-0 = <&emmc_gpio34 &gpclk2_gpio43>;
 };
 
@@ -127,6 +127,7 @@ &uart0 {
 };
 
 &uart1 {
+	/* UART1 is mapped to the GPIO header. */
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart1_gpio14>;
 	status = "okay";
diff --git a/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi b/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
index 0b64cc19941f..cedcf3ea1b40 100644
--- a/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
@@ -23,7 +23,7 @@ brcmf: wifi@1 {
 	};
 };
 
-/* uart0 communicates with the BT module */
+/* UART0 communicates with the Bluetooth module. */
 &uart0 {
 	status = "okay";
 
-- 
2.56.1


