Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9F2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sdvq4UIz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYx/14Jj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=; b=sdvq4UIzB+/5kE
	k1BwE9Z5/9ovAKTs203dtkIBwBZj1UtJUWr2GpR2vq0Hcrp3mQg8esHGA6uYLW4shazzoyde1MaHf
	PPNzO9Kaw/pHViB7uc/ZGNN3b5cPtJOddXoyXv6KctND+gpNqqBS5lkjx9YSOeEd13Gxysew1eJdB
	y+0LPYIg1TOiMxvichwbTx79IC50etUNE+F+hf518mKWS+AKYWpgZKRHo9Xon8TBeK1i4JdxYDl9S
	kQnD/SYXLnJ8nx129WWeCHE9eyVziCxrt94vwfglBBAu4QfAiEtyc6LGKIutegc/tvzkNs2FATjrB
	gK/0gBUUHTsCHRZnOazQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIq-0000000B4w5-1IJt;
	Wed, 02 Dec 2026 10:11:08 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIi-0000000B4f6-3IYe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:03 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119672365e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=VYx/14JjYz0HfIRIFPzgxV0Y7kwsdQVIEDWOMrfIY7ic8iW+KeZ7LT991e9wuKuHkw
         TIeLafBgUwcWEqPGUmUkA5HI4Ha+5R4oQTSJ393M4RTs7C/+OYYa4vxZ916DWUcpvUNK
         B9/gm14GxYGekICMuglFOnERj66tbh9bPyYF0wO32qQZkXZJL/l2bQvGxv7dMc/Jp40c
         HzjQuFKaR2ht6prMq3K23kKgQtux8z0BeAb8itRm3xvSwB2npG4M8iQiX+X3AhiqBYLt
         cIzJzVrPex1d+VKmKcNNu9/m1TDFlKkpuxvKe2Xb+/HuqUj6bNg/tiIcwFufhkJG5fu+
         74Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/a4DDZkULpkfxaE5kGJ7kgjNQPkZBpTJ4KeEOsPSI=;
        b=MkvQnCFFT56fU/DAGxp2PVDumQKbGwADhLqYvxaJAUuTjFtXZdwfyeJg0cSK4XEXm/
         k3mhGrueklBdMo03yI7QkTXSOUYbopXBSupLjEDE8UegUm5y6MBwnsoD+q8V3xPWo+TE
         WkRhywBpytkDUIPsDZPVHmVY79UH1aCNqIGPCDv7JOehyMmo1cggTWN4ULnbUGon9p4p
         H4mKYKl8Hj7GIG8+B5xBLqd4vtRwDblh9tWzSq3+dM92pHuF9XBuhlD5qHlQe6CZRbqd
         d6YMj1ug5IpZlI9xuIy6aW2P7FzmnM4kC8SNnwFpM8VEVxUC14vVI3ucUSFXUzE5T9z5
         1B0g==
X-Forwarded-Encrypted: i=1; AL+hErHthWhWRIBWTgmMy2+Ygp3jzQS6ssDr78iiH1Y0wZqYhSLoBDDcGqLuL5fQ2iGrI/WAqJRVrxEDGEJqrQd3Z8ae@lists.infradead.org
X-Gm-Message-State: APuU4Z8Irx8p0xG0EOT8r1bSlmGgzQykotN5VxRWxgwvkPo04CGXVuQX
	WinMosrOUwaU2sNgY4AabfDErXmhCn4pZ1u758IoaQ6UWOECOt+jh9cB
X-Gm-Gg: AZFdTZeIHRd7ua3Gc+KVTpW0gMZKd6VPdfF8qO622YUrrQoyV2SMRsXtzOO12kWR7CM
	TFz5YO3CBqMK4L6JCaubBgLjFq+SFGyJIew9dFWNCgLuUj3Q+d5yH8DGhw4SGTUjTB4s9uI6LPr
	GsX2/SSGmC9x9UdeEQLcYSrcq+9yvqx/+QhsN0GeVC+icXlppCCMR9RebV/tMNVjDppB0KXzUXr
	Rba9ZaVplrQk5498UV8d66dJR/zNbp9/tx2KXTI1Hd92zRTGHQWU4F0fWR4lUnwx2N2GgPONW5a
	J5/o4dPWl074Q0R8MxZmOl5PumBWPnENya93M1Rjjyfk4zn7l/aLXiEhoK9iFBYIrOnu6Ox8buD
	m2yKS1Z9gE0+1ccZwRUwuEwZ6NGT/Et+tyUCmLdMz0ilUyR96mUwQUOptSq8G/MDm8SRgpbvXhR
	COyPR+8ponX4XSvYVYEAD/Mwtva+myK1c0uDM7v5KVLT7bOlMuw34nWi4kFl8oUMQgpw9BPNB8l
	djrTjOd3n1LIDirWR7giw8WLKnPPDiZCPGf4+vZW7JBRtDkjFlyHbp1pLrGZ72MEy8/sDyZcjU5
	vXQ8AeIp6dzFvAZtRM9fWzvL03ERZ0vTck5xK5ARM1Z3PQ==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr739632405e9.32.1796206258824;
        Wed, 02 Dec 2026 02:10:58 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 29/35] arm64: dts: amlogic: use the system clock for A1/S4 crypto
Date: Wed,  2 Dec 2026 11:10:30 +0100
Message-ID: <20261202101036.116145-9-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021101_153738_30F6F324 
X-CRM114-Status: GOOD (  11.91  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A1 and S4 crypto engines are clocked by the SoC system bus clock
provided
by the peripheral clock controller.  Use <&clkc_periphs CLKID_SYS> and drop
the synthetic 64/166 MHz clk81 fixed-clock nodes.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 8 +-------
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 396260b7b398..1b064c556c68 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -691,7 +691,7 @@ crypto: crypto@6000 {
 				compatible = "amlogic,a1-crypto";
 				reg = <0x0 0x6000 0x0 0x48>;
 				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 				power-domains = <&pwrc PWRC_DMA_ID>;
 			};
 		};
@@ -775,10 +775,4 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
-
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <64000000>;
-	};
 };
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index de173f40e15e..c004ab7bbdfd 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,12 +71,6 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
-	clk81: clk81 {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <166000000>;
-	};
-
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -631,7 +625,7 @@ crypto: crypto@440400 {
 				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
 				reg = <0x0 0x440400 0x0 0x48>;
 				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&clk81>;
+				clocks = <&clkc_periphs CLKID_SYS>;
 			};
 
 			gpio_intc: interrupt-controller@4080 {
-- 
2.47.3


