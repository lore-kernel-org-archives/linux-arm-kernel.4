Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F30F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=348azS8z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9qSotx6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=; b=348azS8zYcnl9FqFDUju1+WZjA
	kGJ6CPAHhf9U++ZsJVkMUOBK87EI4fx2x4Toy0xx9QNhwxfgFVop4RGhvkdFk3wbesVInOeBoo9z0
	w3jSHApq95Kj7Wq6FCl8ZolrorNNrOQ7XIUYikudO1NtTqQc7wbUPmqLEx7iSRgI3UVHe2ymDhBo0
	QenNBqpkBIZaKOa96HwFLXzrwJspoWJEJVJFzcWC8BpiihCtMLzti9XL52DBWbtAdLyRNFBR4UKzY
	3GmxIxxJ6pMD9Pcu3pdPeRYIGFXx12j76iyDW6NbvBihylF6h1DuvCKamhESgGA4s9Hc1u8Oe91tB
	AdCWYCKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkh2-00000002PGE-3xfe;
	Sun, 29 Nov 2026 19:36:13 +0000
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkgt-00000002PEj-3Gp6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:36:11 +0000
Received: by mail-lf1-x12a.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso8011785e87.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980962; x=1796585762; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
        b=d9qSotx6IaiB13M29PbL46KKSSG9inGyrtrRZoDcoOu62yVzoleHrdlKUqtFVpGLXn
         j1E6kEb4xEB6BUraB83NmBxehotcAnumaddUqsMUnpmjPvPQv47MdtGQ5MytW8iDwTAx
         jdCqsWkVruk9+FLS0O4UuWFJRbYMtAo271IbCOHCg92nNPabNDnNPPuY2ns4x2lkA+tb
         3rXaLlpKKDSLM6fzHraRUf7XMNLRG7cHIuHSfy5K/AxthDZEZLFg7CCA0t1M0/iSeYz0
         +sNi2pdU9MLUyvly/RfLWSgRSZn/RIWVM1HHOEi0ooZOR3BsXJmCOFrVJf5Avw/ILXzz
         RGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980962; x=1796585762;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iMUJkIeYsb5uVFhMOlniNZVnDNNEOlS7KBkdDwwxPQU=;
        b=KHikN+NsU6GYqWPjXWSu1mj+FBUIpuNgrfJCq4hNG+bXQV3lI/6N2bfsSlP9o62eLq
         rcPJOre4rInn1ufmQHMOF+mcuaCnBgZL6fByokhhNRO9SnI09Zh7NxCAOCE3e0cnOmsB
         LNWIKVKl7IV0Jk4BEfOV3BqfspywUvuJ/EQnM3O/FV7ve0iZOTR5FIHdB3im0CcKRbQm
         syE6rxs1GuX/vLLZWUVHoBCLBOUMELOvduF+Okcyj3ysYff/8Wok0GXe5mtKZYMUs0sd
         jjojPTCK7rvMnDCXsbxpmP1Q9Vtw46hyXITpa1yJ8yW3kNOrEAVJRrr2hOW1pkvS9f9h
         D6jg==
X-Forwarded-Encrypted: i=1; AL+hErFxnq0SJPK2iuZmoQ//qrOCqfpNqx8yfsQ4XVZdaWzatXxhbeLlbGZSNavWNyX3b0lCIVdCSHPUGIZWoTdAQX4e@lists.infradead.org
X-Gm-Message-State: APuU4Z9i3BbhKOqkBdn9fBbqBOr7UsM2zp5LgmLoZSuimHuCJBHrPBqc
	8yHuKo/zAy7lqYDWPJ8zn84lFcmrtYx4ZNnc0SHOCp+J5u4UyDYZ+zWy
