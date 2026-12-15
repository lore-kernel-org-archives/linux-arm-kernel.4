Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752B6606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRMLe1ln
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zUW+yQx4+Z93WpgTA4WelE9EjCnf0/xUaw+0esBVAII=; b=eRMLe1lnSvqe4y
	+Loz4EjlrtYf00z7gOgB//S7QmBCKKxpK9XlYrNH8+odTor7YM/Q89bO6bB3x47fSAvVZhDJGTpP7
	DomtJe3HPl22HFZTU78HEo5lmavXXuzXA7JoyzvFIWuhFQlwympyTGyuGTCk5qMY4HkdAipNqzHIQ
	sTllkgfLzXfTba0csTOZFttUKIdgODZTkJDIMjQwxs06mUBacnLHr3CfpfSRTHonVqOr0KT5g/dCi
	bKCGaXRlPtTHhPx0KzEYX8iGDq2dXuWam/XWav686lB0B3uhPlpkwc6G5w5svg2jiwF+L3kvCEgJD
	ziLQZitfrLzQEsUgJfYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCT-0000000BjPQ-1Znf;
	Tue, 15 Dec 2026 22:40:49 +0000
Received: from mail-wr1-f41.google.com ([209.85.221.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCJ-0000000BjIE-3oi6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:42 +0000
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so320988f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:40:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374438; x=1797979238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUW+yQx4+Z93WpgTA4WelE9EjCnf0/xUaw+0esBVAII=;
        b=lCdMu2W3nMtBIDmGnEwADS/bdHHqei/j21BjicLS8qeWCUOikMJcwI3h1oTTXyuPjj
         n8geQDSE2ueQBtpymafIoi/bBqOIUdfBM0R6CJz3goTinj9iC17JGgNb9tiGV9mXkYBB
         2VvP4iYaQiXKoTn5wa1Svs5cIK8+f5WlIPdpo9hDTTNcAyL+VF78ONOpIoIbGLKwPKQx
         6OywWnGbA7uF1EzypgfAAe+5USTRLTUAiLHn5E/evhN+DgwwduoZ4lon0mmLFtMstcZY
         eSAYUDyGbLNK8yfDEkwmNAx/byQZdbUZpWlUEC4aPgnqaL0ig/db7njv/xbz/BrcrtUw
         Gh9Q==
X-Forwarded-Encrypted: i=1; AL+hErG7MfXIZs1EqoD5RugfYu1NPGI+pSeeW9FEH8vMHgz3xBGiW5EgzhUwdBzhIktN+1p5I+EW4eOzf1bkMYZR2YtU@lists.infradead.org
X-Gm-Message-State: AB4q+uGy7YFxXgiGNIpWF9GMVL4E2wwH9UwdTm3V4AKt1fliFkoldSYT
	7Hp7kncycmcnPvQrHTGQVfIwh2sUD7OGtodR2/R03mP4bXfuhfIevEiE
X-Gm-Gg: AZFdTZd0NTDjnE+tpTacjBKAzwbtpYV+AvxFa6koMkBMxHehrKI72yZJUsgi5cE+xR8
	/dAff0QHWvKMh788LgEsbqx8FMnMnYbSO7+ePxnG7GCVzhZQSr613THFa1P1KfgsIQWLvtxlbUD
	TDQFxdA4jmTFIuqAXFhicnAmo8EgU8BUClDdjtUT2Zt4pmN+LTkDgA5bXg9Qvmt1IJhrG2+TKGp
	IhhJi74au/2WHFlvjIXoYKSanRVzpTRZFuFdUuT0Io1PWGF+6zyhPi4Tz8vp2jI2XPw6T73pZwv
	UmKlpofBTntjJ7cCEDfS2HYIBZgRKFK6DyOIOPNu/C4xqs2q2pNWZGjABr/n1JlLDDKKTEaFwMB
	8Q0sJczNq6ftBUe6zzSKRmrdXKOtUm2nBIC8ny5PfOjW2ZAr6ITXill2Po7pBEKEMiXs6WkYyM1
	gYjMxJ4lMAkKCEhxRKirFlQpze/DtZCWqOcRM88fX5JWn7KKTVs9mfvoYk+1cLCXVz7IC16AcJD
	T6mMrwnAeli8Nm8cJsDMnmJj7UoibQIFBnPoh8KOuC/A0QtM97XZB2mfcakyRax0sHFB56od6b+
	FyIvOVDkWaJTiqFEjz1dneKf5QxrYuo2eSO5Nus2kGKZ7cSMLCV8RtPyhX248pHIFyWYvHmUtvq
	g/ed/RA1jFPgJEKjCkQX5lLUZ
X-Received: by 2002:a05:6000:41d3:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4ea801f2845mr566282f8f.57.1797374437927;
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 1/5] arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
Date: Tue, 15 Dec 2026 22:40:27 +0000
Message-ID: <20261215224031.292008-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144039_967321_D8B12611 
X-CRM114-Status: GOOD (  12.58  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The eMMC reset pin is wired to GPIOB_9 through a 0 ohm resistor, but
the device tree does not mention it, so Linux never resets the chip. It
takes the card in whatever state the bootloader or the previous kernel
left it in, which is what a warm reboot or a crashed kernel hands over.

Every other Amlogic board with an eMMC describes this line through
mmc-pwrseq-emmc, which pulses it before the card is initialised. Do the
same here.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..124692c6914c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -53,6 +53,11 @@ dc_in: regulator-dc-in {
 		regulator-always-on;
 	};
 
+	emmc_pwrseq: emmc-pwrseq {
+		compatible = "mmc-pwrseq-emmc";
+		reset-gpios = <&gpio GPIOB_9 GPIO_ACTIVE_LOW>;
+	};
+
 	pwm-leds {
 		compatible = "pwm-leds";
 
@@ -463,6 +468,7 @@ &sd_emmc_c {
 	no-sdio;
 	no-sd;
 
+	mmc-pwrseq = <&emmc_pwrseq>;
 	power-domains = <&pwrc PWRC_T7_EMMC_ID>;
 
 	vmmc-supply = <&vddio_3v3>;
-- 
2.56.1


