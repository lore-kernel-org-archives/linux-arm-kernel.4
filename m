Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008E5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=31ZMbajv;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IG8CcgCl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GWlT0/5lT01QIro/vtrc8wwtJ41rrTArg8XI/otXfNY=; b=31ZMbajvLmeorzlrNmej3FPsuu
	NoWEtP7DIozQ4hSzFPXFNEBeOojeOgQAJG20pAWeH3DKsZ0f8gpsi/zJ7h+gEvbU0g73TYe3XLmk4
	8CATEIK3E7EAo5020fAjneoKjS9+sXtKKgDYw4POGBwPPwNC2DyGdmxCjHwMiPOxGpijQpOi8Us7n
	eZ1YsoNZ5wFDnc2bzZ2kH12azRDRn56WOdW+WirpmDAKAkV7sa5g6iaLMlRIRDQ9rdKu30AzGCqpJ
	R5IeDi0yKGdJAzPIx9yZB/HGJQhqQyaGgIWqBpwh3Kbnx2YywEc7P6sdLUlJp9fadPDwN7HrRs6Cs
	ZF5LFMOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclG-0000000Es03-02nT;
	Thu, 10 Dec 2026 11:56:34 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclC-0000000Erxi-1pv6;
	Thu, 10 Dec 2026 11:56:31 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70758dcf4;
	Thu, 10 Dec 2026 19:56:26 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	duje@dujemihanovic.xyz,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org
Subject: [PATCH 1/3] pmdomain: apple: Unregister the PMGR power domain on unbind
Date: Thu, 10 Dec 2026 19:56:18 +0800
Message-Id: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fcfd8ae03a2kunm8cd6c27a8083c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR5NVhgaTUtNSUweQhlOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=IG8CcgCl2i9b+cV6u7EeyZ6/aQgRIvhfFhqGzGMqEXRvTjKybz8AAajwCfxXzyJNxaBCq+MPrv6Qm8QZt4oSpr5sx1bGERII7tjXOmkGFSSC+xV5Xh5WDnt1Wev4d6dMgCO8CAFrxEehcCnX/jQKAjsNB2Ct+YkN8VN8qwYZp+0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=GWlT0/5lT01QIro/vtrc8wwtJ41rrTArg8XI/otXfNY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035630_701115_E8BB4E8C 
X-CRM114-Status: GOOD (  12.26  )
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

The OF provider and its domain survive unbind even though the driver
releases the storage backing both. Install a cleanup action after
registering the provider so teardown follows the reset controller
cleanup. Also undo domain initialization if provider registration fails.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 6df9d38f9146 ("soc: apple: Add driver for Apple PMGR power state controls")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/apple/pmgr-pwrstate.c | 27 +++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/pmdomain/apple/pmgr-pwrstate.c b/drivers/pmdomain/apple/pmgr-pwrstate.c
index 1f6c88481152..abb03b3c0b8b 100644
--- a/drivers/pmdomain/apple/pmgr-pwrstate.c
+++ b/drivers/pmdomain/apple/pmgr-pwrstate.c
@@ -190,6 +190,14 @@ static int apple_pmgr_reset_xlate(struct reset_controller_dev *rcdev,
 	return 0;
 }
 
+static void apple_pmgr_ps_remove_domain(void *data)
+{
+	struct apple_pmgr_ps *ps = data;
+
+	of_genpd_del_provider(ps->dev->of_node);
+	pm_genpd_remove(&ps->genpd);
+}
+
 static int apple_pmgr_ps_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -258,9 +266,14 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 	ret = of_genpd_add_provider_simple(node, &ps->genpd);
 	if (ret < 0) {
 		dev_err(dev, "of_genpd_add_provider_simple failed\n");
+		pm_genpd_remove(&ps->genpd);
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(dev, apple_pmgr_ps_remove_domain, ps);
+	if (ret)
+		return ret;
+
 	of_for_each_phandle(&it, ret, node, "power-domains", "#power-domain-cells", -1) {
 		struct of_phandle_args parent, child;
 
@@ -272,12 +285,12 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 
 		if (ret == -EPROBE_DEFER) {
 			of_node_put(parent.np);
-			goto err_remove;
+			return ret;
 		} else if (ret < 0) {
 			dev_err(dev, "failed to add to parent domain: %d (%s -> %s)\n",
 				ret, it.node->name, node->name);
 			of_node_put(parent.np);
-			goto err_remove;
+			return ret;
 		}
 	}
 
@@ -294,15 +307,7 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 	ps->rcdev.of_reset_n_cells = 0;
 	ps->rcdev.of_xlate = apple_pmgr_reset_xlate;
 
-	ret = devm_reset_controller_register(dev, &ps->rcdev);
-	if (ret < 0)
-		goto err_remove;
-
-	return 0;
-err_remove:
-	of_genpd_del_provider(node);
-	pm_genpd_remove(&ps->genpd);
-	return ret;
+	return devm_reset_controller_register(dev, &ps->rcdev);
 }
 
 static const struct of_device_id apple_pmgr_ps_of_match[] = {

