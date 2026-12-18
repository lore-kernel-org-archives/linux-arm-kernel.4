Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDCC606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MbzDA28h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Srl7yAg3;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mprL6KOu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=; b=MbzDA28hZ30l6X
	ev1OKiZ6eMy0sQymXccleXpDy+gLsCr6uNt7JZWz55Q9CTflyKMlq+CNS5vlM8D410SBi9yowkx9S
	NWrT1PAG/z+h+dg5ySfU3xOptAPRHU+JKaZSahHsuG++47dBPndzsUNeA3YxunFUUQFDoUY00lYIH
	hLvFbPmKu4IB+zwFba55lfCEXuF8jlsYkxJgWALiBZH5YPWpJ6+5RgfULmTM5fd9Humg12cVyP8AH
	KTduEuvYKUd0BeZzAkv4ufGyoH7AoL8kEup+TV3p8uGQUDR6ZLVRiO32MZXMF+Zaj4npzwQbhwxpU
	WXDKqilxfKbDviQ30gkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedI8-00000003UKe-1tN8;
	Fri, 18 Dec 2026 19:06:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGn-00000003TFi-0n0i
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=; b=Srl7yAg30y6asVOxZoDhx20xKA
	uKrYkX3oOZS+5TwgFikGiqhkGkqQfcFLDIJQnm+RhT6FdZpJXGcgtceUBpm4Cl9IFbwBOSERHwstT
	/yINJUnxXTRx7nTV76kPmE4nwlpG90j4I3VE7UIA1J8atsSUR5zA+ZbwYZSPYXa/yfxbcBiwsF5Vq
	ustmMvCsYWSyqrc19V1INj5ebIop4r3Wc8DK+CScuLown8dWULkOgLpBTIb12LAnrB1EujhFsxJ5A
	4hLgR/D4dfpGcymouQQL8BUGMrTL5e1UI7LT95Pvqjo9h/IJ6zpmDVs9WMsDsOXTucT07tUTo4T8O
	2OZpLTyQ==;
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGk-00000008wFg-1rKW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:32 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7022265e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620729; x=1798225529; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=mprL6KOuXZNFvEjBSRJvMCmkllPH0qqw1s1mPJv5jDgd7E+Vm3StZDIxOXXZcA35Pm
         GGUG/4Fq4ODDCrzicxCxRsxGiYMQp8WFCPJx06z2NId0412U7Hp2UQiboa5icYYuofQc
         jw9pXGmTlAgVAVEFPiQLEkpw2hjmi21qnYxnjJmC2J2+8hZDmdZpqIrh9ERqPaQ3dr+0
         GAvFn4arFa1nxWuykz6xfbYot/xUwL8TCcxBeGKvN8H0TCGk1iJkgZHK6X2V+ReAvlIA
         +Rdc+/rqFKVvXfB2I2BFtCX3xi2uUdPb5VEeWVtz0klc3h0dcNNvgDw0hEkPG979in6e
         hMHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620729; x=1798225529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=Y2NBefEDKUtRgFCwVp5Y1waAApRTmPgBjFSbH5oh/IfRi9ok+aAip3M1g1OYk4SnJ1
         mbNWJ4CUCSyI2QJtcDMsIEAxuQfeHldy/dYtECZEcQJVX1XhYmBZEV59cog3L7lNYCiU
         54nG+4r1kPB8URe+i6+weFPU3nRkz6AfnW3lq0SHkUcwe60q4+ELX8KWwGMGHsnaMBTY
         jgcvL7l47iVfgvheImsaO1mqbhVKafMkt8PPss/d28NOnSU+4cnI2M4esBLTKj8PBFii
         dy+uhshsli11O5bcGLF2KfKaIjPAymAPs0nAneq2TpvFPrfAq3tCcnlYxEzG2BplM0DA
         VY0A==
X-Forwarded-Encrypted: i=1; AL+hErESyDTxMyzr+Z/TTs5YxUb1//qL63oLBMHOMmMpqc8TemMZ6EwKbl/c97mMpAs42aYAKQVX7lTXctys7EfH+cer@lists.infradead.org
X-Gm-Message-State: AB4q+uGe9lGB8kcstiVrzZq7IGUkA5IQFjM6DENEeEGomNYTftbpmBxn
	7iaNwASqrXhZk1ZlXmALMCqoa61GPg/oRXqIN2ElP2onGHp5AiigUcVfsH9Ck/Guu44=
X-Gm-Gg: AZFdTZf6LExOCZoHNWq/K2UnEFsQtLa+1MaLIgQHv747TRUFFMPkBijrKucPscmTOjw
	rzcjd/zB+FQz7vsf8TdkgUuCJFRhLjTF52w2hYJVrWGybe0dykZLnh8Vkf+wQrk0pb7Od0g45Yc
	hAu9GonNgpywXc5+fUSS2LjWKKprgGrEw2SuPRBa35/FefVEwbg8R4muhD0bTVfXPIXVTglcy4P
	YdJm+CPuHvu8cZxcC6xgthWsJIRJ6R0oKxL5REQIkuVV5EdxWg9Xg0eyArvZQz+kW4V1UskJeee
	t4QscJr0AFPjTOSePXzUeYxEqgYL0Z8WMxZ274yDCJ5l61IYM/ETUITbngeUVUA47bSe+wK17cC
	b6BOoPtjoVhLY2eajZI0Dfx8wDeGXvEITCmkeYUHoVascv5BE7cP2HEMBlK+GbhIW8voxoQ8Dfb
	EIxN0vChhDqiU68+VAeGBglyUhRzY17+eXY9i7QX4JpUwn637+QMekRKoZQfcz02DBSJ7rQrBV6
	2xFBCS242QrkCHiqZmBkILK9Jt94aa4j0ZxYXBLANWJlv8Yg72X2zwSuaaFXhGjkan/W3JoaBfn
	P28nfmPEqHopQz6JPx/DM1QFGPOAboK/eR8s88mU9ctV0JAXwiFRuwbRX2NTughN7z6UlA==
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdaddfe684mr16931615e9.17.1797620728737;
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b7314sm14030015e9.7.2026.12.18.11.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:13 +0100
Subject: [PATCH 7/9] clk: rockchip: cpu: add determine_rate() to the cpu
 clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=WWSmcLDESHGyjm1rpQAuJqXiymdnRFO0zy7bPPGMyTI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza+eHXqrIrPzl03q3wCduoepq4vy1dljOWemFMVrc
 5wp1hPrKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQUZzD8r9u0+3igyqrPdu45
 C8N4L/imnNvUnfL08rqfs4quFL7I3cfIsGv/9CrO/pqFAre0jhyy6E9wuF4olnhp9bSnlTqH8qr
 4WAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190530_354286_0515EC74 
X-CRM114-Status: GOOD (  13.93  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cpu clock has recalc_rate() and, with a rate table,
CLK_SET_RATE_PARENT, but no determine_rate(). The framework handles such
a clock as a pass-through clock and sends rate requests to the parent
without change. This is correct only if the clock runs at the rate of
its parent, and the framework cannot know this from recalc_rate().

The clock uses the core divider only while it runs from the alternate
parent, and the rate notifier sets it back to 1 after the PLL rate
change. Thus the rate to request from the PLL is the rate requested from
the clock. Use clk_hw_determine_rate_no_reparent().

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..1ae1a129ed6c 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,14 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * The core divider only slows the clock down while it runs from the alternate
+ * parent: a rate change leaves it at 1, so the rate to ask of the parent is
+ * the rate asked of this clock.
+ */
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = clk_hw_determine_rate_no_reparent,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0


