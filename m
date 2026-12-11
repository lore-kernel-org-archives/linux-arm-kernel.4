Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEBE606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cou6v1ek;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWhSHlZy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q38R+ixqeEOkWgePuTvJHuS2hCL5g57IClbdmUqAc9w=; b=cou6v1ek0TLpTr
	u9n3pNUc3ZbywXFP3XY3hWDnclwZ0FtFTrZ1tB6bdibfHIm3J+0R+8Pe03tK6VBKYNwsfbG6a85l2
	xmrOgxSO3GJaJ76EA1vMPzPnV5bJ4s/KlsRbMQsB8ukvTenEdQD9E80dYNB46wI2hcDMe7kxHsG8u
	kIlWNk39/I7xIsUG4GvhNzE8hUZOS2/Mf9HF+AQOcG7gsJSKt1t06TpCNNuWe+SoPqJj8RDmnI6A0
	pPipvnZClpeq4fv9CkuSb8iKAJ6hCzEmLEiUwB3KgbPzM1n7C0HYrKchSfAxFKaSySQH23Zi1HlxZ
	sBTFwKECCILJMG4TQVjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Dk-00000001PpQ-1CKH;
	Fri, 11 Dec 2026 17:15:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Dj-00000001Pot-13WS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:15:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE1B1438FA;
	Fri, 11 Dec 2026 17:15:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0476F1F01565;
	Fri, 11 Dec 2026 17:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009346;
	bh=Q38R+ixqeEOkWgePuTvJHuS2hCL5g57IClbdmUqAc9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NWhSHlZyH0FQ4hw7MnsxZISFYe+vV+9KKreZU3/HbGERH9JHHBCfmdoI57JCiVkFm
	 nIqA/z/iYIlmkseoMp+NmM1DWHOr8i9HP2EsVePZlLMIlvjwbCseaZgBc0XiVMWb9u
	 bpxWBHdPsvw7QEq9rAUknpaQGlmHs3TS6crjVgTG+HBWEeSSPcfr1MIrnTYsIcsre5
	 S96S5BmMCGCF5NgrSmEKq4QdOsAQaiq7oU+6uyX1+sDvUow7vXwEnXfUw4Pil8D2Uj
	 OLAbAjPsbM1djZq73cKgPtyQmG74w1h6vSnktluLH/q9k4xMkvXDhRui4EYXy3s4pC
	 pco08P0gv+T7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Thomas Huth <thuth@redhat.com>,
	Dhananjay Phadke <dphadke@linux.microsoft.com>,
	Johnny Huang <johnny_huang@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/12] crypto: aspeed - Use software fallback when cryptlen exceeds DMA buffer size
Date: Fri, 11 Dec 2026 17:14:09 +0000
Message-ID: <20261211171522.144882-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On AST2500, aspeed_sk_start() copies areq->cryptlen bytes into the
fixed-size coherent DMA buffer crypto_engine->cipher_addr (sized to
ASPEED_CRYPTO_SRC_DMA_BUF_LEN) via sg_copy_to_buffer().  Because
aspeed_crypto_need_fallback() does not check against
ASPEED_CRYPTO_SRC_DMA_BUF_LEN, larger skcipher requests overflow the
DMA buffer.

Return true from aspeed_crypto_need_fallback() when areq->cryptlen
exceeds ASPEED_CRYPTO_SRC_DMA_BUF_LEN.

Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
Closes: https://sashiko.dev/#/bug/linux-247abe65-4d73-4579-a319-681f18a90b2f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/aspeed/aspeed-hace-crypto.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-crypto.c b/drivers/crypto/aspeed/aspeed-hace-crypto.c
index e7d3f611df05..ac20452f4259 100644
--- a/drivers/crypto/aspeed/aspeed-hace-crypto.c
+++ b/drivers/crypto/aspeed/aspeed-hace-crypto.c
@@ -49,7 +49,8 @@ static bool aspeed_crypto_need_fallback(struct skcipher_request *areq)
 {
 	struct aspeed_cipher_reqctx *rctx = skcipher_request_ctx(areq);
 
-	if (areq->cryptlen == 0)
+	if (areq->cryptlen == 0 ||
+	    areq->cryptlen > ASPEED_CRYPTO_SRC_DMA_BUF_LEN)
 		return true;
 
 	if ((rctx->enc_cmd & HACE_CMD_DES_SELECT) &&
-- 
2.56.1.987.g2ec0ab4260-goog


