Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D46E606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 20:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aOfiJuNV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBUvCane
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8uFkCouADvv/PwrDiLIDkEmbHzshEe6Pf7KjecclxlQ=; b=aOfiJuNVbpgEzC
	jp7zKVxKwFqFW0o+N2E6T3PxavYSHIeLinjTeWg+Q/2Urlxbuh9p7iSAAMVr7q8arnXSAz6mvM+h5
	LMPkznfEYTCG+bF745dnIsxHTc5rBqofoIe8pQlynhLr7igZbDZu44r/sIwJ635Or/wS3DnJpZ5aY
	zfv8gvzkGjtm010JtcPiAG7cFp/4AfiAVUSK+ZkdxvnYqGUAnKtaRNBjp1I8vPoVCkBEEn7MqytcA
	YqoSbmpSyOF13x99Gi+8BtQ2WGLsncg4BmXmTXzNOjZv/11x3KRfRv1v+c571JJ5IyMUwLQpkwNvc
	/i9DaaBam/y8MBKFnVHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLX-00000001BQp-1vvz;
	Sat, 28 Nov 2026 20:48:35 +0000
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLR-00000001BO1-0qHN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 20:48:30 +0000
Received: by mail-qv1-xf2b.google.com with SMTP id 6a1803df08f44-9211bbce3abso69981366d6.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 12:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898908; x=1796503708; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8uFkCouADvv/PwrDiLIDkEmbHzshEe6Pf7KjecclxlQ=;
        b=tBUvCaneS9BDg9eubM6U9qo0aunFzStT+gE5RiYXCxOCOyKTrGtCFh3yLTgqU1ISH0
         3Mq62igVvz9HIlRMjgWgN4bi1Xy13+9tFiDGmoVijeEJf0n3HMsXBfCWoXR/ibnPFC1F
         DG3OVD5GVqscyPe2T/Uun2//GaEDys1laC/eGTIrwAFkd0OM+Rcxjwfc2OCefl8ECXzS
         3f0Mt4s0KJAVcb/eo4cXR4Xzb98TSTsybSGqMpSznaRZ4s0L8sVONerPMpLFVSqE7fyv
         Xyt74lDfkT1sevTMlHAWKF58C2RgMg9nQQ+L774MfFU8ZMG/T2w6ogaH046rcqyQRAoU
         XsSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898908; x=1796503708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8uFkCouADvv/PwrDiLIDkEmbHzshEe6Pf7KjecclxlQ=;
        b=qQf+yqrQNWX4iHI0Cpk+p7P8wpotcyKa5jrkYKzlsbnobCgyCfONAnXtGqWyJDlSSb
         EI9WsftbNBUQ5KRR0cPinX5vKu5EB+x8aIuNlitSeHD6iX4grItmy1Z2jZJkY3nGEevz
         T47JEpDzroUXrysDiag7MQ3a4cbqteAEFSZOLjWwCBM9OH40G/CrB4lOos89AgzGRXOP
         /rQIIAk69GZOzNKnOfPGsEuiBBsJpZihfFb217eu12OsPyUbFqXjKmKRhbPtqDsEXh9R
         b/QSXCZsz//9KAQdiJXAUFEaP6FGhjjZHExRmteRXHqf1ccziztoK1gnDmW7SJqBK6Yh
         rkJQ==
X-Forwarded-Encrypted: i=1; AL+hErGJZedpNDiIKYROlVybsDEECJZTdo9dcnZU4e8WEByuNokwk9xoxlzKc99m76iq+I52ms2iKTgKeqG9N6jYN9Nv@lists.infradead.org
X-Gm-Message-State: APuU4Z+KYbSLPwyZIbiRMWQRhvykrOsVoZu5iDnTzNyiN77gdv0tkSmF
	4+yMkZZ86LmjDY1pmQQr+ZjTJKXq47f4FwhGvoofatlNE06Vf75t7oRi03Zf3KR4NUc=
