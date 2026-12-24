Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB363606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 07:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hezAhpji;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rpAyY2ZR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WIaNnya/qTUru8LsOagCbfJEkxRa6Js3giNhG/xdo7k=; b=hezAhpjisgHwPk
	fzodZltt6wWWeaVtWKhoRz4A7TvPyhNEo0qzO1qaNj9l2WO1uG4OtsThR7IAAKSEBAhLpQZ5vquGr
	wvUl/eRLuNclK0Kc2GfjUWMTUXolHw43wfT41TaxyKbDPU4gABsEZSa9qAuFSBRr8BKk0V7J7wPeY
	Lsdvdf8Xr4/jJ5FGQ3ewsyjTcFE/yw5z+sOto/zR8K2V3AtM9OyNun7Meh6+NnnN8a1t7w4xhLJMV
	GFKHNHntX/KU5yaYZPDILr6WeV7dkLk+hIqnjJA81xPDWunv7LBt2fFCbgyPmeRNDqpbd6dj3e0fQ
	Yq2WnPeJt547rDjF8wag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdMM-0000000EdHE-0ckT;
	Thu, 24 Dec 2026 07:35:34 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgdMF-0000000EdDP-1gPe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 07:35:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097725; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=WIaNnya/qTUru8LsOagCbfJEkxRa6Js3giNhG/xdo7k=;
	b=rpAyY2ZRuYjwYM4nQLTEIm+j5yTmL16P8MGrMBLdxhzvrkmV6kqDyUBqizl5Tr7oP9m4FKcvNAe64UfPTuOtz6nGihXmoU7YOObznITeO0jWn+JKf0sZgQCcaUFzvAnWHXjiv4KLHfWmRbxZAE2c+opjwkEh+BuFbthiVZNzkyk=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R951e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XIPoW8d_1798097723;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoW8d_1798097723 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:35:23 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Saurav Sachidanand <sauravsc@amazon.com>,
	aghayev@amazon.com,
	juew@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 1/2] perf: nvidia_t410_cmem_latency: fix cpuhp state leak on init failure
Date: Thu, 24 Dec 2026 15:35:05 +0800
Message-ID: <20261224073506.2881836-2-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
References: <ah2gKxlr8mBSSg9f@willie-the-truck>
 <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_233527_637475_CA38F2DB 
X-CRM114-Status: UNSURE (   9.22  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Saurav Sachidanand <sauravsc@amazon.com>

If platform_driver_register() fails, the cpuhp multi-state registered
by cpuhp_setup_state_multi() is never cleaned up. Add
cpuhp_remove_multi_state() on the error path, mirroring the cleanup
in cmem_lat_pmu_exit().

Fixes: 429b7638b2df ("perf: add NVIDIA Tegra410 CPU Memory Latency PMU")
Reviewed-by: Besar Wicaksono <bwicaksono@nvidia.com>
Link: https://lore.kernel.org/all/20260514010629.76558-1-sauravsc@amazon.com/
Signed-off-by: Saurav Sachidanand <sauravsc@amazon.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/nvidia_t410_cmem_latency_pmu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/nvidia_t410_cmem_latency_pmu.c b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
index f1eff644b0ba..71b2f04b57f1 100644
--- a/drivers/perf/nvidia_t410_cmem_latency_pmu.c
+++ b/drivers/perf/nvidia_t410_cmem_latency_pmu.c
@@ -719,7 +719,11 @@ static int __init cmem_lat_pmu_init(void)
 
 	cmem_lat_pmu_cpuhp_state = ret;
 
-	return platform_driver_register(&cmem_lat_pmu_driver);
+	ret = platform_driver_register(&cmem_lat_pmu_driver);
+	if (ret)
+		cpuhp_remove_multi_state(cmem_lat_pmu_cpuhp_state);
+
+	return ret;
 }
 
 static void __exit cmem_lat_pmu_exit(void)
-- 
2.47.3


