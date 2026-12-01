Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F99A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sd/38e3O;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GHKpuOBV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HktehUYz9Hwxf4PpnBwS4Ai9Lw9q/UJ39WEeLGlCaZc=; b=sd/38e3Ofd6+tfGzE9B/a295Oh
	nDZdmBcbMhfcdhXaopLQLrdjRJ4smZBogz1eTCdLhGK9adZ/wLXtUKGNxrqKvxWT3Et8IeAMHcwSU
	mQ7vfYoovzIRpaNpVfPIME2hFIGZn4XHiQmD3qpWpgRI1pcT4+NQv0ZM1e3ibTddtqXN9bOA1rO9+
	W3zuY+RA8x6fMxZBDw0r8+SfzgQQm37/Eev6J08w09pn1PbXjRZuoUbUVyiOoVFLRXo8I7+BN9DdR
	PU0hBttdo2EYKLOtTf6CHI4cf7O0RbwX2WOoTvYM2bChhHvzGtQ9lg35BVhU19fvH4eXpKHsCTlbY
	YSI/4yXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOR7-00000008LIS-4A4U;
	Tue, 01 Dec 2026 14:02:25 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOR3-00000008LFY-11kH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:02:24 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815f9;
	Tue, 1 Dec 2026 22:02:15 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	m.szyprowski@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH] pmdomain: samsung: Fix potential stale domain on probe failure
Date: Tue,  1 Dec 2026 22:02:14 +0800
Message-Id: <20261201140214.3318398-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa231e9cc0d03a2kunm757488fa487bfb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSE9NVkNNQhhIQkxLH0pLGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=GHKpuOBVadj0kES1KNaT5SDa8tz3o78nm3vE+1fd+ZLJURHWKFcytwfZXzcDF3NhE3tHo3TZQM+2859MltjS2tY4IYX+FRNN3Umuuc4z90QOCl4fKeEVbND7TxJJNr8hKUKLeLctONoq5lKKAjRjoC6buqrmJruhe/+kF7R5lak=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=HktehUYz9Hwxf4PpnBwS4Ai9Lw9q/UJ39WEeLGlCaZc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_060222_587006_F45AC5F6 
X-CRM114-Status: GOOD (  12.46  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

A provider-registration failure releases the managed domain while
leaving it on the generic power-domain list. Subsequent list traversal
can access freed memory.

Remove the domain on that error path and unmap its registers. Also
handle domain initialization failure before attempting to publish the
provider.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index c8c2ea06e990..07294a12107c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -139,11 +139,18 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
 
-	pm_genpd_init(&pd->pd, NULL, !on);
+	ret = pm_genpd_init(&pd->pd, NULL, !on);
+	if (ret)
+		goto unmap;
+
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
+	if (ret) {
+		pm_genpd_remove(&pd->pd);
+		goto unmap;
+	}
 
-	if (ret == 0 && of_parse_phandle_with_args(np, "power-domains",
-				      "#power-domain-cells", 0, &parent) == 0) {
+	if (of_parse_phandle_with_args(np, "power-domains",
+				       "#power-domain-cells", 0, &parent) == 0) {
 		child.np = np;
 		child.args_count = 0;
 
@@ -156,6 +163,10 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	}
 
 	pm_runtime_enable(dev);
+	return 0;
+
+unmap:
+	iounmap(pd->base);
 	return ret;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

