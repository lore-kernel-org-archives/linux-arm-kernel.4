Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F1D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q7zIqna3;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=d+EtJiBP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TWtlvr4zDjoTBAf3EFdYAElBaIUumvPClnRxh8mCNaA=; b=q7zIqna3wQMzZz
	eUHuzpcP8RBjpKAoGg073FNkyltVfkmwnO0lh7WvmunTMlwIp7b8xVs7Slay/h2s2YrpB8OHPCXNl
	2AFiJJsT4nvvf6t/DwHIVVNkFt8jAQ+s+wSZtVgrdpGHtBeqktcMlEombZ31T341T3XMnzhd5bP8Z
	69bouf3sBeoyhEqJ1R36km9NeMhaMYH+kuovL9SR4XxNrWvkrMLywvvG5MTniLIx+kckNrv2Yxv8q
	oaBILI7iYEiHfV5IzesB8pFpOjcotfOQh7XxAFR5sYzgsNWGNaud4HxvzErxYlA3plnhnwpxc2eiC
	QyJYJ1KL/ndHcLQqa5Mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclN-0000000Es5E-2bWd;
	Thu, 10 Dec 2026 11:56:41 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclF-0000000ErzX-3ZHS;
	Thu, 10 Dec 2026 11:56:35 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70758e825;
	Thu, 10 Dec 2026 19:56:30 +0800 (GMT+08:00)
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
Subject: [PATCH 3/3] pmdomain: marvell: Unregister the PXA1908 provider on removal
Date: Thu, 10 Dec 2026 19:56:20 +0800
Message-Id: <20261210115620.123676-4-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
References: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fcfe8c303a2kunm8cd6c27a8084c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTk8dVkNNHkpKHUlNS00aSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=d+EtJiBP5Z3S3mHDtFPAj8zv3Co/rfmZtxwkut6mTk1aQt+/NehcTpjhphJCw/3gnOOX8jYIvCciYuA0jn5tRtO0sCVUCtXNj9lNhdEwPENsqHRrmO8KeCfvKpxs2YGryT2pl4MgWe0IMMRR/7wD8xjTWGAzLe9JYZYzvmqsvUM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=TWtlvr4zDjoTBAf3EFdYAElBaIUumvPClnRxh8mCNaA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035634_143352_7739FF4B 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message.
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

The provider keeps a pointer into the auxiliary device's managed data
and prevents pm_genpd_remove() from removing the domains. Delete the
provider before tearing down the domains. Also unwind initialized
domains when provider registration fails and clear their initialization
flags after removal.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 6f51a04551d1 ("pmdomain: marvell: Add PXA1908 power domains")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 .../pmdomain/marvell/pxa1908-power-controller.c  | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/marvell/pxa1908-power-controller.c b/drivers/pmdomain/marvell/pxa1908-power-controller.c
index a156541803d8..d35e595f90c6 100644
--- a/drivers/pmdomain/marvell/pxa1908-power-controller.c
+++ b/drivers/pmdomain/marvell/pxa1908-power-controller.c
@@ -191,7 +191,7 @@ static struct pxa1908_pd domains[NR_DOMAINS] = {
 	},
 };
 
-static void pxa1908_pd_remove(struct auxiliary_device *auxdev)
+static void pxa1908_pd_remove_domains(struct auxiliary_device *auxdev)
 {
 	struct pxa1908_pd *pd;
 	int ret;
@@ -209,9 +209,17 @@ static void pxa1908_pd_remove(struct auxiliary_device *auxdev)
 		if (ret)
 			dev_err(&auxdev->dev, "failed to remove domain '%s': %d\n",
 				pd->genpd.name, ret);
+		else
+			pd->initialized = false;
 	}
 }
 
+static void pxa1908_pd_remove(struct auxiliary_device *auxdev)
+{
+	of_genpd_del_provider(auxdev->dev.parent->of_node);
+	pxa1908_pd_remove_domains(auxdev);
+}
+
 static int
 pxa1908_pd_init(struct pxa1908_pd_ctrl *ctrl, int id, struct device *dev)
 {
@@ -279,10 +287,12 @@ pxa1908_pd_probe(struct auxiliary_device *auxdev, const struct auxiliary_device_
 			goto err;
 	}
 
-	return of_genpd_add_provider_onecell(dev->parent->of_node, &ctrl->onecell_data);
+	ret = of_genpd_add_provider_onecell(dev->parent->of_node, &ctrl->onecell_data);
+	if (!ret)
+		return 0;
 
 err:
-	pxa1908_pd_remove(auxdev);
+	pxa1908_pd_remove_domains(auxdev);
 	return ret;
 }
 

