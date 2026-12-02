Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0527606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=id1iJr0P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhWDUNJ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=; b=id1iJr0PE7mQId
	UBrMdz5Ezh1o38tacdqbMZYqwI098P/LLfm0LczSKPZYsc+dNbqGoa15WDq5I3OYmymI871MhhPl7
	NAne8yKJsTs+Fs8p+vGYarxXYNQVYbwartV3iISHTilaVhr3UTisozBZfs/WEGUpQgZWCUjwC/HzY
	SJWp0uVk+0cORF7e3rUEGIr9PRvX8SwT2iLfpOdQKiQ5zfgoVL8501A+ivac1XOWxhjTWJ56mJcNr
	kWThX+/DaJzwQxaHrNqrPW4uwtDFAKzfhVd9nT9XxZWt1iyv1K5sPDMXR8AwX83hATvcrEPkh+s+J
	lggB0NkBsPcsyqmg8hHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhId-0000000B4Xy-2Ai7;
	Wed, 02 Dec 2026 10:10:55 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIU-0000000B4SP-3i8g
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:52 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so99580665e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206245; x=1796811045; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=UhWDUNJ4+MGhLO0ls8CU7g8pkdhh5tgfsUfoyT6R283U5yMF86BnsrvVPeMKlZ3X2p
         9ZXBz0BLZ4rPv5+S4xti02mw+JTJ/CM83owO6Gv87Jex2wyStD5OliAP0pdBfATDvoGg
         Tt9xSCGxPDk1+Im02iaNExK+CNyIjsKL3zvUjjbKhu/RbdL+HCb5OgpK/ATlkIVfbii1
         7xlZdUhUO9VFvIuMvBPqVPFtpZHk6+xEx3RTlhLZHUIXpPFaoVqVQ+ZVxAYnWLq7g+40
         1FiIpruAOv5V8J81H6j6PAddY++7vMoCShgYI9BVIOZgbb7cb6Lvf44dL7LkbzSP4QgY
         IAmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206245; x=1796811045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyKRH/Wlck9aJwsEtwsvlEooASCStzVymjlED3jQWl4=;
        b=pQ/C36SQRsiX9L+lKnD11BX2EIY7JD8rbb+16t09hCtwe8uyGcaoeUg+iLooMnEpbc
         ED0OWB4fjyIqDAiAWt+91FCAhBOZa5IH8RKQhnOA/b0LZMHZdOh77AWQWwbAqfmRLO/r
         uvN856if7ebXS+OtSOgrUvzGdF6YimIr5t9Gqdg4d4YFJtrwpnUrAxq88QL5UPbUjg/5
         zYQwdbPvxcZ/reoRG4Qr7elUD3Mjpiz2zc8h6HyFlMS/+I8UPMQLzZlW02j4YU8pq4X1
         0GvMBWUbgfpOM2/rCYL6U+8BRkswNByMNwvuYu44h0wn01nlrjRugon2GURZ1lwAnXSj
         pZpQ==
X-Forwarded-Encrypted: i=1; AL+hErFks05dYu3bp7kpnQ1694J+MeS91WRCNLKnOqu5W1XvJ4Mc4Z0VGnqzoQ9cFyBFyu6KYpwVT93OH8jxIEl3CznM@lists.infradead.org
X-Gm-Message-State: APuU4Z8804z4VTTEeMhvPCXp4DFs/qaK0bmwRNUuIdrQhGNr/NfZ+FNe
	8ZYp9wtKewP4CX+KnudAlvMF20vHA5qlUVgqafeZyJw4yPFPey/njFe+
X-Gm-Gg: AZFdTZdjK6/2/Sh4epIaNRFT1dCijT5v/AUuEokSCrFaI5Maab86rrUqrF84iapCSSz
	ka1BhMSF22yjz0u7by9wi56mnkdxKnxVrZ8SCjuN9wg2wi2XZlEwHMgzAfMDb/CrDvMi5yTgz/J
	qHu+ui8L0EihAStp7uiZe8n5+o/q1jSJXi220EkJSh3AkDqfZlfvq3zPopocuKYwbFWcxManqY8
	ye8gfVd4vgCBo3E8kg/xYogndXnpMi9dxLNL+A3mUVSxvVwiX+eBpAwwL3VjbPGJG0IBBmivoWi
	wRrhvtJ9NjlAjDgIVPYDJzAlydTJs2n5fY8n+a+kH3YfjgxXnAS6tZHoPxRQzYHzAvCLTrfM9mR
	o0bG0oF4MbVaoUrCOqJhaP/M7qJC5gBYagN0nO/8HIUFf4Y4FBToaFFZu1SnlwPpRazPvmqHdoF
	BuzwQcT4RmoJaowInKUBz3c2GHPfo2Vg2BtD5Md8KQ8QwRSPSHI0qM9S5/A4jKNgiqapRqRFDOT
	ekARX2vGxKGD8paMuYzsR0ngfEwPJ8x6FFjvRbioTx65g+VdHbunlaLCvtM+1SeLqDcSHnX6Odp
	ZINJ8SBK1Eg1yPV8S/y95KzdJsuDn4V59VxY7d46vBE5pw==
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr726583725e9.11.1796206244892;
        Wed, 02 Dec 2026 02:10:44 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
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
Subject: [PATCH v15 22/35] arm64: dts: amlogic: a1: add crypto node
Date: Wed,  2 Dec 2026 11:10:23 +0100
Message-ID: <20261202101036.116145-2-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021050_484958_D9B043D7 
X-CRM114-Status: GOOD (  11.08  )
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

This patch adds a crypto node declaration. With the
Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
index 6f6a6145cba1..396260b7b398 100644
--- a/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-a1.dtsi
@@ -686,6 +686,14 @@ sd_emmc: mmc@10000 {
 				assigned-clocks = <&clkc_periphs CLKID_SD_EMMC>;
 				assigned-clock-rates = <24000000>;
 			};
+
+			crypto: crypto@6000 {
+				compatible = "amlogic,a1-crypto";
+				reg = <0x0 0x6000 0x0 0x48>;
+				interrupts = <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+				power-domains = <&pwrc PWRC_DMA_ID>;
+			};
 		};
 
 		usb: usb@fe004400 {
@@ -767,4 +775,10 @@ xtal: xtal-clk {
 		clock-output-names = "xtal";
 		#clock-cells = <0>;
 	};
+
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <64000000>;
+	};
 };
-- 
2.47.3