X-Gm-Gg: AZFdTZdMGMGwPTQ1Jz/MrDJ7qP77rxOzFxOCWdYVM7Q2FEY12iubBIrfYt+Yd2BIsLP
	sZtYw+cMQ/wCIiMQtV2VNEPSPiP6w0Ah2MVLZpsj390HBNys6zP8/c+iE7xWwQ+N5YLo/niRQ11
	iOC4zYV/9T5EyIVQIMikf5XWAgM29LLy867uN6aTto4Es10P3D1s9KJDfj6UAsfcR8ceJDW6xZl
	B2vFwzFCpGMXR1kj+YjVD6wJmeqOpvMkLcn9Mi5Y5mjGlbiSIFP6nR/5s+WZXcEh0c/hLkyA+Z/
	qgtbhzB3aeEdtKi+/1Ri3EDjMDIW/lEFLuUcmOwcHAo2un/lsEm5tLcEQL/r5nAogmoqeZ+8xxX
	bWeKKy4Kvb6WC4TtbiKXnqgMp3kSqgoTf2weDx7+IOB/kVv/WT5mFe68k2GVcVgzlO5833xdjfs
	JRVgyHIGzByvjdmJKncE3oJo+xWMvcgOsFrAF/YKyHJhRoem+9yg947+H+72Uo+d22qjFxFAfgZ
	wLYg9Z8l59aeE62LhOIx63a0x4jIZxXn23hvHV6/nMy6NHAg53X3G1bRxdq5pzlKBi4nLnRWwFf
	F8iaStR9l1VtkGvyW4Y6BtM5UdTBmw==
X-Received: by 2002:a05:6512:1384:b0:5c1:7da5:7171 with SMTP id 2adb3069b0e04-5c1bc844a07mr10352910e87.56.1795980961531;
        Sun, 29 Nov 2026 11:36:01 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:36:01 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [PATCH] serial: samsung: Handle clock enable errors in noirq resume
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034086.2.8243056622030752053.pattern-ext-118.18@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113605_770932_33E9047E 
X-CRM114-Status: GOOD (  13.80  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Exynos5433 TM2 and TM2e, the audio UART gets its controller clock
from the audio CMU. If the CMU is runtime-suspended and runtime PM is
still disabled during noirq resume, preparing the clock can fail with
-EACCES. The S3C6400 resume callback ignores the error, attempts to
write the interrupt mask without acquiring the controller clock, and
releases an unacquired clock reference. The clock framework warns
when the enable or prepare count is zero.

Return the clock error before writing the interrupt mask. If enabling
a present baud clock fails, release the controller clock before
returning the error. The PM core reports the error and continues
system resume.

The drafting input was the source
review of the noirq clock failure. Verification included source
inspection of the clock paths, an ARM64 Exynos driver object build
with CONFIG_PM_SLEEP=y, checkpatch, and git diff --check. No runtime
or hardware reproduction was performed.

Fixes: a8a1781b8726 ("serial: samsung: enable clock before accessing interrupt mask resister")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/tty/serial/samsung_tty.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f993e21..72018a1fbd87e 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -2103,14 +2103,24 @@ static int s3c24xx_serial_resume_noirq(struct device *dev)
 		switch (ourport->info->type) {
 		case TYPE_S3C6400: {
 			u32 uintm = 0xf;
+			int ret;
 
 			if (ourport->tx_enabled)
 				uintm &= ~S3C64XX_UINTM_TXD_MSK;
 			if (ourport->rx_enabled)
 				uintm &= ~S3C64XX_UINTM_RXD_MSK;
-			clk_prepare_enable(ourport->clk);
-			if (!IS_ERR(ourport->baudclk))
-				clk_prepare_enable(ourport->baudclk);
+
+			ret = clk_prepare_enable(ourport->clk);
+			if (ret)
+				return ret;
+			if (!IS_ERR(ourport->baudclk)) {
+				ret = clk_prepare_enable(ourport->baudclk);
+				if (ret) {
+					clk_disable_unprepare(ourport->clk);
+					return ret;
+				}
+			}
+
 			wr_regl(port, S3C64XX_UINTM, uintm);
 			if (!IS_ERR(ourport->baudclk))
 				clk_disable_unprepare(ourport->baudclk);
-- 
2.34.1

