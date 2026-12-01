Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D55D606A332
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3j17M8Da;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4W3lSsVX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S6RnP8lsBCrL9iXZ51hOBkxY6vwgDuaD5Nc0JISC3UU=; b=3j17M8DaTfVijR8OEG9rn2KAeT
	UxGyyUS7EEJ54ESTyx3O7G1ZAvSXa1OStg93VYh36GvjO1x0cjPMT8gzCfYiDGrHMgrbAK7u4S52f
	AJTQBB3tZSogh/6LYY7W3H+iWSQKHDL5fdU9Heqzs51MoHx1AMOHM5js9pDBt/Sk0oKJEH/E6ptT3
	nvOugFgqiO3GxV3NtPQ2iQZK5JRCQzbkras5QtzlMSQ77LFri9AQaBP2cEbqdSIrvXaH8aswKRzDv
	oEpTPjEJv10Zovm2vbxI6kIQSA9o3774JWS0f7y5uztC6D6j2rcM7wt31wilnGV26HVAa+qRL/wZI
	1FUEtahQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDKi-00000006IPO-0xr4;
	Tue, 01 Dec 2026 02:11:04 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDKe-00000006INS-1Pop
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:11:03 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S6RnP8lsBCrL9iXZ51hOBkxY6vwgDuaD5Nc0JISC3UU=;
	b=4W3lSsVXjmiDeDQVhdh0kou7N4y4aPK841G1Y206VJvYhpNuQy2N7FQInsw7mWyc8eLuBbSDM
	rMu3+a1e6FMiqhLPlHLEPbJ0pXVbJqXctZO5gGjoTJhsqGqYlI5LI2Qu7Y5GuI7DqoIzZFrDIz4
	JO3sgolaoIE8V5RIBZqqTrA=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jdkr55rNQz1K971;
	Tue,  1 Dec 2026 10:10:29 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 4D3AB40578;
	Tue,  1 Dec 2026 10:10:51 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:10:49 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-acpi@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <lpieralisi@kernel.org>, <guohanjun@huawei.com>,
	<sudeep.holla@kernel.org>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<rafael@kernel.org>, <lenb@kernel.org>, <wangzhigang17@huawei.com>
Subject: [PATCH v2] ACPI/IORT: Use the correct ITS node in iort_pmsi_get_msi_info()
Date: Tue, 1 Dec 2026 10:10:48 +0800
Message-ID: <20261201021048.568-1-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemo200006.china.huawei.com (7.152.185.252)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_181100_549740_CC6DDF9E 
X-CRM114-Status: GOOD (  10.06  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The helper reads the ITS identifier from @node->node_data (the device's own
IORT node) instead of the ITS node. The value contains random bits, so
platform MSI setup can fail or program a wrong translate frame.

Use @parent->node_data, as iort_msi_xlate() already does.

Fixes: a97efa5ba594 ("irqchip/gic-v5: Add ACPI ITS probing")
Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---

* From v1 [1]:
  - collect Lorenzo's Acked-by (thanks!)
  - add Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/20261130130445.1033-1-yuzenghui@huawei.com

 drivers/acpi/arm64/iort.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/arm64/iort.c b/drivers/acpi/arm64/iort.c
index 1020ac953e42..a0bc420ef48e 100644
--- a/drivers/acpi/arm64/iort.c
+++ b/drivers/acpi/arm64/iort.c
@@ -721,7 +721,7 @@ int iort_pmsi_get_msi_info(struct device *dev, u32 *dev_id, phys_addr_t *pa)
 	if (pa) {
 		int ret;
 
-		its = (struct acpi_iort_its_group *)node->node_data;
+		its = (struct acpi_iort_its_group *)parent->node_data;
 		ret = iort_find_its_base(its->identifiers[0], pa);
 		if (ret)
 			return ret;
-- 
2.33.0


