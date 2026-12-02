Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B03D606A6A5
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hvKudX5k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk/GI7JE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=; b=hvKudX5kS9U2b/
	XSVW4dNw8jhAEjRT9kdK1bKQLjcW7zdUUY2fKI60TyESSZZOpKSTNoJb1+NZQeWHoVFeq8xj79Cch
	yA1tLlPL0EllNZGT3uhylTkY13fT+8+j4RGFsX0e1xe/zmy29184h3dUtwCNTSAg+H3V4J2o7ht/j
	NUfZRwbDjEZ9DWugHJRlyLa1mnkj+A1wW+nt1kSxbPKdAO/ZBQCNvG9qF3cCWuClxpXxiSWBt823D
	sP5ug2xiSGLKKIHcQ1Wn/VzGNxGP5DTYM8l2gZmOS78BzNwcgaELnVd7622nrjlRPIWtCHHeikFiw
	FkL3CqaPNgL/Wb6BmdbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIb-0000000B4Vv-1wgM;
	Wed, 02 Dec 2026 10:10:53 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIT-0000000B4Rk-12LK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:52 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18738715e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206243; x=1796811043; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=Sk/GI7JEN7Jw3y17u4nAubficqLNhkxTl38xVIZjPnIpvLC/qpMfCutTk7d2+a0cAh
         mo+2AzSwTjMoFi70jY8giQ28JozwUHRZaR3HIhpyRbNlI2T1oJK8IWz0LPB+DvA6nvou
         j1RJJU3hKesjizQKKRUU3aS0wDA+I32/MYoJkXjP98+/L8Lr335ojeLYKFn23X25INjq
         xyxBeuImXzjPEzvuz9P8fUES8xAmUbvV8NaS5/H+Fm+vffVoJ8coxRJM1iZhhmQNW8Lo
         My2O8s8Ou6iijqLFArSWMvIG7oIdoc6pVV6nr5y/F3L3GIHPYOkqtFKgyAqNkO6+x5hF
         EfGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206243; x=1796811043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=iwR+F4Yn9exD5G2r/8pyG9KaisEW/RnS1MN+32K7qwRZAPA3bqxL0LrhGU1NcoUQB8
         RCT0Q7XDJY/xvlWihZHMoykjSuAfw2CEDzL2XoDb2SueH253MjH9/midv6I2N/9p8l2O
         UX+BgeyEt2Q6wlnqJTbjUB7VWcjz8AYaaG1PoK2EJ6EB3Vd8AV4Bl9mGeDhLpQ2ncaQA
         +WCIowKHDhBLaZpstBFDkF/y0xj7CYwh4WqwmZQW5RjCeHycBNrQnBhUR8QcJ+d9nIcU
         K0qv1wh0cQyi17szzyWFfx6HiF3X77rJqwbD+TUIQFqUmtwu6G4tcPb4cECgjjiwmdie
         lHRA==
X-Forwarded-Encrypted: i=1; AL+hErHGoOpnDL8oeJu1BMQHFAxdSI/+BP5f3wJf2AsJ0UCKL7IasE8ZG+h0jORRwqv2UGriKtmM72/kbXhULsLAsZdC@lists.infradead.org
X-Gm-Message-State: APuU4Z96aUM0QTCfwiekfA6SeHfiCQNWq5sHirLnqn7jFNiKRN+ZAJOM
	oZ11kGleZnCtAVnkNtc92EYKTXbwsB3gl1Z8FqH0eyeNuwBhZ7lSdj+m
X-Gm-Gg: AZFdTZefOJsPayg/LFiglECkyKvBeyZeXuNyHezrhyNdRRastDPpkYp0oYPLcF5ZGTY
	HzuXoSqVujVSBd+Iwu9Axd8kWISZH8PIdkvTznz/TQuogjHfyjnKgSjjwn5Von0OwUvo3g0Vu8g
	28Hg3W6sZyA8QOCCHfWFPUK4lRG0iSu/JCePw90ZDlMT+W8zD1F++DCn4zkMcTO624ImUXL0VOr
	4FGUd1fK6X0xUkGdF1gLKWHujao7OwjjnUagrsIOMudSlMhjPlS3VBvH8tCTX/F0hmmV6/8zMwC
	jZ6O3nfFHBaWp4z02U+URIf9WjSOsSsmYuVQRiKmMOXM6ebnv/1In1IrJliNQ0bufatjwfKnBhO
	ZyDJ1nBJP/QcK1lT5TcXh9q/kY0e/9iwWhnUxPo1ocywuiAdX5nzif4KPfqPBJDhZ5pbXkwAhvb
	Y1X/SU9NuR/DYC49CzrkdULbqBkOPgZ7v5YsaENcPJ4NZdToIlZOXnUbu8mvxgGhkp/zqCAIYPV
	PmACcxRk+0ZD0jjNaXCExG4xLME6ibyzr1QDx1MZowttQd4xTO5LRkJ7okxjIQuCyHo26RE8soD
	gXveu5IjPkbLx1OGpscyyg40sKA1SKWXKOHjFTD4pwL/H2Ekw8OogKC03l9odBf7g9k=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr726701655e9.9.1796206243116;
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:41 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 21/35] arm64: dts: amlogic: gxl: correct crypto node definition
Date: Wed,  2 Dec 2026 11:10:22 +0100
Message-ID: <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021050_257911_65547255 
X-CRM114-Status: GOOD (  12.05  )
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard weired to clk81 (CLKID_CLK81). And remove clock-names
field: according to the new dt-binding, it is no longer required.

Also, GXL crypto IP isn't to seconnd interrput line. So we must
remove it from dt-bindings.

Fixes: c4a0457eb858 ("ARM64: dts: amlogic: adds crypto hardware node")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5d0bffda8f19 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -68,10 +68,8 @@ acodec: audio-controller@c8832000 {
 		crypto: crypto@c883e000 {
 			compatible = "amlogic,gxl-crypto";
 			reg = <0x0 0xc883e000 0x0 0x36>;
-			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>,
-				     <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-			clocks = <&clkc CLKID_BLKMV>;
-			clock-names = "blkmv";
+			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
 			status = "okay";
 		};
 	};
-- 
2.47.3


