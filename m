Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19A2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k6BQWvwT;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LaFownWf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9ERTdSuHzONYp7W3kvTrbDaAMwHMIEIS9dtmtM7RR44=; b=k6BQWvwTccXyZrBZKbd5mUuCGF
	a3bUYANuzUT8tpmBear1YJ4piZIHSN7nsS/ull/ZsnvNkLRaQJHvt35TTPy9oZacXLeLGQK4fh2dO
	pGEeV1zWrq7i496cGXWXvCTPZrd3qdWg2vwDMBI7TpR6mkE2PThjTdtwL8EAVKgNUwIj5+u/CWYan
	SvZ4cmjjQSW0opr1GoySCFzPoPhwe1xo+g9r0Wk7qDAjegxZ9K1FffF8sN9NsFBNAeK89DtnvJbFL
	NgT+LvSiKnvcIVkxMgiUEXPWLySvPHtf2iqfBlHLWh41if+XiTiIGjXttCJ+k6raaMCJCI6klIqYb
	R40kwOHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEK9-00000002Ry9-3Sy2;
	Sat, 12 Dec 2026 04:03:06 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEK6-00000002RxD-3EWA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:03:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9E
	RTdSuHzONYp7W3kvTrbDaAMwHMIEIS9dtmtM7RR44=; b=LaFownWfyRcraJExyD
	QuoG3FX9vl8dos9XK27EUo3kA0/o0DerZW25ea2FCcFNdrnHNtoCraL/8rTvJ7/s
	AGcSy7xlRdm0icNB5MJIWw59Be6LMJaBhK2EYieYRc6inqg6HZ7ZB2njGilWhz+D
	HpVKrz4w4pC+2tbOilCzPv9zc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3lwg9xxxr4luDNg--.15698S2;
	Sat, 12 Dec 2026 12:02:06 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: sun8i-ss - clear ipad and opad pointers on setkey error
Date: Sat, 12 Dec 2026 12:02:05 +0800
Message-ID: <20261212040205.44342-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3lwg9xxxr4luDNg--.15698S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1UAw43Cw43Cr43Ar1xuFg_yoW8WryxpF
	98Ary5Cr1Yq3WrKFy7tw4fCFy7GFZ8ur1FkrZxA3yfA3ZxX3yvqFW2k3y0gF90yw48Xr43
	tFZrt3WYvF4DA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jACztUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7R7iM2scxz7EOwAA3T
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_200303_361066_9AEBE53C 
X-CRM114-Status: UNSURE (   8.39  )
X-CRM114-Notice: Please train this message.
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

In sun8i_ss_hmac_setkey(), if allocating tfmctx->opad fails or
crypto_ahash_setkey() on the fallback tfm returns an error, the error
path frees tfmctx->ipad (and tfmctx->opad) with kfree_sensitive()
without clearing the pointers in tfmctx.

When the caller subsequently destroys the tfm, sun8i_ss_hash_exit_tfm()
unconditionally calls kfree_sensitive() on tfmctx->ipad and tfmctx->opad
again, causing a double free (confirmed in QEMU with KASAN fault
injection: BUG: KASAN: double-free in sun8i_ss_hash_exit_tfm()).

Clear tfmctx->opad and tfmctx->ipad to NULL after freeing them on the
error paths.

Found by LLM-assisted static analysis and verified in QEMU with KASAN.

Fixes: 801b7d572c0a ("crypto: sun8i-ss - add hmac(sha1)")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c b/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c
index 56ba4ff6d..f1743efe0 100644
--- a/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c
@@ -87,8 +87,10 @@ int sun8i_ss_hmac_setkey(struct crypto_ahash *ahash, const u8 *key,
 
 	memzero_explicit(tfmctx->key, keylen);
 	kfree_sensitive(tfmctx->opad);
+	tfmctx->opad = NULL;
 err_opad:
 	kfree_sensitive(tfmctx->ipad);
+	tfmctx->ipad = NULL;
 	return ret;
 }
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


