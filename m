Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32039606A693
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k5ShLKws;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5nbM1Qm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=; b=k5ShLKwsT4snwf
	4xnyk39m50gvv8uC/gEojJlpug5eJ/PTLqEtrjdgBQ1IEdHdXvHeCov3wo5hdkoE6pY+q8REF+cqB
	Ofx2iZ7PRwA2XyltXU+cenV4o0/fsYqs41lSTvzSqAlDEgJ0CNt2aNzGJs2+j3CrIGXPR359KwxfD
	4kv6OVx8wf4IFOzJbh00zZ/j+3VZdTigMZiB/RFeuFK3VdkVhFob9WsCEdwQoaDS7JLWcnRilQtRr
	Y+yBix3fOQWH+CvcWjADnyAqJUBvXXN6xVB/vLkhE4Qqi4syY8HisMrQPBCy5vQoenBd2bt7WGEor
	RiU4hWTw5bXLreuyTi5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwt-0000000D4Mi-0J3l;
	Wed, 16 Dec 2026 09:05:23 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwi-0000000D4Gq-0ry6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:05:13 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso14913795e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411910; x=1798016710; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
        b=c5nbM1QmPK8p83iwv+2kMXRPNGqGN2iaecmZmoWVPlayfpOwqlQHBjP2pSYVRIhcRn
         fRS4amyxNA8eGzl3DGhjF7aT6lMD23gRfB8no4onyN6kci+ylse1Qf8xTm14w7f3rKlX
         LwjBxmdVPs8VWYwpr93yE+MwYBMAXBGQwzzwtZATWDWEOZuun5lxIeVAaXH99fdUjuZv
         eSUrveDmE34sJZqf4+K4trgtxM6rXYImGnltYQOESfb6Cec+/hxDUTPhaHEoV9Ws1JsP
         XOW6OCP8quPDg350wPZCc6LO5/wqO6TuaeswfL/p6huc2i1fKMsbQPE+eL5s50MznF0y
         fFXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411910; x=1798016710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
        b=rrc+4VwzTBhUWQs9Idv50D0Mcrgy/EQ0xZsfZVYQE2FYVxFBrLZNhxoADQU1eSmqsp
         eYFD9hRZ43w9fmBjF8qbNABXgQCrxJYf5rIoYYO6Nl5WT+Zpy/oaaTm5olqEJZSayMYu
         qkhkQ8GDgsbac/xwtuA0OXHlModt0tBHsExHZ+D2AA7LRko8m2qc5qLJkKR2Jyg3K1aG
         FP+xiIXotLVpUMto98MrEV94gkfLPxBar9TVY0Jz3XcOTr1Cm5pz6gKIadQMDmrOSY6E
         0/pFdqEVnhh3ZUFlKqG9m+CTuAuQaBcfICJsmB3NcYiQriQrk0zzABbHTgL/mWt7C/oF
         N4JQ==
X-Forwarded-Encrypted: i=1; AL+hErEMY/a4xtWsk6ANhfZuoOWkdvBDjC9wo/dInXP12m8qZKYrSMWmkqhS22LSs23IjJbDoK0yTIalsbOhmDnJ4OkU@lists.infradead.org
X-Gm-Message-State: AB4q+uF0J/XOxlLVozTS/F1+joVa78qf1wDaAuzOOUVIegvnVsZkT2KA
	bhjW+a8Mjuynx2rW38aq/cAVi/FZGFnNb7n3J2kaecSMGPv5jD2L/Vjj
X-Gm-Gg: AZFdTZfDUdRGHEBxGGUSv2PTntaVOv3lp/N23LDGF5qkZCbUn1h3AkE/Ow2jU5tv4Gc
	lGeenDvWSrpFqH0ng6+pDFpzpx8wyM/JrwV+L4IfcYBiG8Soo8nYgkeLIJeiBEAsMCNY6j4iCYG
	afzzYM/U5xZ2MJlkheerBN7gyrlw8i5VsNfsQDiX5HyVdx/vYglyfinmeXVjXZoG+rVuPU+YZgM
	Po8k4pJv8Duc1AiwCXWN/tT8qLUIkxIw7q6VO4n8hyXD5pSEX0sveqXFF6Xn+B5O4aJ2OJBIh50
	hTZAbixumcX2VugpGfFMYFZ9J5Dfp+3xY3pjdEDUIvuQeYmvLWBiXkKkb+sQBb/chYwvUgxi2gg
	YVzcwIgeMNiyPTsrvS3IIhB18I5lihEp+qyIFMv7cTwOvleNoQV2aRK9LbhnS+ZRb0njki7tW0K
	vGMUqQmF8BWqyl71pBfgQrJJDWr4TyZG0wkwgJNotix9HMqTe0Vj5NA94dz2yPSbdz4VmHVg4io
	tOXT8tfhbabDBZ3HXJMdlRQ/8jInEr6ad+M/YnKDDys6qGydJ7tNqxfTylXP0XfkfFFxtpFBL1N
	f0yvmoqkYh1z81mKfm8FBB+8+07LZ6tdrn8uMjLDSiFuC68HI3SX2ii4cVAVH0Poz7wKxA9s8cc
	zQ7TLZw==
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5583 with SMTP id 5b1f17b1804b1-4bd936c9750mr29083635e9.30.1797411910162;
        Wed, 16 Dec 2026 01:05:10 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:09 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 3/4] spi: msc313-qspi: Refuse dual and quad reads the window cannot do
