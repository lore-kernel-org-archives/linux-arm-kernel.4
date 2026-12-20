Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97330606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XtU7Q93/;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=GwCVbIff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3n+9gwdKmbau8wSe+roseh3NMQHx2k7HpddJ+zOJSOk=; b=XtU7Q93/F6dAMp
	ruD3snyTY+M/ZFBVunHDG4jaxHB+i9czG8PaI5j4GBE/fPgExexEK5jS/hwv1JxOxHHlUgwNIIwk/
	Tq1Vpx9bsA2ntmxcj3/yXBdj3uB0Df1NmqyIrR8YT5ELbvoOzH7jSxMFchrvxe9trmTfgvK9/kdA3
	NDXizn3cus0H/VfClBj5t+nWDNbfFvEQEvJyv3ACZvL1TJSuSdGEnjmkUW95izm3RSn1R7+zQH3xv
	pw6RYO/qJWZR3Cu/SqbJS2LDYk4MwOFIQqd4Is2f8VP6oQSkG8uOd8HHgSS+Uctw8toI6P8EHjF9K
	1rgH7yYnJXBgMUBHLAfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMAN-00000006gkX-2ZlC;
	Sun, 20 Dec 2026 19:01:55 +0000
Received: from mxd-2-a10.seznam.cz ([2a02:598:64:8a00::1000:a10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM9m-00000006gKh-1hYO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:01:19 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 39aacba3c75e7909392445bb;
	Sun, 20 Dec 2026 20:01:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793270; bh=3n+9gwdKmbau8wSe+roseh3NMQHx2k7HpddJ+zOJSOk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=GwCVbIffThFBPIeEBo1cvYFKZBBTjii+MDlOqT5l7LaunIUA7OARK0wg6VSIyRK4k
	 U+7WYOXwnv9QUNXgr72jWD+LOLRihJSg4OaL1K8w4Irwvfi+c5E+XfUHR+N6MqqY2l
	 AU6y+1Khme7BMAA6B4H2EOp2xNmcggbPi+0ETuokm23Bc/8hFDYOKwvpu0LqHdgfbV
	 yelwEv2R5Fk01sf/6zlK0lcnvFyZd1PLC8ua1FdlMDOjMTK0HgzLpL1nxUiSe+bO7n
	 yLsqUK611bM7ImWncaajqIeqDPaIC0xPgmQJxSq6/nzRStKWb0+VhTRnb+x/Zg8nno
	 URICdOVxkfmJQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 2fb3f809-54df-4313-a88d-5d441ef26063;
	Sun, 20 Dec 2026 20:00:35 +0100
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
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/7] crypto: mxs-dcp - Register only the hashes with a software fallback
Date: Sun, 20 Dec 2026 20:00:00 +0100
Message-ID: <20261220190011.313877-3-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220190011.313877-1-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_110118_592695_756A4564 
X-CRM114-Status: GOOD (  11.47  )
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

Register a hash only if its software implementation is enabled, either
built in or as a module, which the core loads when it allocates the
fallback. The driver does not select it, so that a kernel can be built
without SHA-1.

Fixes: 04bfa4c7d511 ("crypto: hash - Add HASH_REQUEST_ON_STACK")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index b418811675b2..c329f275852c 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1177,6 +1177,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
+	/* The core needs a software fallback for each hash. */
+	if (!IS_ENABLED(CONFIG_CRYPTO_SHA1))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
+	if (!IS_ENABLED(CONFIG_CRYPTO_SHA256))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
+
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128) {
 		ret = crypto_register_skciphers(dcp_aes_algs,
 						ARRAY_SIZE(dcp_aes_algs));
-- 
2.43.0


