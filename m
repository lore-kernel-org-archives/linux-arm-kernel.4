Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEF5606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 03:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqvbVd5z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wm+Ss1Jt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=; b=oqvbVd5zu8fR4ZCwmtbo6CAl/d
	7Rz8Xpxm1ThjOr65Ogxz2XA62/x/DO3P5RR06yLRzjYjfLLoiBiWBmp3HnMCiUT84UKwZmBDMHt3C
	kV/C9Oq0zYHL1n961bUyd2Q37gUHq2ZKPS0O/2i0a1U82bWVhUdKoHo/orVhEbfcJomUT7TUqnMGW
	VcK746i2c/jO2LL3GwLcr/7yNR1LLQ8E2DLXTK9hiETxLhxa6bVX2tKy9ONmq4oi2paS6mkQrWvrz
	VCa99IP7wV7RrU8GWz2IkN1DCHS92K7efI/Z7PX7mjGjqgyiaf/uWhZcq9MOVti9eJYe2kh0qjvap
	lqw0ofmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8eA-0000000AnjC-3lxc;
	Wed, 09 Dec 2026 03:47:14 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8e4-0000000AniY-0msa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 03:47:09 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so258472a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 19:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788027; x=1797392827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=wm+Ss1JtClxdqykAE8gNpPYFpZkU1nzZAcWWkDYLLIn0EC7zevTck4w69I7p9Y+tKw
         NGjIvw3xtVtWyBcAF9PUDRe+jczCBmWGik6X5vqrZwJrkCyZjLHnGyyaZMCgjC0l+ooE
         viOzUnAm7qPLKL3bbbXw6HA+Y3mLJOH41VfLzD1k/lqCnTwzRHhrhwtenabR3zSuBrxR
         4T49lNb0KyoA6zgYm2acVSDOrthrhDGGSzvS3kewGLknv4B1HrN5m6rZT4fG6/UELRKB
         vp2okKUx31lAiByYU3wmw7f2JxkKHH6UTIqDGIhodYiBgR/6mqfEkwalndklFHKYpcbL
         31hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788027; x=1797392827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=P1lL2k0xe/oJVavR+bkXgaeBQnDH2oUpPWQ6esrsqvqET80J31Bx40K5KddFgwTUlL
         mMtujYPcC3CmbGuWPD2QYjH3gdy014hYYECPnXmgadx79XcsC3MbKEM4/dsRD/yB5wyo
         HU/XJKIMZCVh893vX6Ip0EPx1nWtAzUGz0h/ClIkg9p/9oFU1lj5Dta7s2KIbUKn75ef
         zJNDge+QVevC8o1NkAogcHQANvDT/rvSIqJsEHVCyTKxLSkBtsKD07TfoNCOsVJxtHps
         XWOqrTVjMm0imfqaJo/q4BJOkAPOqYGgRQIK7Rx84lu7oeU7ESkwJqaHaW7ZC8rgKIwZ
         rJ0g==
X-Forwarded-Encrypted: i=1; AL+hErFotpdO+5opidqH9AUk/7ZA0Vi/S53FJ0P3vE5w9PlKUD7lcuJDd5aY0+i87rMMbPwbvOZ4WgzFG1vOtqM5z9sq@lists.infradead.org
X-Gm-Message-State: AB4q+uEuZKc56/ml0dznQmjIS93vG4S6vtR2ANRMQx9udXb1iFE9X0+Y
	+3e4pxHkDBvqGWbZauepIweY69X234osRr7Rkx49HOcnJPgHoM4+4jl6
X-Gm-Gg: AZFdTZcMbmWTsCB+xdGHO0pX2UDK13GeLGr2n2KJcXX5yI53oeen3tyIqrK5lcIm0/3
	G97Yqb+7QV8Qs3X8g9K7DwoCTm5j/f6m6CRtDyWAHKWRu0kxipMEo31gTFI6axct/QYN/h2vkxL
	qBEYbzQPrMzdydzvIwZXcq7OMnMy/b2lkbdK+T03MNDkaSuYPKx9x2c5iS5cAIOx0YYLPmcYSfA
	xN9aUyhHvMTnrz5sxtPxHVvvCHjsc9vrBSIiMorcuay5221fT6BVeKE73/yoe+RiJXHT4N7D+4M
	etYugYaVXuqxMTFO20pfwC30r4YEHWadihoIdT0FytohmtJELwZ+GQGBG7fdo5RKDlwS/GvzLeF
	u4cAwZ/gr9gGZFlo1NYLdik+cVqTiecY8sqtej0lMOyjFlwEfdaIZXZ76MAcqXrYJgdasgfAmse
	3oDfqerfQ0+J9IT8o4+9nO2iTenOjGs3CPMBkyAClohDSmDyEdp/EVdeXcLtWN/sTwoqPbknBmx
	cp62tabDoS+uNFbYCMqZEkfdVQabo4sRM7kaAg1GFLDgUwoXy6g6rvi7R6U3Lr0lDlj3jVgY+Vv
	KLO0RtvVZkWh2dkCzimSMHzavA==
X-Received: by 2002:a17:90b:1345:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b86f59470bmr1565223a91.22.1796788026759;
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
Received: from shan-YTG-XXX.. ([2a14:4900:2208:6a2::642])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa8cfsm84835a91.8.2026.12.08.19.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Date: Wed,  9 Dec 2026 11:46:54 +0800
Message-ID: <20261209034654.237594-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_194708_290844_673E980A 
X-CRM114-Status: GOOD (  10.38  )
X-Spam-Score: -1.9 (-)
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

meson_mx_sdhc_irq() is registered as the primary handler with
IRQF_ONESHOT. Handlers of such irqactions are not force-threaded on
PREEMPT_RT, so it runs in hardirq context.

The handler reads ICTL and ISTA through an MMIO regmap. MMIO regmaps
use a spinlock_t by default, which can sleep under PREEMPT_RT.

Set use_raw_spinlock so these atomic-context reads use a raw spinlock.
There is no functional change without PREEMPT_RT.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdhc-mmc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..059a5f2b2949 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -62,6 +62,7 @@ static const struct regmap_config meson_mx_sdhc_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 	.max_register = MESON_SDHC_CLK2,
 };
 
-- 
2.43.0


