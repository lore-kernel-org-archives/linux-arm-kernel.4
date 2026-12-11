Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AADB606A695
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VT84rXcm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTL1dPfE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=; b=VT84rXcm0yiQV7
	yXCfp6TofyLmhsoISk1VCC3BV/JqYjfHg1hK5wngTDQ7PpXHT2q7DwXprmCfXcNuH52qM7FQw1uVT
	0H7a7i9W8cJT3y9DWSHtqZtMgt4b2/P89liuSkukEwOaD6MQnMNDo9w40Ecq3M8jAIb4sW7DAnKA4
	Bp2aUkS7zCXcDuPngviAZ6VrpZPQcITy4eU/i9gqlo1lgfzFL9NggBBwVIHV//j8aJn11ccEOTyAk
	Xpm72CNPrkuGWZd4vnEvjhsuCH/kdMfjVCSG5ug+xpHF7Zkl7d6G6Z3HQI4eAW2fGmMa7OByNvrAB
	hMMRA4i+5jK25PJHAoqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19A-00000000tYk-1zjU;
	Fri, 11 Dec 2026 13:58:52 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc197-00000000tVU-1Vfc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:50 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc20334795so8506595e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997528; x=1797602328; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=tTL1dPfErsA6fNudtcXW4sxUEvp9SH2c6TqFqggmHR/Pa1FJCQ2Rl3BVoZQDz3nUAa
         paf798tEKaSalVYMwBc4LM9dRh1zSaGoykR7E99szlGs7rLBRar9UjSS2AAuO8jCqYmC
         oNKKfvOx860owqbqymsfwBNj7Q+G0/XfMwVp5pBcHEHPW+aNFqHMRVCT8gOzweABoEq9
         WcqOLWF8uwvT/906IYQrInSuAiaJo1TSJZA9EU5ketMWYAa1qUeBWbrs3YH/FxaOcd0y
         Zw5kK+77Iiy81R1t8PPZGvSY28hMdth5GClZyndDKPdG2qswcrnHvNpFgig9Kj7qK984
         Ylig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997528; x=1797602328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsmtBKeSqBP925SKgMHdxnNOCeCbZZBCm0Oy9kJAc08=;
        b=nvyiF+aoMXdYGPIF2kU54FKUXpEWW3BWUazcGhNd7vIZBQRMeIAUIsTZGbBqscrmWW
         pwFN1CNPfi5x+8OhWDsKIzDl4oRAd6reB6/gpXKP0vlzmoy+6qvP7eQGmcgUgnjvXgqa
         3yJ7Q0cPjr3yIYj1WMnFQFg9C22Iy8Tc5yS+zA+y0GYC1fsskMONqwTUBxWfBUToe+8t
         NHDDzTOV8iz398dwIrGcqTucXIpw3YXTuWlOxXlPKVvxMFibKSOeczvXZ9LmXDEJcNHw
         rkmkqu4TuouTv4CZbpfXeGTBuB9ubXF2RYyWPQ9kCT1MGStkwOzayYNSEZnP+lEWtwCK
         6fzQ==
X-Forwarded-Encrypted: i=1; AL+hErGqMurNYRbUAp3YnpHEylD6LEbincaDQhAj+Y65ANHa6Rf9naRGqHyhWpurfiriGwiQ2ki/WdzULt8H6Qome8I3@lists.infradead.org
X-Gm-Message-State: APuU4Z+OYRXpabk/b46i8dehpP5/myXJ9SItAk3EpXf9ecM8HL4elmdX
	vkfc/65bUb8epiWiCrzuGkYwod33QdjW6QfDb1bRTyVJBN5SH2NvXnou
X-Gm-Gg: AZFdTZfdwzf+EkFRnosOd08DBay6vg3Za+CwhqpD0Fz8RBiVXL0GhNvaZjORpsCEcyB
	76dTwNl7egNE+3nqL3bpRzYVvXD7yS6qt+agEcbLWHqOytZPLu/tnkQQQgP1pTz9S1Y573E3W5V
	/XteBlgUNPoqmFMdzW6WaHC3/r7i1mCAammaRVzvEdD1DoO0ktezdYZg7ySwYpPbPkxL3+d0LT7
	fd2M34P9Lm2Iu22Us66KtYUld0mmBSmvvM9rASCTx7Xz8l9gr4Jg8Hkthu41YPBBl/RYPDH5hHC
	HUuf1obg1kTFoC4UpjGZy/RCSoVBTYrGWF33dj3D11lWcGfuz4WcT6ajcvTrayj4z83JmiJj0j2
	ClaabTkJlcpmDsbMyMWJI1lagDal3zzQ7nyeMubfdZbgw0SZDyAViQVj0Mnie8t4k79pzmPpyoT
	wBNXtLSfBePnXhwL00omQIvCbCmf8jE5kGKOfcdwNoWFuCnlDzcRCQ9XDTxc4M6UlLU4fIxp5Vj
	MRwkZSCRTRVzRmTfiao9EOWBzQxJIlvELXYyPS7kZ7SLK0sdXRW0A7mpNPa0qeyb/IZ3WANCn+q
	OokNSUgE61tcP67/7poseB/ipSW+kHYKNA0//jNZxy4kSc4fJtU=
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr50061575e9.31.1796997527756;
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:47 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 4/9] ARM: dts: sigmastar: breadbee: Switch from "activity" led trigger to "cpu"
Date: Fri, 11 Dec 2026 14:58:32 +0100
Message-ID: <20261211135837.1216279-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055849_443957_7009A05C 
X-CRM114-Status: GOOD (  15.33  )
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

From: Daniel Palmer <daniel@0x0f.com>

The activity trigger exists but is not documented in the LED binding.
A patch was sent to document it but wasn't accepted.

The intention of the LED is to show if the system is busy or not
so the cpu trigger is good enough so switch to that to clean up
the warning.

Link: https://lore.kernel.org/all/20210923065500.2284347-4-daniel@0x0f.com/
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 71da10d9228f7..0f03f471a344c 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -35,7 +35,7 @@ leds {
 		compatible = "gpio-leds";
 		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "activity";
+			linux,default-trigger = "cpu";
 		};
 		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
-- 
2.53.0


