Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9AC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XtwhGJfY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZP0CHSZ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=; b=XtwhGJfYgEM30s
	1hOzNnLyBIpv1Q6Ginn4MxY2MYud4bxSxIRfV+fU2GMSYYAikpSOEmVrDMu5yGFCuXUjGMwjvyhGP
	+8LkHxZCstDuY8/qRV35Wg7pzIeS12tCOK7pF0VGl3FiBVQb6qSONZQL6GTLRRKkv8RgMn7xxDmJ7
	B/7gD+JOW6WapkDu0I5MOhV734JNB3x1wKPyhaEZ70OFpYzxL5aP7rAZlwFPLholeGTu/IEWekraW
	KizWR774rt/peZ4h9r0gdRbDlAWzBmEJ2rVQquys+k+6GmjkC3qupb3gsNOvjqaJX4FpHNFqnIF8U
	z47scmiwb8XXUBQdTxAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5m-0000000FkMm-3RDf;
	Thu, 10 Dec 2026 15:29:58 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5k-0000000FkK0-2J3X
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:29:57 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16279925e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916595; x=1797521395; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=ZP0CHSZ2HPqw/xeuixeef7w6y1bK/1hapB3pmijf0V/WP6T5X9IuLWZUqBiBSc1QHb
         a4D8S8jON/k1KD2mRjAL2RWBVuOTLgGXXCTeMAcq9Y//+GMrrVu4p4bZilyUfBXb4Yj5
         txMSIefdpD5ksD+26DsYmcd6GDzuoMI3+wHlnMd3+xZ9lch1as3lCQKaUD2qPpfAVOVF
         HUbqCEk/RQs9Je2qt7Sy2C/GAGT89nx1UhjDxsQ/5mLZWReZZAQTEfP0KBPObnGJgC+F
         rYfkE51zUB26toJTv2UAGoKoMc5sQinBBnicwGzTbuS0TtmZUDpoYUhO2hrS1AAgr+hW
         bECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916595; x=1797521395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=bQ6Tijd2KyEEEvp3lDeu6ikERow+hLjZg+n/ZPawPvxPgqT5F+ZJay+tqLzjAALIIJ
         En1G2MHhKJGm7xr8W/y32WQLYezwS82j3c+4RVQGHSq65oBXj1dT3HCUI6vfd7inhg5z
         0AF0/1Sg/tF4d+Rw2MNapev+B7fCrL4yZ4FspGVrUjg1iXhbX07g8W7wOIT0I2QX+Oud
         9ZXD/oPG6cK/HCgXB0XikuhUcp8Es/tk4Ncq/gVE+CG6zVGgVo274K0LZD7p/z0RoyzC
         0HZ3EjTl6h0eno8tYQoAqx0ULpUFEh4H2MjlMqASNM4+MBSBp7FPxGS+iOw9kr2J13Ei
         KNGQ==
X-Forwarded-Encrypted: i=1; AL+hErHGo+6tZ7QjTkNJiCOVLb3t9jJeXROUUKWK/+8Q+/VbO5+X6HIp1FVoeOkjEJIIlRHYcv4av8LmGEsYWd0Io5MO@lists.infradead.org
X-Gm-Message-State: APuU4Z80qG2N7xxSwn5j/54ONMdzKVYaoCG6IOOI6ztvSP7tyCcujxGu
	k8LmnlSaO+9AjKD6nmsK9cwnYCNz22ck9NCoagBolDARFRfSUy0zHthZ
X-Gm-Gg: AZFdTZdFKifSRzxi8ku1/ZAu9bRTuxI5R4QAG60W5HZtBTVg7B9WdaPZsWM/1tLqhxx
	k9MLe6F6F8lAzDIHzLePs1O4mWp/WpQkhcu80ItLdHmUonyce/Aqk0oEoruXBm9bzzJPt2H4j+O
	K3iRdJmAvixcCcyBBMCC9bxBI/X3WZZtcwUXm3VJvYJMLT+rFbU/7OEhmnAk2cZIvwZY+NlytXc
	bJ4vDJiTeNrSh8a8Pq70gLsHp+FimywlGpLqS5kZ5DIUiyGjQwmj39AqTEVSMATz+5lbEiYZ2/D
	3/j5pSsclE6Kresg04FGcBGMvnZXTspOEFWbq3/uz6y6/ys6L9eynaHXITXlfw4k/Y/rTMGk29M
	e6vvKQqWGrGFq+Qoe9IDTDxe94ad7X6gxPld4LiPjT6uu7EQJhU/56aPNUQwAyH923iRIPvSG6l
	xENZFsL+MalJQyQISLs2YvRWtBl/smevrd0/ORDMJmPRuVi1lDVhzWbA8ELtp5aS1F78HTpR+Ij
	Z0UPIJRQgOEGd7WNgVrBUD0qxAyUaJl77cjSkDKqZqE5SP5N9nFmf6yydKKCyflfaeLw4xfI9gS
	ThnIna4tnx9QpOzhh3t39bbM0imz1NpzPBgX1FsKdXqtfumS07MSVA==
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr120446075e9.26.1796916594904;
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 15:29:26 +0000
Message-ID: <20261210152926.355111-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072956_662593_835FB8A5 
X-CRM114-Status: GOOD (  10.07  )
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1


