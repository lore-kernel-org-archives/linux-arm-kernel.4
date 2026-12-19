Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5111606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 20:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aU+sR5As;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8ZeihXE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=; b=aU+sR5AsaewD1y
	gw1kdjh9lqSYsBJ5Ha+WU7nL+CkyXqijx85nnG1Ftq0sxFM3ZpUOXiogDNkFI/Amwb2YpNX6dSmXl
	76yWkP/UEx/lNLbDHyK4Tfw/VQiYGiUHs70X4+RLdz1EfNtHdq4VNn7aPlxre1ZjnfRYfxFgSHQXS
	MKogH3qUbMlI5nfMmJ3faxwXlfRiLfcImHLojiTYq6LspYDjIgNdo56YySOgxig25fqTNbwDGhOxH
	igxELO4/2usWVtxbZy/+/nw5D3jSEZGyBATJaoqVk8rVPIKc9mPiWNSRNj8MGpUHC55ZezFA++OjM
	xYxkPI8ffECEjMvu1LMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16q-00000005Jbo-0FQY;
	Sat, 19 Dec 2026 20:32:52 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16h-00000005JXi-3lwN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 20:32:45 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-492690dd5daso2336684f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 12:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712362; x=1798317162; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=V8ZeihXEEw4tiAAJWDig4dFFZ6RKRiIbxOjZ6ZZHuV2wz3TQq6Y92OwQR40BsYAczT
         sjrlP36SR7ZRW3BPhVf2VYT2/xK9rWkib5/Lc5WqOijveIFmqE1UYnksJrmYCnHTHD/T
         ZGcZqveYxBZLhEZwbEXm+YlCKmiy8p/PyGSoKEWhNzrsbW3URiejWDg5rz4igw2T3QI7
         rxAZgHFquXArj3Q0t9n8AZp0dYoxOdwIzOKD7e8aXuA/hiSG6gt99Y3+VjL1MVjHFKEf
         qGcB6Ex9VdJUktHzBjewYTcH+FEWlY+b0RTU7nXa5qxAFec9owv6uGF+D6ALLE4WULOM
         8hVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712362; x=1798317162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=pmAyfvkVhUrfly6D0Q2b6OZ+GxSg3uESk4lierTDvkcPt2hHmNY7/EP1yIb/d0cF0g
         rXdFttd6vt0y7pwhNXUlJInStYvE8sZ/KZfCT8q4mevn0CEzx9T5jpf88J/v5wWrYTtY
         iCjLCzHTqDeS18XzojfcRDe/VaC12e6vy35YZCK4neTLiAm13Vl+WFmWUUwsrOIo1oNe
         am9nVaXBWgK8neusVc9BF4wRWQHtSN6q1MzIliPSYrGpU9wMh+l3sHfXQd7K0GVfOqPh
         ZvNE6bgGmQY03tevjEkGoHJ830R2ElbQO8V6xA1XZbHjWoHmWynT79Yb46ZlzQs/eXrL
         2m/A==
X-Forwarded-Encrypted: i=1; AL+hErGCHgp90CoNeJPnh7w9LphpUIIglZjvN/8mjOvwaWKsJlIbv7CA+b3KjCowYdFhA4o61hiJHthQkTbkQ2xdqFd+@lists.infradead.org
X-Gm-Message-State: AB4q+uHOFzQ8ZxJjPpOSI08wqy+Vx36Znc24VeY20bLu+2eoSyao7wz2
	cN+2nOck8wZzUJ4Uk8g5ftjWYCXABBtTjb9BafhxVN90HdfBvZovXKxqT7HUXRus
