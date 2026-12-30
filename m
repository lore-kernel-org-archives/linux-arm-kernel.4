Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1166606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uUthKAgk;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bG/T4B82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=; b=uUthKAgkg1WVaJ
	v8lvbU05TMWUGK331fg6/qUr5boYF3olahODALnh+l6UgzJRLTCur6j06XVJDUQGBNb4UV3PlSaWb
	tXyWEV0TCrS9zr6Z+lJBusUgWdhkSRUMF/YvcNArRwrHNU215yQqpg8IzdKAhW3HWfiYLACSV6VeE
	w+xlHAr2nH4UaJwtZ6mANE5nMp0wWphtsj4VW7tAbN+atZlWh5S1qyxTmTPiP8SYV31DwHwDf66oY
	Pz3Ku/6A9FTWAK08YPZ/VKPQWJH/YtgQkGaRNhjkLzUNA2EIyWZLUywOOwPA+w63AoPnUi0YqTwGE
	MFEfKoBTC/iWH0dQPHUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Du-00000006WzU-0Vtz;
	Wed, 30 Dec 2026 22:32:46 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CS-00000006V6w-1NQ0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:18 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2258977f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669875; x=1799274675; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=bG/T4B82pkALK1/ymASBDFZ+xXO5RlH2X06lmwZ6VhQ7YxtWKRfZyEBuVwEH8Km61M
         s8ozl6E1B8IkLrkViUh8fDXn6z1yf2GqphatPrJ8PD04AS2na565qsHzZyQdxTn0SI/i
         Nvmsil3qy3upfdHnpyJTFuP4Tc4tymGu96QLt6jUKYx11Mjc6h46CUyQjAA8chv7jLkh
         0EYXumJrktSb42r0aA2LZ4c6N4+WZvjcAw1k1EpLdz/wJmwJOOU8beHRTqgB+ICz11/o
         +zRi2UtIoKKRsFCC1LznFCssqAUHalKuSJXccFX9b8LU5rHGyjkPZNNnAxnzUr9L93JY
         GSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669875; x=1799274675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=Nt3IGapiOVNQeAok656I9rmiTYodcKcGXc386nT9QEwTckyT0tsNucislTJlDTPkfR
         rUnfURCsQEXomynD9Jf338KkRgJ+XZwN3qP26xkQNuxIBbqtCpTC1087c9wx/11N0EY+
         TRwKridS4R3YoGACC1Qkdy7cxJXqwvuL4BG9i4gxNb47xeOvSzRipO6vN7yBUrb3S1GA
         pVJqtJvlqdRO26pa0B+YfRv5GvUtobK335vVe/bDnI1gye2dx6pAA3B335F6pXH5l6Ci
         yH9mpRd7qHgUqRn/Wo0syc2BURctNsnsvPsvUKexgsviWM5A1h/1bI8pL4E+BSrZCwOw
         cQrA==
X-Forwarded-Encrypted: i=1; AL+hErGi7GmXxkUtkCOzeGi8B4oVeDZAVIY/w/XhclnDb24/dZzcncKRTkO0RnBtAX5LmVRlFURcW6sCyw1e86t6YRFt@lists.infradead.org
X-Gm-Message-State: AB4q+uFC5POCgJCbSwK1p3RgqXug/Ho1A75dWKB4wibuq7x8Nj8kRVCY
	dPq1XHw4JrxTtneS1MLEXx2p0YhcLfQ+Uvg64yB1lpMOqJAwhjBdugrYM5XBHvp38Ss=
X-Gm-Gg: AZFdTZctS2YxBQsK+OqqOH1OLxjVmynF+zN90a5xz1BXgFDfCoeAjG2LbHFBCSCS6uv
	05GXaTZm7QusQiQTMiYrhJkfVyknHbyDf1bKteStAw5wUZyqowk6DmsHFMEoj4p3VY1cZIPSzIM
	V72Tb5e+GIFyEUey56tm5gMlHHroJB4YwoD6xguUMgFquAnn+JEE9Ve8DuF/P6hap2xqGPfzR3k
	BYPq5eLnRBmhI4zvkpZp3zxXUb3QKagoXnkf5BB3kiKU27IKdCrET1R+QYu/d9EK+pDDWyEtGBn
	fyjY1NtZ5t4ejhp0JKOxdQtps7MImHbL+oe0ZEU1eRqOFLjvyJ4XlquAcG5NX70FLRoEbNFWm+e
	ZLtC72sUe5RDYOLLXSD20HyNU3h1hthGSHaDaEQuBaYqfxtg8SAEEXIb9iZCyhSirSs2r+vcUmc
	HiwJ/0tDR4PdFtpCznIsFpFbiQLvtQsDem73u5cMx21CHBhahy6xFTumYvyba/sD8IlgNhptY3D
	i+FnE/vvAu2cErxXH3LBUh+QbYsFRpylQl9MMgu9nKHhTVB7UZYZ+uTyfK4V4gwvhGam3oMfroA
	ge0cdRFvqcJrSn0vLZmoZCSvJfdCJ2mfRRbYioRmL54nQ2+g5PRvKvx7GymIxHkHRmICNlA=
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr43612155f8f.27.1798669874721;
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm48862307f8f.28.2026.12.30.14.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:47 +0100
Subject: [PATCH v2 12/15] clk: rockchip: cpu: add determine_rate() to the
 cpu clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-12-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1820; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3jvfqL5tY1POdq3EG8RIwf0KVwB4QBBG6OfBCFN7DQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVL2Betv+yXOL71a2bZAwXIjz9x49r5/dhqqH2pU5
 Z58zN7UUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIloajD8D72m2rh/Z89kgZrT
 4bd33alYt66k6ofFhpURCw7/OP5CqIbhn1G5oLL4lP7wK0fdeXPTuO82fljlIrNtDVvcmkftc9u
 7uAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143116_447097_0835A4B1 
X-CRM114-Status: GOOD (  18.32  )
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

The cpu clock has a divider, but it is only used while the PLL changes
rate. After the change, the divider is set back to 1 and the clock runs at
the rate of the PLL. The framework cannot know this. Add determine_rate()
to request the same rate from the PLL.

If the PLL already runs at the requested rate, it does not change and the
divider is not set back to 1. The bootloader may have left another value.
In this case, return the rate that the clock really has.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..22513aa00a96 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,29 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * A rate change of the parent leaves the core divider at 1, so the rate to ask
+ * of the parent is the rate asked of this clock. Without one, nothing changes
+ * the divider: it still applies if the bootloader left one.
+ */
+static int rockchip_cpuclk_determine_rate(struct clk_hw *hw,
+					  struct clk_rate_request *req)
+{
+	int ret;
+
+	ret = clk_hw_determine_rate_no_reparent(hw, req);
+	if (ret)
+		return ret;
+
+	if (req->best_parent_rate == clk_hw_get_rate(clk_hw_get_parent(hw)))
+		req->rate = rockchip_cpuclk_recalc_rate(hw, req->best_parent_rate);
+
+	return 0;
+}
+
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = rockchip_cpuclk_determine_rate,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0


