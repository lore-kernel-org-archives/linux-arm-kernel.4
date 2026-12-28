Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50677606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bKSnTBn3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfNj3Ajl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hpYotxyGcWkcJTTq8NTS1by3Ssp9V3g1aA4vMPNuL9A=; b=bKSnTBn3BKdLsM
	9d4KxARbPyA5CHzGOuK3cG10rmNJcUc/wlvh2VNYdWS7LQWlNPFd6tsJ6UV0VnBC/SgrFtqn+mrTd
	zApkr6pgWZGoZqQwNA1dXMM9uaMza+8ggJfhZiHVX7O/mynHPhwNUszDhjxqubJDA/4/KFUKm3yZF
	t/4cIjNTuWd4Qpc+KXfInUpPy9ImjVA2+vsl4bTgKveQU6frU2jO5WakLNmd1uy7ZjWstcfCBJTuQ
	8YJtrlgMVp3ST/ktqJmrwCczgQMlVhyT4Yl53F6JrUHRLY6j07K/+2npxrKm8XcxNcHJcwXrYEbRc
	0PBzdNRNzPeVdBVAZjZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ7c-000000032JA-3G17;
	Mon, 28 Dec 2026 22:23:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ6v-000000030Ud-3Kxs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:22:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 41DB6612BF;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935B81F000E7;
	Mon, 28 Dec 2026 22:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496553;
	bh=hpYotxyGcWkcJTTq8NTS1by3Ssp9V3g1aA4vMPNuL9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KfNj3AjlSr/aezc4IQUheBkPf3tXyZL4JbE7vZSJhcncAtkWHHg9lw0xg1beLgr1m
	 P12x6CJgOMsoZWYp1oSSNAZSWjiQCXH1+Fy68GkcMzH+UraU+S1wa9oLIcB3qEEtKk
	 omkmHQP7bd54/QEqDGaXomN6HGpVfCA9EHoX1NEAOL4eeZBTyydjd/z7dRZDJTVkxA
	 aHGRTaEhlSs9OSx4lVHOQTT3yRPli1DkHX9PmJx82MMsyh4C21zT0DdJKzSfo3FW7t
	 DIOI4mAXzEgKMM8fUuS335evvG7C+dtDn5Cx0U8KWA1r6ezJlWtZCtAH3pJdx02dnt
	 LKE8EFhMN0hcA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 38/40] lib/crypto: powerpc/gf128hash: Limit VSX sections to 4 KiB
Date: Mon, 28 Dec 2026 14:21:41 -0800
Message-ID: <20261228222145.1157409-39-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In ghash_blocks_arch(), limit each preempt-disabled VSX section to 4 KiB
to bound preemption latency, matching the PowerPC AES mode functions.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/powerpc/gf128hash.h | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/lib/crypto/powerpc/gf128hash.h b/lib/crypto/powerpc/gf128hash.h
index 22f5c86a6de3d..026c5145da90e 100644
--- a/lib/crypto/powerpc/gf128hash.h
+++ b/lib/crypto/powerpc/gf128hash.h
@@ -11,7 +11,9 @@
 #include <asm/switch_to.h>
 #include <linux/cpufeature.h>
 #include <linux/jump_label.h>
+#include <linux/minmax.h>
 #include <linux/preempt.h>
+#include <linux/sizes.h>
 #include <linux/uaccess.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
@@ -111,12 +113,17 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 		u8 ghash_acc[GHASH_BLOCK_SIZE];
 
 		polyval_acc_to_ghash(acc, ghash_acc);
+		do {
+			size_t n = min(nblocks, SZ_4K / GHASH_BLOCK_SIZE);
 
-		vsx_begin();
-		gcm_ghash_p8(ghash_acc, key->htable, data,
-			     nblocks * GHASH_BLOCK_SIZE);
-		vsx_end();
+			vsx_begin();
+			gcm_ghash_p8(ghash_acc, key->htable, data,
+				     n * GHASH_BLOCK_SIZE);
+			vsx_end();
 
+			data += n * GHASH_BLOCK_SIZE;
+			nblocks -= n;
+		} while (nblocks);
 		ghash_acc_to_polyval(ghash_acc, acc);
 		memzero_explicit(ghash_acc, sizeof(ghash_acc));
 	} else {
-- 
2.98.0


