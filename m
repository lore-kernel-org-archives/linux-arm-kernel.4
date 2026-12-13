Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB3B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 23:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xfFF8Q8r;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=T8y7Q/2N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gm2c2Zwo+rj5e8Dz+IFUA8fIwvBNUQHiTktrXxlfMdo=; b=xfFF8Q8rSSlYg/
	tNFzkqi3W5DZQRrBcuRpSyt8A021PXGHNlKFJP60u7dFOb6wJp2HJb5GxNK79T6nr/7FFxOrJii/n
	zwhEfRJh9N4jRnETD8m2QxVdJwaqfUuSxf6W5Kp2iNT625R+JDwlSjBUgy/BTlbGmqyn0OpB+hCUb
	Nx3ENvOhEReQO2kQesrtxdaXEuhzhAF92HNH6Ydmcs3FCC/aMDC1Rl/jBcMuvHFBRnb/Hnx3/yxju
	uBl2ZRqFfGQQjCNJlMVSWt7eyMq1r40rhIMmBxTrnSZAoYGg8hHzsfyMmXJQcj4moR9zOw63PNpKw
	bPd0IONc/60sIb10iurQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsmD-00000005q4t-2bGl;
	Sun, 13 Dec 2026 23:14:45 +0000
Received: from mxd-1-a0f.seznam.cz ([2a02:598:128:8a00::1000:a0f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsm0-00000005px6-3krR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 23:14:34 +0000
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 2a6cfaf1d498485b2ae274e9;
	Mon, 14 Dec 2026 00:14:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203665; bh=gm2c2Zwo+rj5e8Dz+IFUA8fIwvBNUQHiTktrXxlfMdo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=T8y7Q/2NrMvN7LKsEQRfPLBBa2YUfLZBQEsvTAq67EdmpNdHuyhzDpAeLdTTkrr2S
	 nM9KKecYabOCeFpDUu/BdHWRUXXInM5CIu4icGJyVuhomVh8qFBrkbfsNlV1tY1aWc
	 CtYcGzIPwXhm3ss8i0X4s9gnSfqU6AL8rn6mCJTGPoMO4vP67SWacwkp1H6wuALK/l
	 RNQeQj0qCGXqgvW4i3b5CzB8fNsh0KricgFWgc8RgCUtmZVireAcLebEQw/Zmi/y3Q
	 9ymjDGsUCIN3ntsOLM7OnZ0zazPSobaoPEjh6nEXhONWkhMl2FaJ0mb3AB4V4ag8GG
	 8olTbajn1HeDQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id be174ab8-ba25-41c3-b79b-248a2016f5f3;
	Mon, 14 Dec 2026 00:14:03 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] crypto: mxs-dcp - Register only the hashes with a software fallback
Date: Mon, 14 Dec 2026 00:11:28 +0100
Message-ID: <20261213231310.397182-3-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213231310.397182-1-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_151433_079681_B03BBF91 
X-CRM114-Status: GOOD (  10.92  )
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

The core allocates a synchronous fallback with the same algorithm name
for every hash that is asynchronous or does not support requests with
virtual addresses. Without CRYPTO_SHA1, the allocation of a sha1-dcp
transform therefore fails with -ENOENT, and the same applies to
sha256-dcp without CRYPTO_SHA256.

Register a hash only if its software implementation is available. The
driver does not select it, so that a kernel can be built without SHA-1.

Fixes: 04bfa4c7d511 ("crypto: hash - Add HASH_REQUEST_ON_STACK")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index eb6170b90deb..0034be2be359 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1178,6 +1178,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
+	/* The core needs a software fallback for each hash. */
+	if (!IS_REACHABLE(CONFIG_CRYPTO_SHA1))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
+	if (!IS_REACHABLE(CONFIG_CRYPTO_SHA256))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
+
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128) {
 		ret = crypto_register_skciphers(dcp_aes_algs,
 						ARRAY_SIZE(dcp_aes_algs));
-- 
2.43.0


