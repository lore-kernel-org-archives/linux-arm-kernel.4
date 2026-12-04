Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27FB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E9QXCaxQ;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTw20wlh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V+eHeK0ZU/e+IPoYTs/zc77ucM6jGFGChbbM6RtWRwA=; b=E9QXCaxQhrjN/i1YHGWa96kQjh
	nDd5Bkt/ol7wEt3KCdmSGFcVpNjfm1nXguLDWevPa291f9rUcc6gfsuSTihRqoHqMRZtwMVFCu6q1
	exPtXnZ61aohjt14v9G5eUQC4l5+jJVCTQgVRlg8A76RXnFWkx9DlJGbKMbfeajKJ6khmOgS6kD0W
	HvQ0AoNa7AEcSILx60s6uMWnhPYyJEx/gQqVCKgAdIiU7eBPhOS7YFbKeNjkVFWKT1vfg1JJYTkdR
	aQ997qjOoFRBNOFAK92dhNHrWGUgxJCWo/jcNUomdpmmB/8qnBCisTDNif0nMfRzA2Ob3b6tvKofg
	nk4nHf3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQCA-0000000HU4i-3c6y;
	Fri, 04 Dec 2026 10:07:15 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQC6-0000000HU2A-09xJ;
	Fri, 04 Dec 2026 10:07:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=V+
	eHeK0ZU/e+IPoYTs/zc77ucM6jGFGChbbM6RtWRwA=; b=jTw20wlhSmP+EA/oNp
	VYHm+lCAd48FwRQCLJvWq8s+SAkBhMI6b3HFevX+5xlPF8Hio5HkPQfW+vv6GDWe
	E0dhhHFMjkufTj957/rIXj9HTmABqbIMykA/NQ9sfzWm8UdWH0Hmw7F1rlbVBH5V
	rxespPku8ppTryI1mwBwsKaQQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDH9nuLkBJrGkSEJw--.10209S2;
	Fri, 04 Dec 2026 18:06:05 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: clabbe@baylibre.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	heiko@sntech.de,
	zain.wang@rock-chips.com
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] crypto: rockchip - fix algorithm rollback on registration failure
Date: Fri,  4 Dec 2026 18:06:01 +0800
Message-Id: <20261204100601.1674032-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgDH9nuLkBJrGkSEJw--.10209S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urW3Kr4kAw4kuw4fXr1kZrb_yoW8Jw4Upr
	9xK3ykAFn8CF47K3yrt3Z3AFyrWF93uF43CrWxG3y3KrnFvryxKrW2vryDZF1YqFyfAFW2
	yrs2yw15uayUAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uoa0QUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7g2mRmsSkI1SXAAA3p
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_020710_547950_105B84D7 
X-CRM114-Status: GOOD (  10.83  )
X-Spam-Score: -1.8 (-)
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rollback loop uses i, the index of the failed registration, for
the type check and hash unregistration. Use the loop index k in both
places to clean up the algorithms that were successfully registered.

Found it by self-developed static analysis tool and compile-test passed.

Fixes: bfd927ffa219 ("crypto: rockchip - add hash support for crypto engine in rk3288")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/crypto/rockchip/rk3288_crypto.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto.c b/drivers/crypto/rockchip/rk3288_crypto.c
index bb23a179c257..b981ae481410 100644
--- a/drivers/crypto/rockchip/rk3288_crypto.c
+++ b/drivers/crypto/rockchip/rk3288_crypto.c
@@ -279,10 +279,10 @@ static int rk_crypto_register(struct rk_crypto_info *crypto_info)
 
 err_cipher_algs:
 	for (k = 0; k < i; k++) {
-		if (rk_cipher_algs[i]->type == CRYPTO_ALG_TYPE_SKCIPHER)
+		if (rk_cipher_algs[k]->type == CRYPTO_ALG_TYPE_SKCIPHER)
 			crypto_engine_unregister_skcipher(&rk_cipher_algs[k]->alg.skcipher);
 		else
-			crypto_engine_unregister_ahash(&rk_cipher_algs[i]->alg.hash);
+			crypto_engine_unregister_ahash(&rk_cipher_algs[k]->alg.hash);
 	}
 	return err;
 }
-- 
2.25.1


