Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7945606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GJuMA33O;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cmG5aHAd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9L7eoIIk1J+CwRS6p3OIpDDwUPalIi0XjjbUkl9aN4A=; b=GJuMA33O3/BFed
	g1RGp6D2Z4vOjUgqBqQinoBT19/rb42pzzjATJth/bfVFMiVLh5v6wJ0tT8qhTq5nepvoEm85b3hU
	d3TTX60l18wHvnKJ7M5aLnxx5WTRbVUokCGLm0PypeaOkTQTaERyd8OYEBAI4j5VtTg7MpVr0KCAR
	LiT+8cWFj1VcegiDUUft19GmPShWqCh99NcqIGVITcScv6nFR1SpdzlobUYqNMGOzBwwwmPOmbBGJ
	y/6PwdHOSmMcFd+3UhQ/MmF+Qu+og1/rdw3Pxsl4NsyK7Ix5rLtoxALRCRxFNxyJx8+NyaKs3BE+a
	fkvPkbF7y8BGE0PaiVPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnU-00000000Cco-2lWx;
	Fri, 11 Dec 2026 09:20:12 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnQ-00000000Cb3-1UL2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:20:10 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709659858;
	Fri, 11 Dec 2026 17:20:05 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH 1/2] pmdomain: sunxi: Unregister H6 PPU domains on driver removal
Date: Fri, 11 Dec 2026 17:20:02 +0800
Message-Id: <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
References: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa264670dfc03a2kunm21f51c61b61ca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0lNVh9OGE9MH0sYHR5MHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=cmG5aHAd+C7sz1KT5E3UoOcJIEpJw/arUZTW3WYpZWcYjWxv+3KoJ6cnvLQrAJXXEJjvDg2L3ur7tRZvu6EPurcHuyiFfzPoG5AeKLYHQQOlJT3FhJC2Ul+2zhxwClw6byrLm0Y/PiEcQsTALiZdyIt0MJRiPky6hPHTulhBrGo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=9L7eoIIk1J+CwRS6p3OIpDDwUPalIi0XjjbUkl9aN4A=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012009_265010_5A84437C 
X-CRM114-Status: GOOD (  10.87  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unloading the H6 PPU driver leaves its OF provider and power domains
registered after their backing storage is freed. Delete the provider and
remove the domains before releasing the device resources.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: ca677196a91f ("pmdomain: sunxi: add H6 PRCM PPU driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
index cde5a27e0809..ed9d0fd4049c 100644
--- a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
+++ b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
@@ -182,6 +182,16 @@ static int sun50i_h6_ppu_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void sun50i_h6_ppu_remove(struct platform_device *pdev)
+{
+	struct genpd_onecell_data *ppu = platform_get_drvdata(pdev);
+	int i;
+
+	of_genpd_del_provider(pdev->dev.of_node);
+	for (i = ppu->num_domains - 1; i >= 0; i--)
+		pm_genpd_remove(ppu->domains[i]);
+}
+
 static const struct of_device_id sun50i_h6_ppu_of_match[] = {
 	{ .compatible	= "allwinner,sun50i-h6-prcm-ppu",
 	  .data		= &sun50i_h6_ppu_data },
@@ -193,6 +203,7 @@ MODULE_DEVICE_TABLE(of, sun50i_h6_ppu_of_match);
 
 static struct platform_driver sun50i_h6_ppu_driver = {
 	.probe	= sun50i_h6_ppu_probe,
+	.remove	= sun50i_h6_ppu_remove,
 	.driver	= {
 		.name			= "sun50i-h6-prcm-ppu",
 		.of_match_table		= sun50i_h6_ppu_of_match,

