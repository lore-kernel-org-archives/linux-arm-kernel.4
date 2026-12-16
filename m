Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BABD606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJS+iuwI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGMpTE7n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=; b=mJS+iuwItGL/xK
	z2q3BmsSwcGDN+E567Vyh1U1OgvbVBNbzfoqO3PP393zp1E1QG5cA6+YK4uUhkc7H+hyxpHHzBcfq
	WwOMd38e/xMYS+I1SXpIJry2sG8qS5A4Yg3lGVXWvVfHe2UBrBiG1biFq+9Yl+kpdUxG9y+Ao6QaF
	hdfGnKiOqWivuavr3llNzD9czGWkpp5urec//E0q/ORnBUAlmR8gpXziGu+GeZctPJfCqbsDKF1CZ
	PSFs9t2xi08RNhaufXAxlnrNSCKLAi71DaKctIxJtSWLMJZMjQm7gmiD2NvDxFcowe7kiGtj3uG3L
	CXD+kpIhfB7yI/x2NS6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkws-0000000D4MT-43jH;
	Wed, 16 Dec 2026 09:05:22 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwg-0000000D4GH-3igF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:05:12 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14184405e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411909; x=1798016709; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
        b=eGMpTE7nnpXj38zwc6xdAU0QaLBfhlrxZGjUZjtWWEufgTPpso/sPPpDbEoAvJmXcV
         t6d32/M7STOTvknRZggVuOGHA1ok+ayPIKsIb9D5k1HsWACiCzi4fYP0VUwjopkGnTJ8
         gCBOOTnARsXpNIxm2KKk0sUp7rvjUrMpnB+oYLrhuHuD35idF26tHzBJI5X4whxgO2r6
         XnEGxJjN6NVzFt2piQWhqliNdmHvulX4W/gWwrc8O9Nd4TOHF6nCfE7dvbarkQlB04fw
         tC7V7b+rgKcVYJMwuvrhScxYwDgMX78Xsx3/ZED0wgON2XxYUBBDndAuEPFfIfxVtEFG
         fySg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411909; x=1798016709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pThmefox150aAwFn0t79LutWxItq1jXtvOzsUPmXcd8=;
        b=aA+B9M0wikmwRfY2d+QHQPgju/4VMBTQxw8Adfh2KRu9OmDXBTiBIk3tYGFWxsxweF
         2AqYGGRLMn7l2KlscyziYMgdZjRBLMajzogFggbIu3pndfPc9N/qKmnVlzh/HE90xPQG
         p9xhFMT+J/p6bHRStNWEWGgrFJU2bqtqjVib7VNJOMDTKFOOPjd0MsMWgP+klb4KzMzb
         TjvRf0awgSkydvrukrhnBeaOTcz9Ms/+g9kbpZNer6GFTEnSGJDBhR6KbrLNTgkaYOhW
         nKFeeHJK3lDn3FC3O6QrGrR4hWpZN9kikghobSiyHLwlBpGGzLgM9fUF6PSMiYczNz0a
         6GtA==
X-Forwarded-Encrypted: i=1; AL+hErGskO9+cECaGCnVSdpSjuU5ZarVecmkng6x1JRjGu5skMqrrVJIzaQr6Mdmf+CAYhwjQrK2eDPYH8Uk67BTfSG0@lists.infradead.org
X-Gm-Message-State: AB4q+uEezFotgpkCG9b7J2ikg9br6tu7OmGwEnDLPVEHlkCyYE0qsI8g
	FT50absk6sRG0TrehS2qy1wUHkiO4huUKIXxWfE0WMyAdRF1n1d2PvggBF3sPw==
X-Gm-Gg: AZFdTZeDy8PCo74vUAMRcgNKha0jD3YdlZvDR9M05yFfR4Rh+tfjHvpVdWuBUe5FFLA
	JU/OOpW91+EeOXFdvTQPgwY1c08z296R8t1/YjKA9rzqlqizQdWu5gQEulD1q8/3d6Hr8d0Mzt1
	i/yQuqkClPrLvKrkRHvYmRK0qaKceSYMatzU/V9K1so08HIVoPqEuJgszkXSFLscnxrBoaciSNx
	pAkosvKdtbYDs7lMi1Whjhfoj8FQ/OHzdZDNfWC1b/ehoiG/J334VBs03syepaxNIQnsmmIvvLD
	kCy7Tvi6lSLYrkWEELtNRpHD9SMF0jO5WM6IOq5/9UruYRVYondA3Jykxv5+5vce2ZNU0YemqyD
	RwtSUXCMH1q5ymJVCFS6VNHvMHznrXYWrtVFwt09rLIrEhuQOfTy1e4/xnfiZ6hRxK0QJpDkXmn
	LoaqiH7fUWV34aDAQqvWY+IQArZ5b9fY6WRTqFT4eJqnNgD01KbuOyGEomtITofwuXHPQK1Fo90
	c1WQ4hxbLEp1oiDUFhsTWvouPcV+9ftfgjpoHpuUyhHVmgJenuh8XMbyhIH+jhAGdUfsrauwSlD
	1KwvnFdzLpt4EdzZQrzuYN8ekpzSo/mx0kXBRqiTvihQ8LcWyi6LY1LgoA14hqyROacet13Xnvs
	=
X-Received: by 2002:a05:600d:b:b0:4bd:88c7:f604 with SMTP id 5b1f17b1804b1-4bd936cc60emr24615615e9.24.1797411908963;
        Wed, 16 Dec 2026 01:05:08 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:08 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/4] spi: msc313-qspi: Read back the window setup before using the window
Date: Wed, 16 Dec 2026 10:05:01 +0100
Message-ID: <20261216090503.1033030-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010510_959040_B7EFC8E9 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A window read takes its opcode and bus width from the QSPI registers,
which the driver writes just before. The writes can be posted, and the
window is in another region, so nothing makes them land before the
read: the read can go out with the setup of the previous op.

Read the mode register back before reading the window.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index eec3a90b471d9..8dca04e84f582 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -232,6 +232,8 @@ static void msc313_qspi_window_read(struct msc313_qspi *qspi,
 
 	writew(func, qspi->base + QSPI_FUNC);
 	writew(mode, qspi->base + QSPI_MODE_SEL);
+	/* The window is another region: the setup must land first */
+	readw(qspi->base + QSPI_MODE_SEL);
 
 	memcpy_fromio(op->data.buf.in, qspi->window + op->addr.val,
 		      op->data.nbytes);
-- 
2.53.0