X-Gm-Gg: AZFdTZfQkYeydSg5o6dQBHizHXv3gH2KBzwCYse44BOgSmkyS5VeHyiRk0iEqcGcCTY
	bbKJZX9NXnQ0xr7zn8z4ivxt31ct4HjS3cMbVNqWYXxp+7Dq/FQMiVa5jLUkJLuMhQuaFDdPIvb
	gDNNinwgxdtyQ32e5lNbokLbJnD5IPejPY/LBxpqC4TbphmIfWF7OyTstHwQa3jhhA53xtJQ78q
	TySFVyD/LjXNPtKdBVgsA1joPm40O1gPUzQMl2Ox+Ws6bBEX9M6O9T2gTDMsLFjVN56Sh6lecBk
	VvnS01zD6NpibkFqjxjvxcdJY0V+n6txP9i5YdDEBO5TOB0upnmzsPIIWwVC8sH65X/2IT9tDFG
	A4rmlFxT7eUtoqrEIyFCmJWpXwKTaGseY3PhbpJ1CnJPY8zJjM2lhIJKDm5GLZPwKvmWX9OrGp/
	ugQ3sAP9ED046K8C7Ca/N0krFkeAXPecmMPzBPAZNMNrS5+C2MlnfKckizYAa7mZ+usEoXlGS/j
	dgZdxPTxSSOT5Gtfm+d93f4adIlEj2D95OlVAPj5D2P+7S6SG20pGXWYqQI2LgF6H4gCP+5NIK8
	qyfekB2IgHoSHXLCdYwbW/D1d3aDLCfv0tb7/iESZC4l+O9MBAZCsC2yWgRfsuuAi/Uj8vAs14I
	BFbFLPgn/bny7jlBzgVOhzZxsuBh5cAa2CjFn
X-Received: by 2002:a05:620a:838a:b0:949:6f9f:34fe with SMTP id af79cd13be357-949ba9fe0acmr4910187985a.36.1795898907994;
        Sat, 28 Nov 2026 12:48:27 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:27 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>
Subject: [PATCH 2/2] crypto: rockchip - fix debugfs leak when stats are disabled
Date: Sat, 28 Nov 2026 15:47:45 -0500
Message-ID: <20261128204745.1044083-3-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_124829_241160_4E10C4AB 
X-CRM114-Status: GOOD (  12.52  )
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

Since commit 1a15d26c3131 ("crypto: rk3288 - Use new crypto_engine_op
interface") register_debugfs() creates /sys/kernel/debug/rk3288_crypto
unconditionally, but the dentry is only stored in rocklist, and only
removed in rk_crypto_remove(), when CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG is
enabled.

With the option disabled the directory is leaked on module removal.
Reading the stale "stats" file afterwards dereferences the freed module
and oopses, and a re-probe fails to create the directory again.

Create the debugfs entries only when CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG is
enabled, as the Kconfig help text describes, and remove them
unconditionally (debugfs_remove_recursive() handles NULL).

Fixes: 1a15d26c3131 ("crypto: rk3288 - Use new crypto_engine_op interface")
Signed-off-by: Timur Kussainov <kusainov.timur@gmail.com>
---
 drivers/crypto/rockchip/rk3288_crypto.c | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto.c b/drivers/crypto/rockchip/rk3288_crypto.c
index b2b629fff..b600ef8b0 100644
--- a/drivers/crypto/rockchip/rk3288_crypto.c
+++ b/drivers/crypto/rockchip/rk3288_crypto.c
@@ -235,18 +235,15 @@ DEFINE_SHOW_ATTRIBUTE(rk_crypto_debugfs);
 
 static void register_debugfs(struct rk_crypto_info *crypto_info)
 {
-	struct dentry *dbgfs_dir __maybe_unused;
-	struct dentry *dbgfs_stats __maybe_unused;
+	if (!IS_ENABLED(CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG))
+		return;
 
 	/* Ignore error of debugfs */
-	dbgfs_dir = debugfs_create_dir("rk3288_crypto", NULL);
-	dbgfs_stats = debugfs_create_file("stats", 0444, dbgfs_dir, &rocklist,
-					  &rk_crypto_debugfs_fops);
-
-#ifdef CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG
-	rocklist.dbgfs_dir = dbgfs_dir;
-	rocklist.dbgfs_stats = dbgfs_stats;
-#endif
+	rocklist.dbgfs_dir = debugfs_create_dir("rk3288_crypto", NULL);
+	rocklist.dbgfs_stats = debugfs_create_file("stats", 0444,
+						   rocklist.dbgfs_dir,
+						   &rocklist,
+						   &rk_crypto_debugfs_fops);
 }
 
 static int rk_crypto_register(struct rk_crypto_info *crypto_info)
@@ -420,9 +417,7 @@ static void rk_crypto_remove(struct platform_device *pdev)
 	spin_unlock_bh(&rocklist.lock);
 
 	if (!first) {
-#ifdef CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG
 		debugfs_remove_recursive(rocklist.dbgfs_dir);
-#endif
 		rk_crypto_unregister();
 	}
 	rk_crypto_pm_exit(crypto_tmp);
-- 
2.47.3


