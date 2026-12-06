Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6D6606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RVQb9JmH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCnGRgWZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=; b=RVQb9JmHA34YOt
	NGhYaZIcK/2lyLbKOelwJVd12o61kJeDq2iGZO2QL1+aTYHfXft1hFqVOuji3lRYT2+rh0egwapiT
	EZuIUKIWw5BH5OTr6foxnok6puWr3/aNPWwDMTnL6pKV/DQYZrw+MU5uQUtn/JVgO9aO5E023NhTu
	p6QCZWGXktx8Eq2iBBZ4Iduz6fhis81IC6+O4+WMS47trfFqxzF5DQNNrhqutTTlcGBEryS8UkeGy
	Ff9iZ26mqaztVaX2hdBWDMxe4yECLS88UBsDjWhFyk3KeCx5zxV0uxv6MAKtydeyBhKhIObn7yJrY
	GulKwB1qRw47DaZlPBNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1P-000000040ML-0T3b;
	Sun, 06 Dec 2026 19:35:43 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI1J-000000040G8-24sC
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:35:38 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-49412eb1474so1370637f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 11:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585735; x=1797190535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=MCnGRgWZlXI/tZHrtdbSrRt+ld60EjK3rkMm8pFdm6wJVDEcpBhgJxon7sYbIb1tH3
         5b/7qsJ5vZ3dKoMQN+mjuk21no2imlJPRYKBMByve0d+B5DMnftUEsI2FYl3aENqv1m2
         5/0JdwGp/1MQblGr4jWyhwCox3gNvXQFpkKtFRdFDC0MabQBEmqZmlB+LCIelrNLB/l4
         AuHMKEUnKU1/fC4lo+wC8ksSrNXQGJFo1KEdmvtzilPtVcZQKm+Dg1jsFhC45hoQGScW
         lqgWY2Km/Jg4rnxbwqoIR3onu6b7OmCTgi1rJqk1cp8oNmbHcRYZ7Vi/gNvbZxUo0dw0
         gEKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585735; x=1797190535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=mbJofKR0jeJrl9AzI2E990nrhgCNp5pwHcTCpxun4hlnYPu6tGcqQhqw/GjuPELm4P
         wJcBZh0G62Jveq9dKnZt2r2tPi2QQVfRvLTTFiM0qeeQSrc9Tn9kMGOA2GS8R3QIWNa0
         70Fz+qNBzw2GTjDSFE7PSu/xMPvvXwixazY5u43SHbtij0e1i9Zs4IsZiKC/3CDp/DBe
         axthfPcqkqrG5hGR+sli1cJY8IssByZ9Ph4FTT9zzqxi359jCQu33PrtsE3W8tssfVXS
         PNQGGEt5MMJTpG+s3qGH1xdZj/bM1QaFYjfyOhVIdq3eMfj+16fpoyEqsU15et8v6mMW
         qxTg==
X-Gm-Message-State: AB4q+uGF0TTs23pjaNiHtEas6alRbRxKNMZntAl3WQBpALO2kxYHa7t8
	QjSCZG2/MsM9B/AUbNgeYMCSHfc4RSE5/8PjngJnQ0O+BT1umNS7ctpG3pTk77Zg
X-Gm-Gg: AZFdTZfr4iqExj+uYeJ9iSyMd1Z6y8q9ptFbVDHCfecYT5krtJBwOXvlaVvj9fMHiN0
	V4M/EZFmmBZKFReMaYobb+PVBKJYrUjdh6pUv2XZ9NF0nl6VwpWU7vA4I6jKyveU03qq5EUHj14
	NCbdg1Zu51iQ52xLNfHbJTeaHP3GoVwa+kQ5lQw06oPiuSFcxn6Gtre2eS5L6NJl47AQW+2v5fm
	+oDkOqUzO0X7OPpDzClwDrfdqccTFkLoH21mzEeDFHYuHSIhE7Y/kzIi6YUGIvJGXULSO9DN1+H
	Xi+1UINK8Dl9xDqovZwbKENoBXN/KjyniyIWa7wf8EX+lpkUVslXywfJqsHPiOFzVKIYhmjB8bU
	junwIMrlktkYYXdzysaarcDtSazhT8M4zxDHFguTGOr1XCKE5IZ6R0dUFeOjqdIhSawS7KHEaTA
	rDhRZX5ZMjtXxRx7Sxwo8z3KVSzjMNzXU8LW0qA9pEW2Tr/z18MiGBqO4PrmKFHhdyPpVqK33Ef
	Rn1dIa7sDjA68+ZSIajyd6G4uwB0b/aM4aQuybbEzHN0LXdXRi9IOPEvcvHnKmgO3c6yxDK9iRA
	iJvZsEQbHWF3usl7jgyPelOjanum/eFVVecKdI1Ipbt9qmE=
X-Received: by 2002:adf:e19a:0:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4d1ea4b2cbemr16296059f8f.32.1796585735510;
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm19731292f8f.37.2026.12.06.11.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 2/4] ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
Date: Sun,  6 Dec 2026 20:35:26 +0100
Message-ID: <20261206193528.136838-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_113537_551770_7AF2EBDF 
X-CRM114-Status: GOOD (  10.17  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add timer/watchdog block, reboot via its soft reset bit and the MDIO
controller.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..df341bc7595b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,27 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+
+			reboot {
+				compatible = "syscon-reboot";
+				offset = <0x8c>;
+				mask = <0x1>;
+				value = <0x1>;
+				priority = <128>;
+			};
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1


