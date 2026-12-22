Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66569606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyoA2i2M;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y76zwoFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=; b=FyoA2i2M+BzIcn
	I3uh7MRhxAMlhrTJ3m2ebrJCM6TQvYAWf4pq/X+STvoyhvTM2qtNFj+CgY60jHHfzZ1n18kLI98vy
	bDRpZO0BGcYyQju4LLiaFH6R3o+HGyXkseyieDhp6J1kaREHWQdko7Z1sh5UERqw6m+f62ZaM5+Hb
	76GLJAaxvmLodG8VWHlLDu2yT/PGax6PwS1CY35ka9+Tcikv+DRxDm4I32pYa/lKfx8HZARKJ33zU
	a7nHwvVyYlLQSCFV5kHLVPnnSVif/JDkq2XQkxcYlF8k/wPLs1t+izu1q0Hw4o5ukM578NWTSr+0C
	UhJCP0Z+bZDUIBh5Wbxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Il-0000000B9qq-2IyU;
	Tue, 22 Dec 2026 17:05:27 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Ia-0000000B9k9-1HzD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:05:19 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso9487465e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959114; x=1798563914; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
        b=Y76zwoFSSA3UpAazrOQwWHP//dQIA1Aft5G2uGzSI4ErbKYrIoMhqNqpiKj1O4tslG
         Qtg1dWCvLQDLLLaKYlt6F+Hb4CA6tiVfTBibT2mlwhrtAwH92swiOExJAllBMmLp+Y+l
         d7d2f0L5pvZ1lqbQJGM232dP+pcfm58C+Kfn9SKm9cH2Mx1jjByOAwo78ZXwPEE5Sjwj
         x0s6mNO9dkJGvFLpNV/TWocsqsPWHmU7ZsUjlJZNOR+fuhRw8UiflpHm0DXb3KGoi3hk
         AsgilH0Q6jxMuBBPDeNNd8Tq1ttpU5u9n5dlEimIiFgAcBMKkBnm51IJeheur+7GzhJZ
         udog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959114; x=1798563914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojXczY0mKBVaj3EOsZqBYtnFEWFo6vtmfRmE9XT/U78=;
        b=X8WI+UFYtqSF4VLmXHRl0P/0tgBGZXl+H6MuYkKqHYiGfO2q4AcoNcPQH9YBRcNON3
         2AL7JKn/cLiyKPINstleci83bjOSe/AJjayPjDjUIIlmuxWM68fMdes/RQkw4UwFPMXu
         Ifp6vhs11thom1IJLuwMSZy2h+iJBL0NGDgLnHnc1BvEpoiOzr7ucDMSseYzhR3D7bBJ
         iGjsLYUri0uLuwDZIQDtQeazKH6kEiF2S70Wtn4S0kVFlN7/xOfAuq1W4IpSpzdl7dwL
         x+AJSdcrUm6g/1Za5leWakmtzY4bS1ZntT0tOIhx9+6midhKewI7Jv5cEsnt2xzrkKHj
         P8Eg==
X-Forwarded-Encrypted: i=1; AL+hErHQF2w7aB9w1xQo9kIBRifIHTJYzVDcDxLCwDpA3LUl5BwyaE9+5amI9wPWks0OLM/hkJXSG6/z8UqEGIHxMsuZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEaSA3PMsMqwleDwmR2HvgnwnnBi4lMfL/fnEYHeUbvv4zSoa7K
	hmDqQ0vxqtPVeXtOVpNmZZYE3NJaOLpYhe8+MTZqyYf40zkA0VXBgSqZUtSSthsBrUI=
X-Gm-Gg: AZFdTZfiTP3vXAEwBu0FYEfT8EPdabC97hbviJKFnXUqj78gX/tim5Rg0qquP2zN3Wz
	Qq07PMgo0OALFGKE/5zcbTXINdaerwOjCreDsRqNvVgIB3sVvwmkxkjUWZK1si6ffcEb7Hx1e5e
	2TikpqmGzOOnaQ9b2dhFh1SSLmm9dCasi7/8kqoz+2rzNLuzLDPAcs2Rt8qBpyxpMbKtFT1vo+b
	XY6GMteOcMyddPx94FtNFxmSgabFkomCQ2fwVSfSyHwaWRJRz7WE7MQvoNClWySsHxHDJB7fA7L
	kKIKKFdzIAGK92Ym1hVXZTtfK03mSaKtbeo9wGUwU40PQ/vWrEaCwXR1XZUGtWMepAM5fcQviqA
	aEk/8u/b7Yl5OOt5ux8Ihmkcyt/2HZwPgejBMymR3VCqRdqpdEk29p2DVroMcT0tFlVERxcsDfo
	+RDpCyg0fV4aAKaquZkDr4Pd9mXsCifCeEJoAYGQoea0i/eMtE+Ku3sKEtMXJUSpT5A/FK0wFLU
	o5+k1LhflSfh3DtEcTGstfDJX1cE88eiwWNiQwy6TRNkcpbJTDx50TkotWW1heFydVfrTzOnke4
	l7lBn3TmAVqwPVHSrrflwVXUsQJ4XDhVi2kmb9nsWOuj7Lk=
X-Received: by 2002:a05:600c:3b01:b0:4bd:ca2d:63f9 with SMTP id 5b1f17b1804b1-4bdcf8b92c1mr50042325e9.11.1797959114193;
        Tue, 22 Dec 2026 09:05:14 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:13 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Tue, 22 Dec 2026 18:05:04 +0100
Subject: [PATCH v2 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-audin-increase-reg-range-v2-1-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=qElZE6u2e911EEUpgJ+ieRpSz+4zeLrz6il7OoQT1kk=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa0+0s4VP+DJLk0X6FFML2+YO/QJf5h/LHbLes3F/S
 d+2bsv5jlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEzEdgPD/4QDeq0yPxv/f5iZ
 IPvoEOuJS0srM3jPXn2Uqrlxt4///NeMDLvl32klnd/0UexG++8sy9i9Rzd1hNg/t+jeXfVmaXi
 QGScA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_090516_388710_F01B64F6 
X-CRM114-Status: GOOD (  11.84  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Update the example
accordingly.

Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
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


