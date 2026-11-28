Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F143606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 20:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jW08fmAL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUUd6Lw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=; b=jW08fmALbZ36fm
	9NbBkzOU8awLDwrKYiIsU+1XPjINdeRbeVitXO5g4HE5kzfPfJpxuYNKeWClKYYEjghtRyI68gqrY
	xUHnfycDF2seWNOKl2DCFH8s/i/9oYXeAy2sagJCnlocnJHUgZx2nPs7lKJc5k/YL1bSgzzZedhe3
	JjoFdQVX310t6RKX7u65Dao2oVL1+MmoTjR9k+y/e11J7D+7/+L64m0i0aVl0EsC52Sdo+Qlk+aaU
	Xma6GHHmP/VZYdQ0tVhRUmXgCSuU1UMeJ1Grk7wIVq8PP+SbPUHnpeIIRaUmsdaO8q+ACNDFCw+Z3
	LXKkpTeHP6AWz6kFC7gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLX-00000001BQF-0kH7;
	Sat, 28 Nov 2026 20:48:35 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLN-00000001BM2-0dme
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 20:48:26 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-949680e6d82so955633385a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 12:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898904; x=1796503704; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=zUUd6Lw/L7uwpb/sZyrCBn6gyFADPks774GjFIMsvIkW3g0FSqL07KXhGkdula5NkY
         /nqCQiihNH7J+mE1lVf7jAtnBycPtskucycDyBvvJRnNF2GhPo2KyY4dn/ceAewl0CUy
         s4kKAj/ISAkHibAouWsx2/2WTBR2LKzBJTiFIXkeZ6qiuK7zyQG87/cGis+01Z1ZaN4F
         9mtcAi1fD8lPFM5F2JL0i46+tViYDZQeemx2evkOPTrTesjE7T8z4c9KYl3u5MnrhR0Q
         z0c4CRvXevaqU3XiMZQXFWNgluRKiJKXLSenfLFmtwfL3WU1XyRNvTFRGcD7eP7K1jXT
         aG/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898904; x=1796503704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=i1U99+KuOpvV7rVZ/mvYdYAx6sp3IK6aHnwv1iVV2KzsBYJZ4IO2K5XTAlf39MUK4F
         Gi0ctXyRY77agDou3AzfvRwcmULwGye7js7kE1GDXWbVIDqB5S9yTCinxWyajWXQFC8c
         2jK5v+l1pA80tYYSMRCDP3rqWDjtrzPQLZXgz/swX9oA7exOS+o5Fz6a+OGDVFJTCE+e
         /zUtyhXNatJGCq295nFUzJMjzOL7dCcsgqK+hxI1XhTsK6L/dWLSPTTgpVFKOnphEDHy
         A9+IUF0VSIflahnWK4C1c5XHaDcynJq86M+GvvDBX0v80lJNAgYWgpnXvgl10iybRqjZ
         kI3Q==
X-Forwarded-Encrypted: i=1; AL+hErH93qq8q6MUtERJToMEQ5Zbg88KpHyutqdf4VZNdf3RmyrbtJGHVywuIKURNrwsFWQu6ZTPRonZ6qwe/FnPkdBg@lists.infradead.org
X-Gm-Message-State: APuU4Z/9Zjd1wk/bAaKeiNeCc4a4gB4L8GE2kujoJzMVXPWRVx33KKo6
	kscrs5QTYKZDnFqWgZVtEV61R2FmRYquznr+zTnfei9P4CxEhJgR+Gav
X-Gm-Gg: AZFdTZcaEq3SgY2aC8LibQtBPAk69mYoouLJ7qSGxRYmdUGZeO/BaZMVYpVODCTI0K5
	4KYktoKW/12oKWToRsqUkJd/as+8bTKP1E/3/mFcI5nrVCKcEk/rfV9TVtluDttQ4dQZt2Q48O8
	pFSEdMuA0VT9bfSRbzFxNvfTv37FxFRxOb8Str9uSERsbGcf2/JwuoG0CSwVu9A4CkxEp/o/WT6
	rGtIx8zjac0ZUQ93zjOFMjtJQfLFacte5H+g7nKB2kwyqyPFOCFnFTWFnXRar+11yx/qjbO7vIO
	IrJknhRZtirfrTaQh6DuqrnvJ6OLag/3fdJDXzc58SUHQpZ2rk0BPysaILn5M/Obzp4dM4R7RrB
	XkjVqlsEuORHJXG/uJTMZbiVuPgr1X71e8EY2AO88JCFCoq+7tNjd3Jbym1my1DzSPOFkqrGTei
	PZ41Xa4UrdkxNTtz7NU8nxmlw9azpsB9zQC673bUDYn4VJhY5fzrrXxx/tKWUKleWaXHf/Z5Y8G
	dZyyL42gXcLqlfNjHZNolE8Pk+Ura/qwUS6t3EIBUssa67optqCAvSNE4AWLmPmyucJTgZgjbS+
	CgwKnGcGaE//+w9AUkf99jvTMajicyeRLFPmckAPP11SLSE+v6wGEEVvE/fLEQ3yQ+cP+ebO5ig
	J1Euh3PcybhjSN1brQdN7Sfn+HRxP+IIpeACC
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr5182999485a.61.1795898904079;
        Sat, 28 Nov 2026 12:48:24 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:23 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: rockchip - fix inverted hash completion poll
Date: Sat, 28 Nov 2026 15:47:44 -0500
Message-ID: <20261128204745.1044083-2-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_124825_207525_A3A106A7 
X-CRM114-Status: GOOD (  13.81  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before commit 37bc22159c45 ("crypto: rockchip - use read_poll_timeout"),
rk_hash_run() waited for the hash engine with

	while (!CRYPTO_READ(tctx->dev, RK_CRYPTO_HASH_STS))
		udelay(10);

i.e. it spun until RK_CRYPTO_HASH_STS became non-zero (HASH_DONE set).
The conversion to readl_poll_timeout() inverted the condition to
"v == 0", so the poll now waits for the opposite state. The return value
was ignored at the time, so the bug went unnoticed: the digest was read
after the 1 ms timeout and happened to be correct.

Now that the timeout is reported as an error, every hash request fails
with "HASH idle timeout" and the rk-sha1/rk-sha256/rk-md5 self-tests
fail.

Poll for the HASH_DONE bit, as the original code did.

Tested on an ASUS Tinker Board (RK3288): the md5/sha1/sha256 self-tests
pass, and 300 digests of random buffers (4 bytes to 1 MiB) computed via
AF_ALG match the generic implementation.

Fixes: 37bc22159c45 ("crypto: rockchip - use read_poll_timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Timur Kussainov <kusainov.timur@gmail.com>
---
 drivers/crypto/rockchip/rk3288_crypto_ahash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto_ahash.c b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
index d3482619a..922980b66 100644
--- a/drivers/crypto/rockchip/rk3288_crypto_ahash.c
+++ b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
@@ -325,7 +325,7 @@ static int rk_hash_run(struct crypto_engine *engine, void *breq)
 	 * complete.
 	 */
 	err = readl_poll_timeout(rkc->reg + RK_CRYPTO_HASH_STS, v,
-				 v == 0, 10, 1000);
+				 v & RK_CRYPTO_HASH_DONE, 10, 1000);
 	if (err) {
 		dev_err(rkc->dev, "HASH idle timeout\n");
 		goto theend;
-- 
2.47.3


