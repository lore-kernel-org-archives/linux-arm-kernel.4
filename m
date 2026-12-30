Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF0F606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fByMzgX9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=cNoJd/g6;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQGjgYkn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=; b=fByMzgX94rdj4e
	lSaFdYmr7qodxLORb28ziXQB+2JukQ0n+uIaPVAXMWRj1lnwe83TgyibOLuee8k0ee77Bj9aiXaPn
	BFTi0HlJO1qMu6ikZrUVBXmeSDMxLgUpnF96wRRxsHanJB92X1WTUbdrryD7kq7Y/XDx+O6OXksSp
	oeqN9wC9ABnI2gM2YCwm3rfetFuKHd3oMErDWXjKPCJ1O1pSFbqV7ry9+GYPrvJR4c+Wj/egDO5SR
	6UdsgeV4xe+RJyGsbVffOCpVaeQU2VZqOhinNlIzTcJE/LpuisfzE+Uhzgh5cr6KGC0fS4RFy0SJc
	OCVPp4JtnaKeaXYFDllg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2EL-00000006XUP-1mVs;
	Wed, 30 Dec 2026 22:33:13 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2DJ-00000006WD9-23D8
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 30 Dec 2026 22:32:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=; b=cNoJd/g6W3sKXpzE1MiNxZ9oLE
	ZUU8ExvZimt7bws+HOTMKXX8ehAwfnvn14fdWVzIiMDAcvAzL1Fn3oA521XcmsKITot0ePJuJSsRT
	9YRhUMQZnlykYhBclIX2rGoEqFwSO2sQEdTNOkLZ9SLfUfmKlZneKztjSWvNFTurr7Qi1JeNsqtCM
	Oer0E/a79PQPkU58PlGjxD8kipjj+fdWmHhHtpTPQBt2FboIp8WGzrCLmOQ/IMLjVceFGYjtF+Oq6
	+vacjh39+/mKbcGq9fNhaU9c+ToSX5+vG9BFc/Jnqa+Jp3QP2ELA/cSaULiJ0NnbBd8sVldHkqeqR
	g4tD2EgQ==;
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Cj-00000008Fu3-0bC8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:56 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so66790175e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669876; x=1799274676; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=UQGjgYknAN8j4mBDvrHtcPdZRjlDOZwJ/OcsActo6Vi4Xo3er58BkGAi3+aqQE9uN0
         S8qHtZThOIWoFJPS4cRKyTjimBH6k6e27iocN5FpREtPtrvrgeYGoV6t4r9xDgQ9XJ6g
         DsT8hKqw71n5UvvjGlYBw5/p6rqMVk4xsU5BkPyeuKN5qun9wnL15ndmQEnx/wDpsbmm
         Epe87WoBnmkkiTe0yhCHNIvX37jIaOafhlMU9CJKClHkdvrnGm3K6q3StqFneD7+RTgV
         vrz1Ob0tZ1M0dpdzZmAKMNgspoA3N9Yi5khEAQVMouo5tT3KCLF9ckwn+tQLtt7C/qlv
         L/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669876; x=1799274676;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=rcyOQK5oesanshykNj1236VwonyquVEtREQIsVyB2DszLhYf04KmUFuWCHvsjLrBj6
         nKu+kS363yhnpcbjGx6tfIMuY85MqdhbPN8GNWJ44gsTd6MVYIU5iNDXP7tV/N0+6AQd
         TAEdOilvKBAwW09FaMfY5Ca+0LXyrVIpCwXYamWD6LxgDhPgCt+leED/QPnLV+gcYjBW
         YuAcBiXDoHg/Cf9JWhAt15NJPXOBlj91LP4/ODzJIq5bHKe9xjv/NeNu+zfyBm2ZFq0I
         TcrZ2pU6W/PqGv7p1uXbOMggh33v7HzQt2ObZWuPrIMFqltU0hAyiHzkF3EBuhPR+ok0
         4lPA==
X-Forwarded-Encrypted: i=1; AL+hErHz3Kiwo94UPCrY9peWDxba2yax7Lan9e6wNgUG0XtJ/6cFBGyZnYyfwMRS/SYxqSZhvxwL2oVU7GNEgkpNB8t5@lists.infradead.org
X-Gm-Message-State: AB4q+uG/V+stIpx3GL4SUADKlVZX5lhiA+PBwmXP/RXEJAB8CPOxS8tw
	a690q0wV9RbxSw2vLAzEpg63UswRapgb/vG85CzaE3v4mQAqqNvMmg/xuFJcGdsAj6k=
X-Gm-Gg: AZFdTZcbdtnRXxZSmYesq1wHS+VKHehKqed+C5tWANAjd/6928kMBgeKmPM3WPmZxJU
	Zlkm39Dsb0lj3Q0cbW3I6s6G359NsPg3gZr0vCcSQTKpTKZnbluvtQ2aszEDI7j/Es8DH3FN/08
	HmGOAyLoIV/ZpcArdxF5HGQeJ8rJG21rjRgKSflZxNbLiUrONBX/wtehOQTwpZ8TH0HM5rezR+N
	jJsyzv/dD7iKGLZvhLpShGyuHYAl55l9GG3DJmwoxlceCciuQ7ijD6YQutvKs0j/b/15V0gihrf
	xlPUj45a6jhGJhxvgIfx3ipVCVWA2g37nWPbMimJVfKAKX9Mk5C7INCmiudrqlidUmXBplIBswl
	U2bqDcXjRqO9vOBsAk7IHJueemzNtDOsC3iLeMF2/LOZ3UbX41Zzkg6lLtpTtE5vc6Na6C6ojdT
	4IlvKbetrzD8uLrcVjb9w1fPPhmUjzX6CJwFJS4tJOgCUinQ6cmxXzKW0y1UGZJmurnX3HVt8C5
	VNxWEgXvs25my0lshGSWj+Xquz8facpCwLNGzgkjXNWG6sMIxPRlUbOxA1X1/+BqYicl6jJSlSl
	X06LlHtF/R1b4samWl/S95C5hcXasmNWabvIEC4ZDBeyvy6UsmGudtnp4KYXbdaktQEtXZU=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr415994015e9.29.1798669875963;
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm516902865e9.0.2026.12.30.14.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:48 +0100
Subject: [PATCH v2 13/15] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-13-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2313; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=za/aexUIFQQ4nfaZYOjwLW+HKJyT40GLI/XjpTJkyyM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVJW/OY1784//Pnr2mqD7dfEzjP0vma6ffiuq7GGA
 R+vRKdmRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYix87wP9SmOrOtYf7BtvQ5
 LGtFDK77LGnJmHxhhYyC/L+vDq8M1jH8r1txf1Z258pnGQrTsz4ybF62dV6T836tt1nXnr/dayS
 5iBUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_223137_460639_C9C63B16 
X-CRM114-Status: GOOD (  14.26  )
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

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Fixes: a8080f247bcd ("clk: meson-gxbb: Add video clocks")
Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Fixes: 57b55c76aaf1 ("clk: meson: S4: add support for Amlogic S4 SoC peripheral clock controller")
Cc: <stable+noautosel@kernel.org> # not a problem in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0


