Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B64F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ImY/zKAz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=67yYr05x/X5bn3MvO6YfLbHCZ2UMKxl0tXhY4iNr8hE=; b=ImY/zKAzm6MGIN
	OhdwcrOSM1vQjBDblIKv8sGwUYPcVw4ep64KOU/R+b9vDu2qpn4d/Eww14pU/rpxM3X/2wt5swSQo
	LMmFQDN8yeLI1RnDIElN2U/YLvf5dBrYUJ1yyTVXVS7w/CFwkYXZ+G6PCqQm4BbM8RFX4fLj76v+h
	GBdA7B7fBat9/6V1Kkuv6hS1eCphCzWqLUXfqluTR5afN8NvONIGLGvZjhubZzsTDLMVN7fpap0US
	QMIHTMLZcpQltHUjFm8As6n5CpiQxsUZZir24oR2Kdt3aqYB7sDNkTk7Jpfh8TA6zds7dJzAJKQFT
	HldQhqBrXSsvKi2B5+WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqto-00000004Xu2-0vwe;
	Sat, 19 Dec 2026 09:38:44 +0000
Received: from mail-wr1-f54.google.com ([209.85.221.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtc-00000004XmD-3wi8
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:34 +0000
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1629907f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 01:38:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673111; x=1798277911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67yYr05x/X5bn3MvO6YfLbHCZ2UMKxl0tXhY4iNr8hE=;
        b=qwZdAPg//7yWK8+ixTe5X8NMGjdAjOSOtUVIYBiV3gdjpebELHMsH3xE5UxbjASCOO
         GN6tRPgDdlR8PI7JS5udNT/d4Xw6YGq4stYdZwP45O12feLSztv4EPPNHm3bCvRh0T5b
         7qkrqHvV+TefH4D8tMzVQXyFULLu73j8g6WoG4+8lWPvg1tYiTlktY97BO3D1vMr9JgE
         pXPiWqnVOqAuJQ7hZ/5VNh4SIhVIs0Nbz/JxAlzbd35mFdtA1AxeEe9VMGGu7m9xJyTn
         r5E3JrqitPhu3GVn94rQ//APMxNoyUkmYX3xIHKkJquMwA/gfTP4IWdl3NHVBEkyUguo
         rk3g==
X-Forwarded-Encrypted: i=1; AL+hErH9Y1H3ww7YZJb9WUnYrlz4GDg+rHVTXykMOobt1xqCbqEQ4+eox1tc/e64yw/ggItdtwnI7HS8j0eNJwr2IqqE@lists.infradead.org
X-Gm-Message-State: AB4q+uEwzQ6LpfvwPbCJCgf+7FGDxEUBUFfys0z4sN9gQgSAyyfuoqgG
	N+WxX163yUGQRrwDXVIU/yeGa8bXFBIwCSs51Rv1sIs6lRg8W+Rex/Fb
X-Gm-Gg: AZFdTZcCg2y8ZIJp+CVjVLdU0S6zzeMzfq5ZgZ2ZivxocVV+TrWaa4jJm4YF7r8h8zX
	M1nvot7gaPV6bhwUxKMyFrriS1MSy2groT9okIU3SpCZkl60M5dB15t6HAA/z4NOdffxBQf9YcF
	Tt/ABWSnyJ3D4n8rdZL8flmvXpLkI031MaXai4eiPYXq4kuXM802jFYSiR0RIWdjtz7Kz6G0IGk
	/C+MDzBO09yTJiUxaJZevEcvHwPMjJMtk44gTnWpopmHfNhevLSKsii29QrVRfgupzVqiObm3j7
	a6SDvbx7Df4M6Y7mxaQU42LCwrP7PFmD76aS46pgTweKrf/t0nlW5laoM+fhJTFF9bVu2rJtkQ7
	+hZsBtw8jLs1d81jD3440CYbo7LmgHRsw97GgWXps9ilOBbEkdhmyUMQsabOLghc5DxkSG0NFrs
	YhfLijZWkEG2j6Yifd2lRopdOqHQXd3msRXdxRYqJSyDUx2BUPKgu6tOgPvwnAh1FV7khLG4ab8
	N6okxAcpIwMcl7/CtUYY9YMXm6wd71PGHGdd8nODq5WEEjVfJHpIr/qNVz72g6EXA1NzF/um7S0
	OIsfxRWS4h6hGfB2s44NPDuNuWaGRU9vKH49BeDn/HQU3h7mPoTNFKG+6mXEHOB1uRJneRDZ44g
	EHnhT9hBtJ0eLMdmAeDFJkHNs4mDoKip0k+zTeaDq3XOQMCI=
X-Received: by 2002:a05:6000:25ca:b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4eef6adc635mr1423315f8f.22.1797673111213;
        Sat, 19 Dec 2026 01:38:31 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 3/3] arm64: dts: amlogic: t7: add the clock measurer bus clock
Date: Sat, 19 Dec 2026 09:38:27 +0000
Message-ID: <20261219093827.1038690-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013833_114469_ECE9505F 
X-CRM114-Status: UNSURE (   9.41  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock measurer node has no clock, so its bus clock gate is turned
off at the end of boot. After that, every clock in
/sys/kernel/debug/meson-clk-msr reads 0 Hz.

Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..a44fdab1cd97 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
 			clock-measurer@48000 {
 				compatible = "amlogic,t7-clk-measure";
 				reg = <0x0 0x48000 0x0 0x1c>;
+				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
 			};
 
 			pwm_ab: pwm@58000 {
-- 
2.56.1


