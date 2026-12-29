Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95180606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FeqzZcEA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3UOgSe+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=; b=FeqzZcEA47iDzf
	O4CLsGE5iJP6jbdeUCbc6GlxpKHzwtKNb8Gt2DMjpfK7sQY462e6n//daLgPnT4awzIc/GFy4uZ8z
	7V6EpHvih1SBRdTp4qlWX300RzkjMiZ9XZ5wOCnff2febyCJSE1fwn/pEwEMV/WMpAO8Vb37Uck5D
	sEjo7UvBczcYv99Dnu87S29LBu4Tru7WfCsZ76XnQ5fjT/mJgk43XIsU9eVlVexEdqda/LX2BX0A5
	90bKRH2krYxIZu3w/pYRbcMcJLywY+5hIAJDcd4OvEFW8jyrApI8PxNYWgXc6S1sp/1RondlOxO2O
	vqnVqIVCTMQalCMniykQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ7D-0000000495d-1QxB;
	Tue, 29 Dec 2026 15:27:55 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZ71-000000048xH-2xjJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:27:44 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so13910965e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558062; x=1799162862; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=;
        b=F3UOgSe+J3L+jmTAW+O/gbMLqekiLCNYMv4mY8A3LR7WpM4SxuPH9mW1YsxYKhgD8g
         IGK35TfJfMIAMAjYNPwAb5Jp84qH/6b5qyhJz48GmPTInjw+82K9ni5vtvXkkNjpDIQR
         BM8WkfKHUpgodsC6ObVmk76kGHSJs8vxposkFswsVfw0LwPRKYrE45CnIWXsGjXdXQPl
         ubc1Vt8doOjv4PU+tY5Rjo8HyJZS5jt+igJcqovC3JX8Nu4gpPfRScG30+FlVU9Mq5E3
         v1RiUvY9q6170Q5d4v/VHww1nOEPFbpX/s0blQL3B+BiaqZSit5VGvRerziq2rW3CUDx
         xSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558062; x=1799162862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07+SttDjS2Mo5wdzsrdMVXmZCIYdKGBk2mxvduqGQ0c=;
        b=z8ov9qrY5iov0HDlqI/odbIdyrSkZv09b61efEQBQBVDV6MDGVk4fO0eeZ2EdN3owl
         pJPFh6KOd6xNQrjSqI93x7xttJD9vpnaWhACGfmBg+qUvuUnDdXJMUAnpo2AUJHtzbMX
         x2nlVwjE8Qj7iD60ChV+HRZOcX9fzJ4whYLfYkS9RC4eCLHBxKAJ1H66K2rzXt9ipbhO
         xOpoLylvjsEAMSv03cBOP3oImoqkt8DB+E0Uk57c+xQDKsl7uz2lFD75432KjTuWD6OZ
         xca8e/2qFjcaVwKlqyaIK/OgNTms6NKkfsZu1rATqwwdBMxIzL58AFlPyZN3Qp4IsdWw
         NCEQ==
X-Forwarded-Encrypted: i=1; AL+hErFwfNRQ/1F8PFKySgNxN1+g+qss7lp8jGXGqfHUNTLmUlJhyLGcKPhZqWvCfc/fOfMpZvdU3j+w2bpBqb3vWiYl@lists.infradead.org
X-Gm-Message-State: AB4q+uHF/cKyCtZYfHYypFsxzj/OWcO4jUKG8lpctYhK0WSc9Uf7y+yd
	HPfYjZ91n8Nqwl/DYKmnLraNuPm90tuj2EucHfFTV4GDvAsE0A6vh3+C
