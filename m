Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6A2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cKz3eEQM;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eC4dTcPJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E6xMlHX35cl0w+BChMdRXOwzofuUEIcZMxln9/cp9kY=; b=cKz3eEQMAQnDhcE77sYkQ5N3kk
	hl6GW0qn9Bi20ZbtggrqDNHvrFCCSCmFHI4uoEX8BIHn67Bk9XGxKeFkls40OKyeQG2jIkNsZ2KEs
	vDWvq7/L+ZMC0UQRQj+l5+TLVbLceC6o7LyvB3uPXXD3dWCveFwuMtfUVw88DutkoUblJVXhn6NLJ
	4gI95oGwpxyRn363A3HBtyBUTKxVDqOBdgBUa+jBo7tn/Tzug38iiwdDqN963fCEcaz9/4lhHvu//
	7JAMDJo08InaOHItzPASo/MUlGFRUSl5j2rVGMPVGig0BW2JT/N16LEKQuIQhhKZd9s8rO529zjRm
	nUOfcVmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbVa-00000001mbb-2ueE;
	Sun, 29 Nov 2026 09:47:46 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbVW-00000001maT-30Xs
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:47:45 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f92;
	Sun, 29 Nov 2026 17:47:35 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	ulfh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] pmdomain: ti: Unregister TI SCI power domains on removal
Date: Sun, 29 Nov 2026 17:47:34 +0800
Message-Id: <20261129094734.1691703-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa226b3edda03a2kunm12e85a763ff25e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkIeVk5NGEhKSxlOTEhJHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=eC4dTcPJlfJYrszE6PCZPyhTix1ywbxC6ulF9d0OsadSzrIT4q0zD0Nj8Y0X9qnpWIspWceXMR/bL/0wGd+oR/tw9/nhldudMzBiy0+dDCuYLxfFsDrIBouUFfeDm/RL8/LbmDN1us/ZS4anLSFesP7NnsDi5dQASoca3shGpSg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=E6xMlHX35cl0w+BChMdRXOwzofuUEIcZMxln9/cp9kY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_014743_028146_1FE76128 
X-CRM114-Status: GOOD (  12.29  )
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

The TI SCI OF provider and power domains outlive their managed storage
on removal. Remove the provider first and pair each successful domain
initialization with a cleanup action that also runs on probe failure.

This issue was found by our static analysis tool under development.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/ti/ti_sci_pm_domains.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 50898dc43310..efff66bf6917 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -218,6 +218,16 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_provider *pd_provider,
 	return is_on;
 }
 
+static void ti_sci_pm_remove_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
+static void ti_sci_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+}
+
 static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -226,7 +236,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 	struct device_node *np __free(device_node) = NULL;
 	struct of_phandle_args args;
 	u32 max_id = 0;
-	int index;
+	int index, ret;
 
 	pd_provider = devm_kzalloc_obj(dev, *pd_provider);
 	if (!pd_provider)
@@ -287,7 +297,14 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				is_on = ti_sci_pm_pd_is_on(pd_provider,
 							   pd->idx);
 
-				pm_genpd_init(&pd->pd, NULL, !is_on);
+				ret = pm_genpd_init(&pd->pd, NULL, !is_on);
+				if (ret)
+					return ret;
+
+				ret = devm_add_action_or_reset(dev, ti_sci_pm_remove_domain,
+							       &pd->pd);
+				if (ret)
+					return ret;
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
@@ -314,6 +331,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0