X-Gm-Gg: AZFdTZd6I4mRVxk1cmsaZH6hnbgIRIFDKV7LlJES1W91ba3HYNxJyk9IRTfnksEHSz2
	1XAe2RVNpXWW+jFfmwYd9uF2EGxrIuVfziqqR/DBvWX8taVM7KT5AQpx31EpAcJwEQgrwKHr35F
	tVDtOwzKHe3sPb4Dj2SyKYVrF2Y9Gqy/68tU5n6nsnloIOm70q1GpGRYiwtjEP3PD5k5b+Oi3y8
	/W2ppjIJ0k+lopp/AHkPBT7nH0RElSaWHNT3E/sSIXIUPm7Dbk4gp59yZD6IGzyK0PDS4tI2bOn
	f42xb+Zyvd84fIPO65A6st5+AwE3KJrp8up1keKt7kJLCg8aQ2AQjlLlgGvI9cYqBD/5JDePUIe
	VFQpV/EPX9wFr3+0SBhDBtE12p0HpEoaRRrKNLkPhTeNT2+l/IFIeKq9S7pyBeN46CmevyC/eGv
	9g6Jj5Wa51BNfAcAgqoj8veYS5ICPS+/zxc044uiiHgqeEE0hX2K384cXdcGez8XI3n7yZqS+td
	SzMeAiCsuJkD0ets+MftfGjzo1FRNRHvWZSlmLc9DHKxVdHnDfbl/upDc2IZzNZM/BeC10lFGV3
	KxFBcyb/5Dh4NdoBMP0NrtPrKc3fI5d8Oq5hl7LehtMB0fWDdP+IeU7qbLqahP4rZ0h8LrMomsS
	/v8zACcNt1OP38VDKa49VNve0Am0ebL4ZCuo++O9LJx40ZeWJ7JB2AWcEIYt5MPPg
X-Received: by 2002:a05:600c:3f0d:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdb254e0c3mr42628115e9.13.1797712361985;
        Sat, 19 Dec 2026 12:32:41 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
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
Subject: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable audio
Date: Sat, 19 Dec 2026 21:32:08 +0100
Message-ID: <20261219203215.343285-6-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_123244_005658_CBB7555E 
X-CRM114-Status: GOOD (  14.31  )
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

The core module supplies the codec AVCC from ALDO1 and CPVIN from ELDO1.

The carrier board has a headphone jack on HPOUTL/HPOUTR with the headset
microphone on MIC2 biased by HBIAS, an onboard microphone on MIC1 biased
by MBIAS, and an LPA4890 speaker amplifier driven by the line output.
The amplifier sums LINEOUTLP and LINEOUTLN at its inverting input, so
the line output must stay single-ended. Route both amplifier channels,
as unrouted pins would keep the amplifier enabled while idle.

In single-ended mode the line out volume and mute controls act on
LINEOUTLP only, while LINEOUTLN keeps carrying the unattenuated,
inverted signal. With both pins summed, the line out volume works
backwards, so the speaker volume has to be set with the DAC volume,
keeping the line output muted.

Give the sound card the board name. Jack detection through HP-DET is not
yet supported by the driver.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sun50i-a133-helperboard-core.dtsi         |  5 +++
 .../dts/allwinner/sun50i-a133-helperboard.dts | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
index 545972d2324a9..240a33775d331 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
@@ -19,6 +19,11 @@ aliases {
 	};
 };
 
+&codec {
+	avcc-supply = <&reg_aldo1>;
+	cpvin-supply = <&reg_eldo1>;
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc2>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
index 694c0cacf9064..d93dcb408f4ca 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
@@ -26,6 +26,13 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	speaker_amp: audio-amplifier {
+		compatible = "simple-audio-amplifier";
+		enable-gpios = <&pio 1 7 GPIO_ACTIVE_HIGH>;	/* PB7 */
+		VCC-supply = <&reg_vdd5v>;
+		sound-name-prefix = "Speaker Amp";
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -50,6 +57,10 @@ &ehci1 {
 	status = "okay";
 };
 
+&codec {
+	status = "okay";
+};
+
 &emac0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rgmii0_pins>;
@@ -127,6 +138,26 @@ &rgmii0_pins {
 	drive-strength = <30>;
 };
 
+&sound {
+	simple-audio-card,name = "HelperBoard A133";
+	simple-audio-card,aux-devs = <&speaker_amp>;
+	simple-audio-card,widgets = "Headphone", "Headphone Jack",
+				    "Microphone", "Headset Microphone",
+				    "Microphone", "Internal Microphone",
+				    "Speaker", "Internal Speaker";
+	simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+				    "Headphone Jack", "HPOUTR",
+				    "Speaker Amp INL", "LINEOUT",
+				    "Speaker Amp INR", "LINEOUT",
+				    "Internal Speaker", "Speaker Amp OUTL",
+				    "Internal Speaker", "Speaker Amp OUTR",
+				    "Internal Microphone", "MBIAS",
+				    "MIC1", "Internal Microphone",
+				    "Headset Microphone", "HBIAS",
+				    "MIC2", "Headset Microphone";
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.56.1


