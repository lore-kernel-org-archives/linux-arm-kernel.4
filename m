Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378F8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ywk/bUrX;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jdTl65J4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uwMeOVtmLvo201HVzW6i9ZD1ATJ7QMNCmOleLpWKniA=; b=ywk/bUrX7XS1EDomEx6tJEHaTs
	3r3+W+W3QLA1cNR9P4Iks+AQjvbWHll5AUWXYpQjadKd5nH0/vdH6XEay6lwmLk86URfQoftx/x22
	CgxDLZLPk9QOLjBYJ/JvEdmo18r0cK18IIQWJgsookCJ9lInOWo0TcGRanZKxtir4Dde25YV0qHdb
	bFwfSkL4fo20XCbItfDl3okcjBSGCzDbMAOveRpkhCRBwZyNmQ08BzI8rSpleZqibVMaXNOBnIWkK
	UlY4CZN+v5hX3A24ZFrhSc00Zsw5PSYtzUHIGyvOxgo7i+Wojv/1G1Dv/QGqPKSQ4Tzr9DEAU4KmV
	+bIClajA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUjX-0000000DkrI-0thY;
	Thu, 10 Dec 2026 03:22:15 +0000
Received: from out30-97.freemail.mail.aliyun.com ([115.124.30.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUjS-0000000Dkqb-1vun
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:22:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796872922; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=uwMeOVtmLvo201HVzW6i9ZD1ATJ7QMNCmOleLpWKniA=;
	b=jdTl65J4pdy0VjjX2dLnr/ZaoDWTyj9U7o3uqQsGKsZ60pDvMQe8Rs3AdZAxqI+VYDjEbk1p1gt+y9Yl0owBJ3Yj1p0g9ZTZSKwAT9gHae/YOQyXUnx/+uwe2TfIHMQ5Pr2HOK//OEFOlWIMfelxbf8t8M4dH/2VJKByWJSiCCw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XGvNbV0_1796872912;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGvNbV0_1796872912 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 11:22:00 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	will@kernel.org,
	bwicaksono@nvidia.com
Cc: john.garry@linux.dev,
	james.clark@linaro.org,
	mike.leach@arm.com,
	leo.yan@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	sauravsc@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf vendor events arm64: Fix Tegra410 load average latency
Date: Thu, 10 Dec 2026 11:21:49 +0800
Message-ID: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192211_115980_2CD38AC5 
X-CRM114-Status: UNSURE (   7.73  )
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
X-Spam-Status: No, score=-27.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The load_average_latency metric divides the number of outstanding loads per
cycle by MEM_ACCESS, which includes both reads and writes. Since the numerator
tracks only loads, stores incorrectly reduce the computed load latency.

Use MEM_ACCESS_RD as the denominator so the metric divides outstanding loads
by the number of load accesses. For example, 100 outstanding-load cycles from
80 loads and 20 stores currently produces 1.0 instead of 1.25 cycles.

Qoder, an AI coding assistant, identified the metric inconsistency during
review and helped develop and validate this fix.

Fixes: 86ff690f45cc ("perf vendor events arm64: Add Tegra410 Olympus PMU events")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json b/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
index 59474ccb7417..af71ec6f90da 100644
--- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
+++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
@@ -630,7 +630,7 @@
     },
     {
         "MetricName": "load_average_latency",
-        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS",
+        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS_RD",
         "BriefDescription": "This metric measures the average latency of Load operations in CPU cycles.",
         "ScaleUnit": "1CPU cycles",
         "MetricGroup": "Average_Latency"

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.47.3


