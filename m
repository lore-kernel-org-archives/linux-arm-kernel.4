Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B587606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NU9eqQyC;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=c0o3xJX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0hLN1jX73jCWJjcsgNG5zExGgR/8TXrn10udiaYMy2k=; b=NU9eqQyCRU2y9V
	Y2DAda4HdNXnMdUf30OupP5HC0bruVHEEbNr0DfY9jm9zKzXbqFfFosS9V9Axf1KLPEGjoi4rRigZ
	1VIw+2LeYh5tGGLbL7cpQZalpeGLL0EVpHVpcaPGDFwRpX09XYEGSjfxzP/I7jFs+D55/iEn4/87O
	22umRsWIl9WmheeAeAyEs5NUm938qInTAF47uMFVtcgfXBjEZi/63Ik91RYbx13YX/i3zojGYPDNd
	9runIM5Htv3hPiNrR6cisCTqH73hvB4iDfIlnnh2AusSrymUtVlV4RtK+xhXE6N5XzJ6TVx79K/cD
	vyAIZ8f4Jj+nD1VlOg1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnc-00000000CfR-3X99;
	Fri, 11 Dec 2026 09:20:20 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnQ-00000000Cb5-1QJI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:20:11 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965a461;
	Fri, 11 Dec 2026 17:20:05 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH 2/2] pmdomain: sunxi: Unregister PCK-600 domains on driver removal
Date: Fri, 11 Dec 2026 17:20:03 +0800
Message-Id: <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
References: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26467111603a2kunm21f51c61b61d2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUJDVhkYTkhKTxhLHh5DSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=c0o3xJX7ofJ9Et/cUL8m/JAVZaTNCfMtjBn7IsfGetjoWLh48Q/iWtguSUxW7WOuf7CQMbj5e3+y/OwOy8xif7bXAiHJNWKH18Vp9QQ7ZDAqAdOMuf2m3+RrfOqLpY9GMvz+pHYU8+k9vDh6o65P3tHAEIlYj6kHA8bmX1lFEBs=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=0hLN1jX73jCWJjcsgNG5zExGgR/8TXrn10udiaYMy2k=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012009_264666_CD67686C 
X-CRM114-Status: GOOD (  11.15  )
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

The PCK-600 driver leaves its OF provider and power domains registered
on module unload. Delete the provider and remove the domains before
their managed storage is released.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PCK-600 power controller")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/sunxi/sun55i-pck600.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/sunxi/sun55i-pck600.c
index 81c3b18a38a4..781ed91369c6 100644
--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -202,6 +202,17 @@ static int sunxi_pck600_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void sunxi_pck600_remove(struct platform_device *pdev)
+{
+	struct sunxi_pck600 *pck = platform_get_drvdata(pdev);
+	struct genpd_onecell_data *genpds = &pck->genpd_data;
+	int i;
+
+	of_genpd_del_provider(pdev->dev.of_node);
+	for (i = genpds->num_domains - 1; i >= 0; i--)
+		pm_genpd_remove(genpds->domains[i]);
+}
+
 static const struct sunxi_pck600_pd_desc sun55i_a523_pck600_pds[] = {
 	{ "VE", }, { "GPU", }, { "VI", }, { "VO0", }, { "VO1", },
 	{ "DE", }, { "NAND", }, { "PCIE", },
@@ -256,6 +267,7 @@ MODULE_DEVICE_TABLE(of, sunxi_pck600_of_match);
 
 static struct platform_driver sunxi_pck600_driver = {
 	.probe = sunxi_pck600_probe,
+	.remove = sunxi_pck600_remove,
 	.driver = {
 		.name   = "sunxi-pck-600",
 		.of_match_table = sunxi_pck600_of_match,