Date: Wed, 16 Dec 2026 10:05:02 +0100
Message-ID: <20261216090503.1033030-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010512_364376_AE2C165E 
X-CRM114-Status: GOOD (  19.11  )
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

Only the window reads on 2 or 4 lines: the FSP uses one line. But
supports_op() accepts a dual or quad read op without data, which is how
dirmap checks its template, whatever its address length and dummy
bytes. It also accepts one from the address it is given, while the
SPI NOR and SPI NAND cores check a read op at one address and then
send it at any address. When the window is smaller than the address
range, a read past its end then fails with -EOPNOTSUPP, instead of the
core picking a single line read op at probe.

Accept a dual or quad read only when the window can send it, with or
without data, and when the window covers the whole address range. Also
refuse such an op in adjust_op_size() when it does not go through the
window, rather than cutting it to the FSP buffer size.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 40 ++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 8dca04e84f582..0c435f0a9dae2 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -182,21 +182,34 @@ static u64 msc313_qspi_window_end(struct msc313_qspi *qspi,
  * Each CPU access sends a new command, so a read cannot rely on the chip
  * select staying asserted.
  */
-static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
-				     const struct spi_mem_op *op)
+static bool msc313_qspi_window_can_send(const struct spi_mem_op *op)
 {
-	if (op->data.dir != SPI_MEM_DATA_IN || !op->data.nbytes)
+	if (op->data.dir != SPI_MEM_DATA_IN)
 		return false;
 
 	if (op->addr.nbytes != 2 && op->addr.nbytes != 3)
 		return false;
 
-	if (op->addr.val >= msc313_qspi_window_end(qspi, op))
-		return false;
-
 	return op->dummy.nbytes == 1;
 }
 
+static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
+				     const struct spi_mem_op *op)
+{
+	return op->data.nbytes && msc313_qspi_window_can_send(op) &&
+	       op->addr.val < msc313_qspi_window_end(qspi, op);
+}
+
+/*
+ * Only the window reads on 2 or 4 lines: it must then reach every
+ * address, as the FSP cannot take over past its end.
+ */
+static bool msc313_qspi_window_covers(struct msc313_qspi *qspi,
+				      const struct spi_mem_op *op)
+{
+	return qspi->window_size >= BIT_ULL(8 * op->addr.nbytes);
+}
+
 static void msc313_qspi_update_bits(struct msc313_qspi *qspi,
 				    unsigned int reg, u16 mask, u16 val)
 {
@@ -249,12 +262,19 @@ static bool msc313_qspi_supports_op(struct spi_mem *mem,
 	if (!spi_mem_default_supports_op(mem, op))
 		return false;
 
-	if (msc313_qspi_is_window_op(qspi, op))
+	/* Also for templates with no length, as dirmap checks them */
+	if (op->data.dir == SPI_MEM_DATA_IN && op->data.buswidth != 1) {
+		if (!msc313_qspi_window_can_send(op) ||
+		    !msc313_qspi_window_covers(qspi, op))
+			return false;
+
 		return op->addr.val + op->data.nbytes <=
 		       msc313_qspi_window_end(qspi, op);
+	}
 
-	if (op->data.nbytes && op->data.buswidth != 1)
-		return false;
+	if (msc313_qspi_is_window_op(qspi, op))
+		return op->addr.val + op->data.nbytes <=
+		       msc313_qspi_window_end(qspi, op);
 
 	if (op->data.dir == SPI_MEM_DATA_OUT)
 		return hdr + op->data.nbytes <= FSP_WRITE_MAX;
@@ -278,7 +298,7 @@ static int msc313_qspi_adjust_op_size(struct spi_mem *mem,
 		return 0;
 	}
 
-	if (hdr > FSP_WRITE_MAX ||
+	if (hdr > FSP_WRITE_MAX || op->data.buswidth > 1 ||
 	    (op->data.dir == SPI_MEM_DATA_OUT && hdr == FSP_WRITE_MAX))
 		return -EOPNOTSUPP;
 
-- 
2.53.0


