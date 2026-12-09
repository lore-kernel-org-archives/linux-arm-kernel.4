Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F35606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zDnGG65k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXzJTnb0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=; b=zDnGG65kJj3mDv
	k/NJHwPYUYOnZYH3mzpEeoxMWS+3CesCWxuc5nm7JLlwP2IoiTV+fE0RNansAajpvnCk58MiJTSlj
	vTCKmHt2qtMxwk8CMN6/JA1FED6LdZPpKxxJKu3wwfzXyTA2IFqh5yjSAL3fSFudAItOyo1s/2EkU
	KWA4RW9heC3StQZI48QBZO68pGbwxrnDSX/tg4enzoP9jred/hozlcqB4sUOtj+BDUAzLMKyYCAx/
	Oif0Mt1E/A9ZYKx2ZZk3Z0nK2KBKzGxtyJR7E9FjE2iVcFeXJMhtnvrMdBe0kTy5U0wHQE0voZukV
	mUhgxDUV2ZhAAM2WJRUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCN8-0000000B8Tw-2FOx;
	Wed, 09 Dec 2026 07:45:54 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCMG-0000000B8Nv-2A81
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:45:38 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f402a5e13bso2910575ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 23:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802300; x=1797407100; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=nXzJTnb09eLMx0sJi2k4WwQ21QzavYw/dvwohfVu4ykLszT8Ef8WrU9npW3JOws5BH
         rmYitYwdvULlZ52K5DkugGcr9tVXhTT8tBU2NEG4ZeXWeRCksAjdjYXC1V4gCpdd3t7c
         0dyFitkODZnXJOtg0ZRRlp0pvmoKHCkTLZBeykJBB1dq2jWc/EkAFBPfwi3NkQQSUcAj
         HLIDs87KzbfZIjDoxQhv8W2HT3P7cZuEz/ZVl96X5DK2mYfYJqZcTUvz9ZU1fsnc/dVS
         5HQ3Gey5jrxibQZQ55cDWTjGZOpZLucSKp2x9KtMzpuxpypNk4uGNay9qeMfeiu6DoH4
         SKUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802300; x=1797407100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=dW4qHGt0VUK4JQtLCurrA3peDnUqS6af4eOOY8bKoZ00SQX0fQbc06TnZDdf0GQFud
         kiUkqJN9geXslEPjumMs1c0ntugEhOUf/Lewyp+phHBejVLJQLN8QytYHC4XJAQw3cAy
         tN+mdgBBEi5HzGona9VmcDA0WCV56wpqYi4cEw/wqjL/uHYPaiAcHzz2s0qJz6ob/Pem
         +XzK+BANgrsFGygmb9LeOGcZnajWOn6YDCltIRTOk5FOcKt4yNwNTgwJNN4DXOx9ds8v
         7TA4NoPXxcH3ZQOlducPtjf//IaPpTdYNp9YV8cVVPNrLtkKDP6YSWsabtqV0C9P+3yA
         RDQw==
X-Forwarded-Encrypted: i=1; AL+hErGhEERuTVp6qMbsR6/vkccEFFtPbDu6fFZ335KSChkExPbSJb/q7G0FdySJq6gA88KApfkNAKiqMmvGcdmKEz4c@lists.infradead.org
X-Gm-Message-State: AB4q+uH53pBpoba/4r1ST1oyxrxDYzwkPVkRxHeKVkZhXZ7Oe9C7mU4L
	qGa62grBpQeSSiJPvi2Sye3ELdIYdIrCq61FfL9gV7H+VNbemRgQQ2f4
X-Gm-Gg: AZFdTZfRL8eaaw2gjK9qiDe0exbboBhbwCon1GAKc0WCyvoXQqWTrLU3oOMlBxB4Rf0
	+JDvApVT6g/BsgFGoN0G88JQc6aCMb8PKcUUaECGy7lZlZe+yYWFxH7DpEPKsiHRJg3oJWasgFG
	tSbpHCPg0jE54Cjkwt1hA6UE6A7uw0vzQc1VwDrJBJOKhpBskBKt1BpcrNSz7N5jrQKTyjJAwRA
	/+EUI6eJzjAmudiMWCgp66cmV8qTwkXF1doooCCVd/fGxa3XVRkiLj3x2IZY/qpDp2phRGLfs2A
	5t8sP8hnb6S9X992Z77QBQP6r2yeEIq2kQoUTcMc2PL5Ap/D7IEBOPGnyxVDunSjamSCj6ryXMv
	AlVFZSz1T2G3BA6hk/M2XykiV1yzZkK8l3fOpqVrv/nsT4g1JeRx4otISb7KlzTOuumNAadMEvE
	xBdYrI86gh8CNTSJ3aeKPJzt3rnD3N1SeV7i1LnIbVAjpekEWMI+Fd/r1P9RhLNYieFxr1XREdg
	4jZ3YPVS4h5J/WNWHKWSlHhegUv+NPXKSE9axD95kC42x3HBzmLgx76lDVbxNi1PhB+d6emdvnT
	XfK1mBUrQ7UPD3HnF6gGYuNZCMofyDMjH9ntpF1y3kdAKFamnAEKHPE6L7RpjeLzGqJi8MKm5LZ
	X66oW9otiLJQ3
X-Received: by 2002:a17:902:da86:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f42c34fc9amr22335545ad.2.1796802299913;
        Tue, 08 Dec 2026 23:44:59 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:59 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH v13 3/3] arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC
Date: Wed,  9 Dec 2026 15:44:41 +0800
Message-Id: <20261209074441.2726458-4-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074441.2726458-1-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_234502_091712_7F0AB28C 
X-CRM114-Status: GOOD (  10.33  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add I2C controller nodes to the MA35D1 SoC dtsi file.
Also, enable the I2C2 interface on the MA35D1 SOM board and
configure its pinctrl to allow communication with the onboard
NAU8822 audio codec

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 20 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 72 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..488567f830a6 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -57,6 +57,18 @@ &clk {
 			   "integer";
 };
 
+&i2c2 {
+	status = "okay";
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2c2>;
+
+	nau8822: audio-codec@1a {
+		compatible = "nuvoton,nau8822";
+		reg = <0x1a>;
+		nuvoton,spk-btl;
+	};
+};
+
 &pinctrl {
 	uart-grp {
 		pinctrl_uart0: uart0-pins {
@@ -100,6 +112,14 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	i2c-grp {
+		pinctrl_i2c2: i2c2-pins {
+			nuvoton,pins = <1 8 4>,
+				       <1 9 4>;
+			bias-disable;
+		};
+	};
 };
 
 &uart0 {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..28488889f564 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -372,6 +372,78 @@ uart15: serial@407f0000 {
 			status = "disabled";
 		};
 
+		i2c0: i2c@40800000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40800000 0x0 0x1000>;
+			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C0_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c1: i2c@40810000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40810000 0x0 0x1000>;
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C1_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c2: i2c@40820000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40820000 0x0 0x1000>;
+			interrupts = <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C2_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c3: i2c@40830000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40830000 0x0 0x1000>;
+			interrupts = <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C3_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c4: i2c@40840000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40840000 0x0 0x1000>;
+			interrupts = <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C4_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C4>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c5: i2c@40850000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40850000 0x0 0x1000>;
+			interrupts = <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C5_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C5>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		uart16: serial@40880000 {
 			compatible = "nuvoton,ma35d1-uart";
 			reg = <0x0 0x40880000 0x0 0x100>;
-- 
2.34.1


