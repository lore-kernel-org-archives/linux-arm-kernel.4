Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E62606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 20:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U3/DoN7F;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpk2iCi3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=; b=U3/DoN7FQT6I39
	/M7TBkgGXHXy7JZJI6Di5LJ/uJV90xldki5bCTxdNYqxKvw4NtlOvp1UvU/rIqhhMHwKYXcQG83GR
	cepmb48z0LExmrAxILNBBlFgYsPn8Jy1eGeAjrKf4UVDWp23vxaA6NPYBD5XxMYGVZKevV3rpbOTL
	Kn6tZLAEAzG2DXHUZYaAOet0AtSlvJDdFRlFWbpSj6QupuFo1DDCMMfqTeFldYyIEM+sJVVW3BPqJ
	zUMUGdfWqLUEX8E+a0TfPj6BCVtT3EIwLlrhNjOUGY9kS/h7MjYzMoe/bj2JtlVpLYCAW1pOCUVbx
	pv4hE21tWkPi167qoO+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16m-00000005JZk-2FLo;
	Sat, 19 Dec 2026 20:32:48 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16g-00000005JWu-0mz5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 20:32:43 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so26497055e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 12:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712360; x=1798317160; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=jpk2iCi34x3gdg6XpxpmcEBeBqMFVkMRxJOy9Qc+mxt0jmQc1edc000LGye3B1vs3O
         Uz8di0hx/5FK8KypuVz9p1CPOODa0xuaFVQmK/lXac5+gAWwOCKY2M18ODFWMWwqaLSM
         DO08mJX40P03cUq/7yX9cXn0/lIFHpLGTUlM5ZHthAHah4nfv222osM6uHrwM1t7iuRB
         Mq61PMnik/8M82awm2yMeYe7+b60SWpFvZ3tu1lEaleo2zGO2OmLDXPmALzdWW5c5atX
         6NcEKIMwMgGfdJriHLJLxlHyq+C+TTrIeYAty8b+fwEQHtIq113lFP2XflkDXocaTcYa
         nGTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712360; x=1798317160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=Ujxn7HAqxjPvMW9jyqqApyMOTFLgNLLhDKFKFO+Y/uc+YadBGW7EtLcwnaDhqd46Hj
         /Seq9ZNMF8n+cYoGigk0cCPtH1CTvLHO0hrS2WJV2Gk7EDrp0Y1u+LrEEP/5a07Ot3Lb
         F0F4m3JgxMZnf/u59enpMHKaG1cOWGyCExufo+4DBFgUPMlWukgLF53bQRbudkc7MiuD
         Eqz9iNcBCe48eq8t9pB3pXUopVTJ07DBCcT/6SH3mFiwZtiEt5KFCDKFjELmeZH+dpWO
         IWrSQ28ouIR9AburAEs6Z3Y1jQoe9WLUWlKEAncKiZI2h6A1/bJ3GAi22Wd8uvZVyizf
         QzBg==
X-Forwarded-Encrypted: i=1; AL+hErGT+wsSv2AvePaSNxGq6eX3FaOhunF7IGfyCHd86CO5zNwICjyUv1eM31iMVcOEI27ATZF39/m29/8pU/JEEJ4c@lists.infradead.org
X-Gm-Message-State: AB4q+uEspnu0TzyekohOs9Z62PEVyLc67G7MXvdKB7B19uoDWaSOKEsl
	yRwspva0LgxsHMg0BIOXa+AfJ31BgdtEblwJUWmbdTu+ecF9IdTBIgsq
X-Gm-Gg: AZFdTZffrbnH+q7S40UlWKxr7U8SWJ8ogzMcnCW1MRBecfXKIr4Tqsa7CZws9+79Lqd
	9ClR6WmjNIvproN6mlOekD0RP02LAsoFNrxcdICYD0gEYHmhQ43Jrw10otbGO915YrdD4PpXESS
	s9+m5QHWbGFPMhAQGFFThmBSluEEfw7prQ2x1fzwWGZOAkPjJBdsaHWr0FhNfxlYVpE9lWFH1jF
	5b6XMn4gqnb8lBeOmR2ksw8c55yFqZztpdMiIKLjC/CQ3Ew6/JtGnBn4Zxa0qTExiWAH8cIx6iz
	Ak0v19WKoe0CyjQv4Q3jt9zS+Zg/ENrOhelWvMGWZOJbLJT+voaqP/Wnbha9dohCdhHpziEbGm/
	Xop5N3eRgr9P3VsqeWsFD0gUom4rPENZlHBYeI+3UDGNr2FL8l7KGSgaQMXfy0bTrMumbtRgwm0
	bZvrNcNm76yC3vcHGefa3E5oSc2ClsLdx4ciX6qTIUQkyyRBlbCsq28Ua3D3SIM7oBzX45rjxtW
	7mDz4sYarVs9o2eUwbTLlvkOzSaKrrFzfp0xhH4SQErLujO+i9WQKYt01SL6PhpN8Cfh1LiLp7R
	qKKZMy1nQhChcNOw7mu1cXUmRsNo7oiIjAdf1y8IxiqY+UCAcTD8I+W4qQldJrRHx4ownayXFXl
	CZIoeas7kWfh+dC7PA1tg/lHehG25Adl6Dla8SpDfxIM=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdb2552adamr45652055e9.13.1797712360255;
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:38 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
Date: Sat, 19 Dec 2026 21:32:07 +0100
Message-ID: <20261219203215.343285-5-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_123242_432790_3BD672B1 
X-CRM114-Status: GOOD (  10.61  )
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

Add the audio codec node and a disabled simple-audio-card linking the
codec's FIFO DAI to its analog DAI.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
index ba6020989ce97..6e62f2e8981cf 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
@@ -65,6 +65,20 @@ psci {
 		method = "smc";
 	};
 
+	sound: sound {
+		compatible = "simple-audio-card";
+		simple-audio-card,name = "sun50i-a100-audio";
+		status = "disabled";
+
+		simple-audio-card,cpu {
+			sound-dai = <&codec 0>;
+		};
+
+		simple-audio-card,codec {
+			sound-dai = <&codec 1>;
+		};
+	};
+
 	dcxo24M: dcxo24M-clk {
 		compatible = "fixed-clock";
 		clock-frequency = <24000000>;
@@ -476,6 +490,21 @@ lradc: lradc@5070800 {
 			status = "disabled";
 		};
 
+		codec: codec@5096000 {
+			compatible = "allwinner,sun50i-a100-codec";
+			reg = <0x05096000 0x330>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+				 <&ccu CLK_AUDIO_DAC>,
+				 <&ccu CLK_AUDIO_ADC>;
+			clock-names = "bus", "dac", "adc";
+			resets = <&ccu RST_BUS_AUDIO_CODEC>;
+			dmas = <&dma 7>, <&dma 7>;
+			dma-names = "rx", "tx";
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		usb_otg: usb@5100000 {
 			compatible = "allwinner,sun50i-a100-musb",
 				     "allwinner,sun8i-a33-musb";
-- 
2.56.1


