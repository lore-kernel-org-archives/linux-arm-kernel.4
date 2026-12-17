Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BFA606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+E0jf7D;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EPA86tcg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=; b=v+E0jf7DfMCbAA
	kUyOkQPPOOIrxisn5SXRGH93iWjW/l8tY691HdchZOGFyRnKeMsJUDofSKNEaPCNw9VsExv86Wfxu
	kVD3eTcfKhcBQA7zeoLaWKkC4CeCOjymujqKn509KfWaLjOFJzrbqERN+YYJlhilH5QprmacqiyX4
	xCLOzPkZgp5MD9dBoFroGf2TRptcMljQroNmvMJIYi8Yzms7RdeqJujrzDmq0jQecdtJiuQAUvdRa
	FBWgQ1zdoDF8H6NaE2gyKgtPw4HSolq+l2TAIS00bUW4QX4f76J3aiGhJHeW8Lq76xI7PxGW50hHi
	s7GmZ0hugcm+aMRJ/S/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe976-0000000GTfx-0ZfF;
	Thu, 17 Dec 2026 10:53:32 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96q-0000000GTVw-1cZv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:53:18 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a42b34e930so460290f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=EPA86tcgD6RVSXMVWquJ7Nvp/WK4xw2d25cVcUadDOOtAlOblbm/Y953Tw4Mv1jGwK
         vq+teHU4QmBoWnVW8yO9Oouxa5UygxJjeP+r92LvI4mUFjpVFMlCiG4azlwm1BMqZ9TA
         59BKwq67MOmLOAizoBVZm/xmfVoZGeH9FDjKuN7XH8LPIpR541tQPr1e0SzYwI9phyX4
         m8nAavNcP+CnreYhYQBFzStpken6I0YGMHoyp86acyZU33rsGIGat2jJI1af+EO1CtqM
         KnRcQA/od3aJM34ONIr1TSXiDnN+QRG2ByOtizOt9CQwehdBcCEgQ2AAduFihVga2/dZ
         9CXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=Ut0TD5pB1v2xlEG67yQLcK2z3MvTG6/fRtzYzCgZatNATOPdA9J56rYTpwWBGAE/Ju
         hF6gb1wZl+7wJITo5tZ97pjqocy5MRdmlTDy8LvjKTVhm8+x39gqhrrrCm1I9wqydmao
         LKD8daX56eAGATvT7hvf3aG3asHdZagrB+euRr0tslzWJhDVRA43V5CyOclpqlJmwS0N
         aDrF1Vx14EFELHPaEtDCJ6nsJk8/P676YeQ560Qb2vB/DPrWInO81P7zOatvngfXqz0h
         /3g61XoTZzR6t2wtlRFM9hMjFBeEyuN0Xyw7RCC5EnwQexivWDgf0FKaOZuLYeytMeo6
         YDSg==
X-Forwarded-Encrypted: i=1; AL+hErEs0kc9enfozsmoSWr3S1+nCjmWPhHZKG5IcqWTwlyqmdVIFjbiReMdgnh0SiZ/MbG7nCTtPw0QiKNgCVg/gYUL@lists.infradead.org
X-Gm-Message-State: AB4q+uEfO2rxQ41loOLOwgQN6xJk62zoj7r1hgHjTycuNNNHBZGxDI+0
	ChZ7TrnCd8hhEiRiXwo4+cX4rIZ+PhQ/Ai9zu53Hfj1TH6AHkZzFZb+lveFyIT4bTp8=
X-Gm-Gg: AZFdTZcjia2JyDqnxbnOPE8fUWRKuS7OO/uVif7TCLy3Q9UFGNiFPwip0oXFrF9Sz7+
	afI/8GkJ0fJNlXtT5f3ongy6Xz29LJ3NS+zInkZyatFPOmWyZ1YFk1gYHutwnHdimSiQ+b/7jif
	n90/AyB07hBXWcriiHiJO/36z5+iNXF5VM59l03x/gqOJmFgq8sb649qsZJSuOMGMiYC8RRTZVh
	qyyEVysI7GGUkTb2sOr5t+07ehzTV9FH0tmGyoisgaUcjj5iuyiEsvFM6s19ccugyo2f6RdDiS4
	EhNVTujuazQ+DBiPP8dbBxR6iepu3NlZc8ZuSchdCX+7pzV5sjJyxBk3kTeQ1lCksdVMC6+L+9y
	3cQQjwjxR1Qe7b6aTFuCJ/1H/ckqSiPEtCdyTQaHsJ/tcMqLh4dPoFcNRyCBD4v7NvLHbj7v9sd
	/pdlQQpRwOIvtRyHUhajiaNXOuOa4gDWcCQmcZfTsZ/l+moRZUe0avqbreB7LcltbCwxK0wGs/O
	9TNKzCQcmHcU1iSuUjHMJnxXHtoMfbP15Zqt7uh/2FsfC9KB4juKoOrrxwPbG8m3qrXCOZGINh3
	zD0lm4/G0xLjxoa0Wap9DGACWb8NIsMPLHIx5tlq1tGuA/yroB+jck0rcA/d02S3cOSs
X-Received: by 2002:a05:6000:2c0a:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4ec1e238423mr2354407f8f.31.1797504794440;
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 11:53:05 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend register
 range to 1KB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=fUOxrEju68ZW5VzAyVZ5ApB+7GsiXErJ+OdAJC5VeWY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+yV8p71yttJbOmPm3N4Sy/KNNULtxuZRWts/u8vcW
 b5masemjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEzkkjMjw+qvr3UzWWfIv/FY
 t129rK2EXVq+wY97JYeZ7sXWxICkNwz/1F5uDdm374Sj0prcNz3Ljjax9ggeSmJoevPkiK7ZzOP
 6XAA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025317_094215_D7506852 
X-CRM114-Status: GOOD (  10.98  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Update the example
accordingly.

Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
index 4df4796623ed..e0045f6566a2 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -60,7 +60,7 @@ examples:
 
     audio-controller@a000 {
       compatible = "amlogic,gxbb-audin";
-      reg = <0xa000 0x148>;
+      reg = <0xa000 0x400>;
       resets = <&reset RESET_AUDIN>;
       interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
       sound-name-prefix = "AUDIN";

-- 
2.47.3


