Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7323E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ySXeQYBB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUcEMyXd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bqsk7DcVkhChrT33o/qLQv/7jcKNapvpw5BfOj+O8AM=; b=ySXeQYBBgUzYxs
	2gC9vmqqXk5pizqtGjLQ0YIt0Bkq8AL9v2WLEKJ1hAhlqN+zLWe4E1DC+ShBnIlDp3Hb1tAsm6pUg
	UrNSAjiCBWkfgv8bbk/d+3WaKmFd4UYWZo7t3f7h2VPx/XGuRTeb0y959D3xrGLbn3MMLHbMlvrBz
	bgJTtk3k3pkv+bovFs+FQbEJZojY2XuDIAaAfxof25J/AjO0Iyij698mT+SKpkZvxyDP/ac9+hrAz
	qmYaVJv711oGuOaUgS8SrU14uSc52UJpVu7kupjg4puNv+aAbxBy0jTih6EQu660eU2qQEnn7UYX5
	/N7BXqwDVANAuOYd/twA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipIF-00000005GJt-3IaF;
	Wed, 30 Dec 2026 08:44:23 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipI6-00000005GBc-0Qur
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:44:15 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso66923845e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620252; x=1799225052; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bqsk7DcVkhChrT33o/qLQv/7jcKNapvpw5BfOj+O8AM=;
        b=KUcEMyXdxVF8a8WD5vHE3Jzb88G1E8lY7jAAHPxf8GGyOLPr4LLMo2G6zZAwGsDGlc
         4DA8eDjudK3nOoXp9KUOHUFgsW3lgvUn11JOAVwLXoOTpiMvdj/sg+s6JTVE4GyhVvVH
         CQKBAClv8C30clF+HucCPodaOSmwS1ihNW8GfdTv/VbXIlIhZaXW7P950TuW5lpMvSZz
         shX/C/V9g95oWEQ4O4x0AGbJxwoXm70GbE5UhcR4hZ8GJWjTlpefaERvqfT5VLcUwADL
         bLHEne8o9i9i8KvPtshcPGW4+TMNIKFDPWNW+fpNHgaxbw28lXiLtNvguafi0g3g5bFc
         AsvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620252; x=1799225052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bqsk7DcVkhChrT33o/qLQv/7jcKNapvpw5BfOj+O8AM=;
        b=wi1gBmFEUrIia5s7qa+PGlwosS70z3RoV5lTb3RS0QpRukLklL6/FmkX6xeLmVETmq
         qtQLr3416tQRx6IYHYJrvcBiP6Sz01lJ9eXBPRzrxXfnE7cWChD9pYOgAVw7zU3dLlYt
         /WQn5RUWs5k9PLiv+aQBU3jdZSTs57t0ORsKRNdU//xnNCtr+rdQU1FKAVnt+WXpmhwE
         V63DvAkcse7Qtt2e+daHCxvxYdjDhc8LKkDTyVVvjBKVBaP545lH8oP9N61HcdUXcfY2
         aDTd3IIRTFLCajBl82d9CNlQpHdmUayjNQ7M/lOgRSB1g2NbNdtc5nKjtN4P7AiHmHRs
         lxbQ==
X-Forwarded-Encrypted: i=1; AL+hErEP1Yw6GJD1tjhkgqsHOiQdylqevejkVTq5zgi/VnW1aVHEzKegk94GLRP93xAQMcWQ843FnqdDDenIhvojvKOk@lists.infradead.org
X-Gm-Message-State: AB4q+uFKb6ukpCmpICcus3efzLXNXAx3ITuy76RhDN4sy1E24TyVGb+D
	N5dU5SYRTe1ViKtuZ94IOxiOgQod6QmXMFi6q8oduo9vTHcZ/LgRAY6i
X-Gm-Gg: AZFdTZcphLfqqDc7EtJvMSQOCRZYtqaoJEJDn2LeE6fZbopjgee6mIC3c9AvjX+OzF9
	DquY7h1DURF7Z6SUAZGWqbogjkDig89XvBnPraz5F7WUo1AqvNMYcuQwYE+lIoP5HvjTbJsnZKV
	gd7zcrlGF/OH8NXHZTe7+l+6voluR23dajAhHEsBh2Q+kv19ks/kQLdlxYhBf1SIinQ3YSzmmKL
	zKyzfwqBaOoGwvzSCLUZdodB+n4zB8BwuEv2TZFW3s50QtwNoTlIljmQJoMeFQLMt+zvj+RM9/U
	c5YhdwwJ8z87osCT8UPjGH+XhVYp3wa8CyJQKEunVf/FD1A1Wo20vl6RCZmVVUFrBYyBHJr5YIW
	nGWUSwH6j+Pk6sVVTQ0VZReZaSFapgMc/e31+dJyJp6VLx2C0bKRpULUz1e/J/XWjcqhEHHzT+t
	vELl5gf7bNJ+86cB5/4jm0KnLdce6c7FMN5Fzn73U3NyhY6apy2OTuBaiLYFkOrRLioNYdNGKDc
	vqzF4i86h0YF8+dMcXP5Qk8QqEzo9fTvxRbrGap/L4eNB88/iF1EvCcU0MwfU01ygv0ACGsCcbP
	ixHy0TaRlFOhHjeVRFxHJiTwcrCc+q0gjGr+Pg7Vh+3EVGHdUIG4vw==
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr398041615e9.13.1798620252249;
        Wed, 30 Dec 2026 00:44:12 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:11 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:06 +0100
Subject: [PATCH v2 3/3] arm64: dts: mediatek: tungsten-smarc: add audio
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mtkaudio-v2-3-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=2445;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=II4qNQ10CZTShEp2c9dAn0HLfQQ3jlqlJj+TKsGd0n8=;
 b=2sjyw2GIvuD6oCg4OpOdPhKJ9JULpLU9PVdn6K7x/p6/cosE649R6usRzUKT0lzogLeFJ4ORF
 joCWgVR8oqLCiTLOPATmIQNSYyq1A+Ykb7bREZ86ekHVxkpf1A4ljbt
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004414_187576_B734C801 
X-CRM114-Status: GOOD (  13.34  )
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

Enable the adsp as the soundcard wouldn't probe without it.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 .../boot/dts/mediatek/mt8390-tungsten-smarc.dtsi   | 51 +++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi b/arch/arm64/boot/dts/mediatek/mt8390-tungsten-smarc.dtsi
index f2ad9265be31..dd65911c9547 100644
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
@@ -851,6 +855,51 @@ &scp_c0 {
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
+	mediatek,adsp = <&adsp>;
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


