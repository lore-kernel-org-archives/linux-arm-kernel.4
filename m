Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1119606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GM7YfOKS;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=bnY5mV58
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lbeHAxg79sa0wlgC8gKkjTRJ7XWG3ZpHuO85qDqYcGY=; b=GM7YfOKSMvJqCq
	zszZE+Yh3WQ6prMR6+QkpbB57RkCd4VzQSGXlnO8Sn3hz2F3gS2nqf/OSksB02uaJEkp03JmxymJN
	7cUzMl8H83L2uvBC6VunOYYwSgKIBs3W+ss7GgQ57h+WMPnyLlMSSP4hsGA8KsmQdsZMzBwnrd9oW
	hdRluOPWN4bxQBAwiWxpLqVFksdtkDH9HNCmdn8eAGOQzFKvOLGNhVrjqgyfU01zjegXRBg+iUsPS
	+/lbPtKXjqAMAeXyS1csZa9f3FUwNczFzmFVddNBQ5sxPSOq54eOnXBQEgfT4BMIs2TpKD97K//bO
	FUhA9wT+1OrZr+HrJYeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM9Z-00000006gGc-0QZA;
	Sun, 20 Dec 2026 19:01:05 +0000
Received: from mxd-3-711.seznam.cz ([2a02:598:96:8a00::1200:711])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM9V-00000006gEn-0cug
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:01:03 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 7f7d92fe818920547ff31ce6;
	Sun, 20 Dec 2026 20:00:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793234; bh=lbeHAxg79sa0wlgC8gKkjTRJ7XWG3ZpHuO85qDqYcGY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=bnY5mV58CicN9pCun+/6sQ3nioC4RdRJR7tOyAzHl9O3vZxiL1rGa9s1PkrbJaunW
	 VJZ7ozUhnDEk5ZSmRXx4FJ16PnwJPIKsLPJpK+YVb4CyUJwxTPTiSaeGpAJG/CHiOF
	 XIoBawMhQA2Bul6h0udi/Ih4nAsTqGwexIUdRZquvk0NiQk2lxLMkZuE2Ca+GpW0uH
	 XkCkcPy1gfMgTChw0CsdcKR6F2wL4JPrKwf6OWmuivJLj+QuwNjZukPay5Jiue8BtT
	 GaTUbXkuMt1gAk6Ha2N9ORTlc6z9KAW03fyidCcJy7N4SFBEm0doRJmv3iuvS6T830
	 m24iN4BTtlOKQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 737bf6ce-d0ce-4c34-9384-4363a60f6687;
	Sun, 20 Dec 2026 20:00:32 +0100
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
Subject: [PATCH v2 1/7] crypto: mxs-dcp - Do not submit an empty bounce buffer
Date: Sun, 20 Dec 2026 19:59:59 +0100
Message-ID: <20261220190011.313877-2-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220190011.313877-1-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_110101_919798_2BE4D02C 
X-CRM114-Status: GOOD (  14.90  )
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

The data of an AES request is copied to the bounce buffer, which is
submitted when it is full, at the last entry of the scatterlist or when
the length of the request has been reached. If the length of a request
is a multiple of the size of the bounce buffer and the data ends at the
end of a scatterlist entry that is not the last one, the full buffer is
submitted first and then the empty buffer once more for the next entry.

The transfer of zero length sets last_out_len to zero. The CBC
completion path then subtracts AES_BLOCK_SIZE from this unsigned value
when updating the IV, so the IV is copied from in front of the bounce
buffer and the request returns a wrong output IV.

Submit the bounce buffer only if it contains data.

Fixes: fadd7a6e616b ("crypto: mxs-dcp - Fix AES issues")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/crypto/mxs-dcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index b0e21aaeaac0..b418811675b2 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -375,8 +375,8 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
 			 * If we filled the buffer or this is the last SG,
 			 * submit the buffer.
 			 */
-			if (actx->fill == out_off || sg_is_last(src) ||
-			    limit_hit) {
+			if (actx->fill && (actx->fill == out_off ||
+					   sg_is_last(src) || limit_hit)) {
 				ret = mxs_dcp_run_aes(actx, req, init);
 				if (ret)
 					return ret;
-- 
2.43.0