X-Gm-Gg: AZFdTZfLTrmzMYJBziRaQICHbHc2jJnkFtBJbAOLGkGNmNBJdl3ZuoJMYmbbXNr0b+v
	bymDfoCG090C4bw2o4tX9EYeuxNUdMzMaeJ1MS4AcnJjbabK5LcI9zXMjjKSuxW+884BKJsEqdA
	od0+shx4opz7AIctVMQX6jPGgcNcCNixyFXrf9P5tLUZjjoZHz4TXcX7JiiyRf+iQtIhOU/+U/+
	U7nftZJ5PzVzebDNG1lhL86MTUZSPifxiwHS4vTUbXDiI9pPRNbCodxqV8TUPQNoCKutoug/kz8
	Ac5IRMr63ekAgKNcvXIV3FCN5ngM7skduCmOAh5N8iUAIiiB56uVEWBSP8UfMcqw8mb2qwAil9d
	b6g8W6cUuhywheP/YALesd2coyqDnXjobQJij9MrLIgUnKLTeGX9+4Z1NNx2BoesfUrvbsfIbfz
	p6ah3/b6ptp95M9CldeZID7f7LFmcs0mxZA5PozLb8pXyPiKmIx4WJj5YPr5lF8pJjghRC/6MId
	HCXK8EZJ+6WH9xngyvxdvph2WMMq3028REFNlUIqNTpytdJ4GcEz6ncXeEE55RKZ6rFxw35EklV
	rtjvfDMFmgzC8yGABXWc78Hn1l7cMIculanVO0ZSjQCH0TxMrxVO65g=
X-Received: by 2002:a05:600c:3ba5:b0:4bd:b4f2:261 with SMTP id 5b1f17b1804b1-4bdcf8be6e3mr357445805e9.8.1798558062058;
        Tue, 29 Dec 2026 07:27:42 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:41 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:24 +0100
Subject: [PATCH 4/4] arm64: dts: mediatek: tungsten-smarc: add audio
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-4-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=2354;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=jZ5OHnBLSYaNfS/n77qcFk67ROtV2YIUIY57W4mnsxM=;
 b=JVwrsC6rUXZtB9zEETp3jlnvh/SxEK991Bghs8cKvM1ZWr0WDyv3jeyrHrtv8IkjSKY9xnGMW
 /MKd+4LWbw9DqbZcILsfP51pl0WujwzTVyaDL5yduz/rsWwbwe3x6Ph
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_072743_785006_B0ABD459 
X-CRM114-Status: GOOD (  13.64  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Tungsten510 and Tungsten700 SMARC modules have a WM8962 codec on
I2S. The codec and audio front-end are already described, but there is no
sound card to tie them together.

Add it, with analog playback and capture through the WM8962 and playback
over HDMI. Capture shares the bit and word clocks of the playback
interface, so set up ETDM2_IN to work with ETDM1_OUT.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   | 50 +++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
index f2ad9265be31..720b573794f4 100644
--- a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
@@ -233,6 +233,9 @@ &adsp {
 
 &afe {
 	memory-region = <&afe_dma_mem>;
+	mediatek,etdm-out1-multi-pin-mode;
+	mediatek,etdm-in2-multi-pin-mode;
+	mediatek,etdm-in2-cowork-source = <2>;
 	status = "okay";
 };
 
@@ -541,9 +544,10 @@ hd3ss3220_out_ep: endpoint {
 };
 
 &i2c_mux_gp_2 {
-	codec@1a {
+	wm8962: codec@1a {
 		compatible = "wlf,wm8962";
 		reg = <0x1a>;
+		#sound-dai-cells = <0>;
 		clocks = <&topckgen CLK_TOP_I2SO1>;
 		AVDD-supply = <&reg_1v8>;
 		CPVDD-supply = <&reg_1v8>;
@@ -851,6 +855,50 @@ &scp_c0 {
 	status = "okay";
 };
 
+&sound {
+	compatible = "mediatek,mt8188-wm8962";
+	model = "tungsten-wm8962";
+	pinctrl-names = "default";
+	pinctrl-0 = <&audio_pins>;
+	audio-routing =
+		"Headphone Jack", "HPOUTL",
+		"Headphone Jack", "HPOUTR",
+		"Ext Spk", "SPKOUTL",
+		"Ext Spk", "SPKOUTR",
+		"Headset Mic", "MICBIAS",
+		"IN1R", "Headset Mic",
+		"IN2R", "Headset Mic",
+		"IN3L", "Headset Mic",
+		"IN3R", "Headset Mic";
+	status = "okay";
+
+	dai-link-0 {
+		link-name = "ETDM1_OUT_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-1 {
+		link-name = "ETDM2_IN_BE";
+		mediatek,clk-provider = "cpu";
+
+		codec {
+			sound-dai = <&wm8962>;
+		};
+	};
+
+	dai-link-2 {
+		link-name = "ETDM3_OUT_BE";
+
+		codec {
+			sound-dai = <&hdmi 0>;
+		};
+	};
+};
+
 &spi0 {
 	pinctrl-0 = <&spi0_pins>;
 	pinctrl-names = "default";

-- 
2.43.0


