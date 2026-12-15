Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46E7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jOy2AMU7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFtCLwuq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=; b=jOy2AMU77yRb07Dbb7Zq5l8uIQ
	1efLsznm19phA2nBF1vdoeJFSNj/6Lb30XV2BH0z6QkNNaEwLUbcnUFCJxFGrp6lCcJG1SvsmLNHm
	3Hur+YblXiqjRXtqCNBYjGnz4+mCWvI475so2rn9YNMgKNgDUn2ZfUHNUYutSUefWiDcm0AcnY76b
	8zNCOf5KFCXuj81Ri2aJG/lP8gFJtw3Kngc47P6jP64nLfLTBGU0MCXWUWRyXQRrwc6tPqBRX4f8q
	HpNn28yypa3TcUU7wrl7CbDREu1GJJ9l2mReHgULi09Vab9HKr5Kl37ick5n4CfZA4/QEbyKN/rUI
	vd9Q04bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbqt-0000000BpGo-3h3m;
	Tue, 15 Dec 2026 23:22:35 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbqq-0000000BpFq-3flg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:22:34 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so335197f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376950; x=1797981750; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
        b=SFtCLwuqOIEI54I28pbHVHxFDMhaHwpy8jOa+MdOQ/7VVNKmgAkwzXD+a8uN0kgE5d
         8u5qTM7T//ZAkZxRBCNtAx9ly3mE9xr4P5XwC9B+cdVmvTp91S2+8giBvhR5Kcd2NLrx
         ozKrKvVyEPtLg6nk2+QFYU02vXTOP7rTqD/eKTpSqDZJBw3POPOWMpm906LHR4rtKnGC
         Lvz0hdxrtNeSEdWW2oz9XTar1bM+nNL8RSh1DjetoiNJHBzx3QO3fPZEbw28ep9uGgom
         If5JjT2i2pQOzN5lzFwDEOIXK9ZdP1SOBRjx3GN8HHDMFCHIN3pHwnYPewSFntOQuBgO
         u8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376950; x=1797981750;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqkFkDfOugtiLBdmheR2PDKYJWn88ZecZcPF37hJ8Yc=;
        b=AB2tV6dXZ5VzGwjJgcKv7vrW5JXO/cDnn2mwCalCORT8q3+2FPsT3jpFq1fPrmT6WY
         j1KAtVoJFvvV3LTejN8WZ6IALrahvN76RYErN5jOIT97bCtKVy/anLWOtSG07243V6B6
         LcupxVJDDvbzM8K03YZKCt6iTUn5yHsOd+E/qWPdx+zRXcTo7Matry/JkGuvmNQFtUlU
         LZozAaHkDqLhxhvcDijV80jEPvHNwsLM/WXw0lPjcWS1Fh6lO1f03rB6PY1nWFJwkCud
         Qlglkcnsov76UEpaPEigkXh5473HFzf5SDdUao6SjVTw2uh1STe+Fg+7tt/lM7H9I5Av
         OVxg==
X-Forwarded-Encrypted: i=1; AL+hErFUP4QyforWIg8SJZUZPnLhsC1ELxbPPVKaNcK9xCnG9I4pncg2xnc35B07bxGeRe8l6mnJQCQw0pJftKzPlekx@lists.infradead.org
X-Gm-Message-State: AB4q+uH9L9uHgOWqYzwWw2Nmf1e6zY2nJ9Ws+P7lPELXUqgXataYyKiY
	HUOo98HjEN6gJTE0xgPdTb2tV2WLTdInTcmZFxfvzvqL0LbO/lqbvbaHIv3sRCDs
