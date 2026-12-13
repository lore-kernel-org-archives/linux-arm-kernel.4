Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02045606A6A5
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=voFxLNbE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=; b=voFxLNbEKw3lRj
	4Z9OTHCcoeGG4JD6MnXznrOFrS6VHpfhDwUPXkg/Yk5y4OcFJnxWj30GyKHD6yXLiuk7tPtyRpZke
	bJAyC6QIQJ0auqljw6vOIEpkv9B2e9bFxk48PvoZOi5JLyQgQHGlu/xNz6Nq9QJbWUsa0UKuHzRSu
	wl1PeMK+3pBzQcmfKcTZhnYiiQc4g/J8/jFHxfREV8SUQphF2+tOqRXPkkU4QQB6aKON9esBAdLXo
	ZvDOZO7pRNkTLUXTOFgoTu18tYbs9iZa7U45lvopYmlpr+3jOvEtm5emU8SS42QGCv86nynCuD1oO
	nxRXeSaRkkvwC8Iq5lTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSA-00000004WF9-23aH;
	Sun, 13 Dec 2026 10:05:14 +0000
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRW-00000004VHH-3KuW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:36 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7772125e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=TBfo5FS2DEYLgkR7PfPgji2+u0gkf6uuiV9lZY+10o/gVzUUZHyj4bN5uFBCPgbVJn
         bkFmnJRsD49uC8thjDRFv+EE94P9l7khIz3XWMO6tPmkO7XtyBYJG9kOgv2KR/3ARzPb
         da2gLAWViDvsxaL+c83jNjJFg5RlA0W8w6+e7aVsu23RBMUP0RitcIjWyAvG6dpDt3Hm
         y2lNnE/spDWszK01lXYiB7L7mU3G1UfbIjXQLJqm7/z+HOJmmhpS2814WAs42swm93AV
         9tLEQVxMbDsxePeTkCqHwIT4Da69mgXlSLVPNqnsn2XRaDxHUGnsRr8ICfcfpBXsslsh
         4A3Q==
X-Forwarded-Encrypted: i=1; AL+hErGMtlrRxm7lTAIoBefBuaNruZv/RCb8ZHeYVwbZ9QoEcUNKPKKiJ756CvESz168hmsppT7cfZGrpXasrYfiWV3y@lists.infradead.org
X-Gm-Message-State: APuU4Z/I2jQ79iq2reUTBFkwAHudYMGa7lbI8As4xItM3sFvOnKsJbJ2
	FljNxTZ3aOzsGo/ROVXo7SCQPesJkOXN8gli9uk/5DrDcIZ1JCZtdqjs
X-Gm-Gg: AZFdTZeBVzgAbYLl6oNm0RpC9Uhv76UI/56rWWGTj3Okr7PB4OODE6jnWptgWv8diub
	s4skCVOzsDrpbGaPqheAKgQT738lMw8FUOlhaoDUHZiJX++rU5l70Kaprhk1a4g+lquhDL2i2H1
	2jPaALm0PuXlHjoJxOsJwigHYYi2XOx1QnXTI6s+lNLS9QYJlRq7nxrDpSPY8g2LW+QnF1BSIa7
	lp/4yu88kFMFylzPxMUdRq9gkvzXYRG/rUc34Rtb8lmXvI5mq2cKlGjGG97PDW9WIW755y1QyM/
	J3xHsy4lxcppC4kMuqIyPaGwDDWmJ4zdv9SMjnNy0ptPvLtkhGXC2v5ORJ3yTQH1Y32pHrrWV2R
	A7hjo2NVSjhiUyteNRuRV06/EeNnXcFWMcO4YAW+889cWjNNvuJplPg4pEftSySn2i/rdMMWcYX
	6gTLP/53RzV2yMXoUstVs1BSAh1rK34k1r2GWsVtIxR80FRfJM2TXeOP8wWr7rZuG36EjMjPJNQ
	TGBMwGDfH+aNWkiZQZtiPvGu77o2mn53yM9Y7d8oZyqMiSwMLt39Jf4IjQKPB3wtvKtchcAFP0J
	rgvX3fBflobKKN9OrN+1Amayj0cEFScqSz3JY25phM1HcvLrn+BmhCfNYsTDzS4C5HKRAV0Hmp2
	EuSYlFVf/lTx3LcfjlKJ5Q3w8Z21bYEDghiJM12mSSIKWWw==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020434_893218_05C7405C 
X-CRM114-Status: GOOD (  10.99  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1


