Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91FC606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4BlRMD8P;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Lw1uWiy9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=McJCikQIwBFwy9iowjOt1F/vvceKl70w+B7Kde118OM=; b=4BlRMD8PZMmEJASH+RlB3nPBY/
	vEDJ7qnZA+PgCG/rNs/71VKag/GQ+XYLnOD27sgCzVquw4jvt4ipWS7Oppgjn7VJ4EOCwORQZtPkt
	AHZCk9QhfczaDVXSkrRf8k4ob/N4dCNCQZXSr6N95IkAz0iGMfAQCpTcSjIU3jSABBSaur5HT8Dqb
	eY/SrsRtT0uCqsVDbFZCNz+BidUtaHJvIz9riajtudwSsqYcO0tfjyrb3FxOTWgVvAXXIRHbxYVon
	cQ3S99YHI7NpCOA3yGqzdk+Aj0x1lOTGuMDUqgr+sjWUbyfuwk872shI2/1w0/2YX9DLKCsNm1FiZ
	EZSDnhTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqO2-00000004SFb-17FC;
	Sat, 19 Dec 2026 09:05:54 +0000
Received: from out28-169.mail.aliyun.com ([115.124.28.169])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqNq-00000004SEI-3eDr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:05:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797671137; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=McJCikQIwBFwy9iowjOt1F/vvceKl70w+B7Kde118OM=;
	b=Lw1uWiy9MmvujmM5+clxtZcgXGvrtumjl2E51qJi5LIG+TonFTTCICoIcF6pXjZaC+3HfxZlN1yi5FidlmK05jYlnp0esCL+Hqd/25X7XBqwi2l2R5g2DtJZMcX0orgEyAXeMfYmHTyR9D1aqKULK+tdVdu/0DjnfQkPUlJIbAk=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07458159|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00972648-0.00179915-0.988474;FP=4357638481270916759|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kRZsSI6_1797671134;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRZsSI6_1797671134 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 17:05:35 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Lin Qiaojie <linqj@xiaopeng.com>,
	Liu Chao <liuc63@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf: arm-ni: check the node id reported by the hardware
Date: Sat, 19 Dec 2026 17:05:34 +0800
Message-ID: <20261219090534.1866489-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_010543_537496_E813948C 
X-CRM114-Status: GOOD (  11.90  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm_ni_probe_domain() reads the node id from the node type register of the
domain, and arm_ni_init_cd() uses it as the index of the component into
the array of components:

    node->id = FIELD_GET(NI_NODE_TYPE_NODE_ID, reg);
    ...
    struct arm_ni_cd *cd = ni->cds + node->id;

    cd->id = node->id;
    cd->num_units = node->num_components;

The array is allocated for as many components as the hardware reports
through the child node count registers, which is not the same number as
the highest node id, and nothing keeps the two in step.  A domain that
reports an id above the number of components makes the probe write the
component structure past the end of the allocation, and the error path
then uses the same id again to clear pmu_base.

Refuse an id that does not name a component, and keep the error path from
using it either.

Fixes: 4d5a7680f2b4 ("perf: Add driver for Arm NI-700 interconnect PMU")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/perf/arm-ni.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/perf/arm-ni.c b/drivers/perf/arm-ni.c
index 03a1c6bf9223..3ae2e9ba103f 100644
--- a/drivers/perf/arm-ni.c
+++ b/drivers/perf/arm-ni.c
@@ -524,9 +524,13 @@ static void __iomem *arm_ni_get_pmusel(struct arm_ni *ni, void __iomem *unit_bas
 
 static int arm_ni_init_cd(struct arm_ni *ni, struct arm_ni_node *node, u64 res_start)
 {
-	struct arm_ni_cd *cd = ni->cds + node->id;
+	struct arm_ni_cd *cd;
 	const char *name;
 
+	if (node->id >= ni->num_cds)
+		return -EINVAL;
+
+	cd = ni->cds + node->id;
 	cd->id = node->id;
 	cd->num_units = node->num_components;
 	cd->units = devm_kcalloc(ni->dev, cd->num_units, sizeof(*(cd->units)), GFP_KERNEL);
@@ -746,7 +750,8 @@ static int arm_ni_probe(struct platform_device *pdev)
 				arm_ni_probe_domain(base + reg, &cd);
 				ret = arm_ni_init_cd(ni, &cd, res->start);
 				if (ret) {
-					ni->cds[cd.id].pmu_base = NULL;
+					if (cd.id < ni->num_cds)
+						ni->cds[cd.id].pmu_base = NULL;
 					arm_ni_remove(pdev);
 					return ret;
 				}
-- 
2.50.1