X-Gm-Gg: AZFdTZdQjn9P8rlzrE44eHX5KhrwSObrZ26rWFCPPmR0OnSz2gX4vYW66QFABoop/+T
	pPWTn7JU4z29LmKUdO/KVQ070IKRJd7LLjfJPi5xiPTfsNou+r1CX9Z+A6pXzXngC9o83ycecEt
	0HwKhhbhMiPFcjBgZPXD5JppR5r1L443ZZoGgJIdu9T4NJjYMP8dysXhZo29TLhikpSmrtma6vP
	2njZxs7L5Jk1lg/YehR17e5yI/dUTPkKM1W1eM+VLTN8BLqUhXD3C8dBKQt7IQuBU5ceJ2qaqRY
	OESaaD26HJlLciJXVDKI2z4zIdB6DD143xiLeCeqAIwpMz4XCaPeBDLYyrEYJNmV/qQfGEgwpd/
	MM470lt2Z85zBeHlGPkTvDlatB/JfIz8aFVkC2RmL89mhCQeeyyQRsbP+4WHmfbbOawqUjukOQs
	YbZ2+Y1o8ejD6vVaHMV8X6OnZ1E/TLQnjdMESeAUloX78OGBc/2eySrq8BWIgDjFkz7zx/YVc8d
	lC4ShjJ0JDny0kR0KI8ARAOwKNI3D2/4Wd0Wb8AgZblWGD1qATu/HdH8rCmNbqk0huyJuhducE1
	5natIqMkIlM8rtbJPxJcoOSWCUk+12O3Q8BoEYiQWbSGJ8N+O0LMlnIOy7TJ4kHh2g47v9il3KZ
	v2fY6ouMPiYgXEmIC/J5fSIHbcIznCD6aSFyygtuU2mvj3WxEKrKiSXYuGsTwGePgJwxiZNNqSY
	ECmny4pK+7oJoKpkW+gxoSdVqV
X-Received: by 2002:a05:6000:1445:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4ea7ad5e69amr745351f8f.3.1797376950488;
        Tue, 15 Dec 2026 15:22:30 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm1559812f8f.39.2026.12.15.15.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:22:30 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
Date: Wed, 16 Dec 2026 00:22:27 +0100
Message-ID: <20261215232227.2415847-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_152232_928012_2C3B9CD0 
X-CRM114-Status: GOOD (  18.67  )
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

On Intel LPSS, the DMA channels of the SPI controller come from idma64.
If both drivers are modules, spi-pxa2xx-platform may probe the controller
before idma64 is loaded. As it requests the DMA channels only when it
probes, the controller then stays in PIO mode:

  pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO

This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
idma64 about three seconds later from the root file system.

In PIO mode the interrupt handler can't keep the Tx FIFO filled. On this
machine a loopback transfer takes about 4.5 us per byte at 5 MHz as well
as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. With
DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.

The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
mode: it drops the end of a reply that is read with pauses or at less
than about 4 MHz.

intel-lpss has a soft dependency on idma64, but this has no effect if
intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
with an LPSS SPI controller are probably affected, too.

Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it is
loaded first and gets added to the initramfs, too.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Tested with 7.4-rc5 and the Fedora config on a MateBook 16s: no PIO
message any more, and the reader works.

The times per byte were measured with spidev and SPI_LOOP, 4000 bytes per
transfer (PIO forced by binding pxa2xx-spi.5 while idma64.5 was unbound):

          DMA      PIO
 1 MHz   8.06 us  8.02 us
 5 MHz   1.63 us  4.52 us
10 MHz   0.80 us  4.47 us

The data was correct in all cases.

 drivers/spi/spi-pxa2xx-platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-platform.c b/drivers/spi/spi-pxa2xx-platform.c
index f59079824520..f58c67b8d047 100644
--- a/drivers/spi/spi-pxa2xx-platform.c
+++ b/drivers/spi/spi-pxa2xx-platform.c
@@ -215,4 +215,4 @@ MODULE_DESCRIPTION("PXA2xx SSP SPI Controller platform driver");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("SPI_PXA2xx");
 MODULE_ALIAS("platform:pxa2xx-spi");
-MODULE_SOFTDEP("pre: dw_dmac");
+MODULE_SOFTDEP("pre: dw_dmac idma64");

base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
-- 
2.56.1


