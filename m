Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8676A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mUQ/e+EQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Px+xvuXE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=; b=mUQ/e+EQu5Ae0r
	adwKzXylMx1AqR6GBgDw89wJTOa5kZynr7rJ3Uh7x0Xx9k0J2a7pzD54Y4x6acFeg2v0+s3z0q0R9
	1ebp9eOMFy82L0sZQXmvA7VCoJ5pRrEz8QWduosQr0Wo9/G2JDBK2YC58tBEFHamSmfbHhZ3X1t8C
	cL8vvwZRtxssgCruh/iTGU+14lDyTu+V3is2/EZj/EOeWrUsfUJsVBzS/BYdSeXaCUrjb96NXimmo
	br39UpPm0t5o61tMPXOzWT2lxTlRr4zLIXlAxj5RLRFrTmUYW2rz0cEw0Jlz0YpvuUjgOYFFEwrzW
	Cb+iHDsRqFgZm94s3xLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlM0-00000002BuM-1cZg;
	Sat, 05 Dec 2026 08:42:48 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlLy-00000002BtV-0mJl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:42:47 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so983380a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460165; x=1797064965; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
        b=Px+xvuXEqKQzmQItf/CInjMbDrorN7dGNvtdXxTcFLaL9Yv3OWBBTRxjkgDntLrVw/
         DQtD4WIZdzWWqqkk6myMkRQwi78TF1ZAFayDdL4RrG1/tnDZcWCaaLrECI9oa5+bGlYC
         SQE1w42x0Noz1oiPkPkx4GFLBkQdvViWRRrIRGaWquXKr5AyqPcQ/t37xR/jbLhonlCT
         HZSjNMH6VZOYCTWAgMeLnB3GkDi6FRQQuSgUe4Ee7Rm9Du+NPXcg8CRPx5y3F58N39hD
         5+pCttMKWFe43YbCRmuBQ8wzQytxN54KQITQk/xVe76oSmlYaQw0uCr90FD/E98hFaTz
         /D4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460165; x=1797064965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lJ3Uekv+BFFs5Zc8FJofFFxOTXX+7WHVwi5fZjYYhQ=;
        b=NaJOh7H+QT1zEa+Cj5o+MkVMDKtbZ45skwCzP1IYhDpvbZ2UaQlgoIlkiK/yDVdHXv
         +r6Xwmhw+RGPcXO3npMowlUPx5V4Zmoq6xwhpcKJVSXW6ETyOAhR7RPGiR4JfZKKTFIS
         xyYUSHw8vWgJIxGRXCOngAVgovvwn/QJ/c15i7M3sT5Uve0I7P5ELKgbT9pYahw9Dgxd
         7W0qZKmEPXmP+HoLILYsexpxRYiCkiG4eTBBVHqNP6Oqb50lYoqA7B8R3JUOpi2h2uPt
         e+kawozUqJu6mhqvlJ6ZtSQABE2jFi3rA/l1NspD6mIEifGqZTFiDE04CFfFkAYUa5gc
         qEBw==
X-Forwarded-Encrypted: i=1; AL+hErHfTKKxDt/xF7hO/kAZMoQyEn6bEMI78zZXsQp+mEdMGtTAs5IF/gfXYHQTKvd7RgwL4OjiWQK17a5bcXO0dYFx@lists.infradead.org
X-Gm-Message-State: AB4q+uEnTWe9xmSE8YpBogYvARh0HhPoZJQ9bZNQ9RNZtFASr5UQKnOA
	oNtZlw3orgIA8e4ATH/thMfP31e1G9ncF4stYBbpW41wgRfeWAb8S/fpQoeurIkzp5o=
X-Gm-Gg: AZFdTZf3g2dfnX9Yx0J2vWB/RlnLdjDi4vVEX0Ndh8y0tUnUfgNDyjqmLYinlROe7AX
	Pq2V9SQwEQ2Tw8sVWRUg+HEJrw3Qku7oIoX3qh4k6SbOg4xY/kGz4TLd8gX6c03I0eK83C4f4Kn
	TQQQy81ptTf+xtoOUHGiPpCvGqhdqHpP4oydmWZ2Elb0GsERwyadDdPzeN0+y/DxRcNCvHbqpkD
	uD4nAoi/uUh5c4cinoR4LBbde1qUZJ3aetazGE82UiTKgCJfAQYIbKADFCMLJY5N7gURGk/Kq97
	Yjw4HseasKta0oxEWQ0Ns2xizvpfS9RemLZwPqqV5HYHN6pbPQx2U4kqKtusyIF57FdFzwbu2kd
	styCDfwTcQWnqoc2bPKlgjx6ZOewcJI8JO+f1foygv1lUV2wBQxS7vIvY4NFQ6fMN8wVY9J3Qnj
	hTS+GfGXWdR/cJumEtoCYPXKEChE5ZDy3BFPQTNhHZ67cxDLyOWWfw17BeV0fQz8nvz4B/ReWDA
	Jm79sElNZAzdffEspDXfJOHbWY2BePmLO0h7hKy1+8vnsPHinHJBn+AUHJOMZqJU8YEPmmYqAGk
	UlfaR/Az3cFWZ2hw1yzJNyPwKRRqVV+/jRFGOh+LGzbPINyU6TheUHEuG545h4YXwjyfQFztgmS
	ntKnGguM56ku4QfRGJj6163wheezD4VwD3488QmMbgy4=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr3933542a91.39.1796460165175;
        Sat, 05 Dec 2026 00:42:45 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 2/5] ARM: dts: bcm47622: Add GPIO blocks
Date: Sat,  5 Dec 2026 16:42:18 +0800
Message-ID: <20261205084221.1564842-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_004246_303175_3DDA5DAB 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

The BCM47622 has four MMIO GPIO register banks compatible with
brcm,bcm6345-gpio.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index f7953effc1..f0359f7ae8 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -126,6 +126,47 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		/* GPIOs 0 .. 31 */
+		gpio0: gpio@500 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x500 0x04>, <0x520 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 32 .. 63 */
+		gpio1: gpio@504 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x504 0x04>, <0x524 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 64 .. 95 */
+		gpio2: gpio@508 {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x508 0x04>, <0x528 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			status = "disabled";
+		};
+
+		/* GPIOs 96 .. 107 */
+		gpio3: gpio@50c {
+			compatible = "brcm,bcm6345-gpio";
+			reg = <0x50c 0x04>, <0x52c 0x04>;
+			reg-names = "dirout", "dat";
+			gpio-controller;
+			#gpio-cells = <2>;
+			ngpios = <12>;
+			status = "disabled";
+		};
+
 		rng: rng@b80 {
 			compatible = "brcm,iproc-rng200";
 			reg = <0xb80 0x28>;
-- 
2.53.0


