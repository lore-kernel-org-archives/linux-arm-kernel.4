Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849C6606A6B0
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hrQ9iexE;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jcGuHnhL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:Mime-Version:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=; b=hrQ9iexE2OuE/umjc7e1/kcZgl
	uP1ltEJaw6fQgB7q/WrEqDer4dSzTbiPV7ZcMbNSs1yE+/UeKvTlQQK0QxL2H7dkHbI2mpOY71qZI
	ZnKtEI1GYcDW5CNQN9TZCg2sCGKCwEGvrjyAY66rEDtUnM63zn+mlJaQREwvQhBpXS3pvaunEI2Ix
	2zfHoz448egDKHr0LZlWXCLbPi3ZRZmXemiQ0DTjUpABO+sb+ytYV6tb45l7Nl/OsiWaoO3ZxwMS+
	RN94j7kC55LptpGNmPbPSfMZlo1Egwrp1PvVa97KMqeW5H+n9p/x4mDn18qPXztcdQgs5xHqTrh7t
	Rzr9dZgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj8J-00000007pmp-49Bw;
	Tue, 08 Dec 2026 00:32:39 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj8H-00000007pmO-2Z6x
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:32:38 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4cc89e86e9eso4896972b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689956; x=1797294756; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
        b=jcGuHnhLB3Y+hKaYGdkeifXSkUseRMVpCUxteBTOPgouCTt6gv/zyy5GsvEu7SrVd9
         e13pO9mrR56Nn58R/ZB9t1k3vRlzSyE2VI4jXvRCPoW9CwEJGTv8sCKuGFcvFkzFb4Zf
         Ib4CPSPZNS/Y29IMp4/uqJmxbA8itLc6xcOEVJQok4htvtrJvfMr5ZTYgMEutxUItUrz
         9gV8JOqkowFJsQ9+tJHHB30TqKFjZr4K3jjKf1BFDju8JMJbcQ0n+FogFYj2hn++8ri+
         eVHl6HaVE93kdOYfXfVq0aYOVqZ8PlNEVvcXrTosOEWlLqrJisg1QvgPZMZADgEJqRje
         2/eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689956; x=1797294756;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
        b=0ZUUZyLHGfPE7yXQDXrv5PZpbL4TcFjZ1UFUUidQnr2GIf3pTOBK5FVzhKGF7DEH/R
         7A6CVmiG6gWekgukxtPmXQxPffmNAVoVZlzky9miMlJn8AasCUObaC6ZM0i+f02le4ro
         4/sR3RKBfAOeyHi6t2y+C80JdexEi85Fru+9PKrqroIs6jNcdbNAtBMCXWOtK3ogcJpn
         0qmqQwYcuNH/p9NqVaLKrAGX5WgaLp7DbGs1vS0sZMHhik9JccBaOBGws4TFjFSOu7RE
         GKex6K3QDCaLCqHckcKZH59qH9lWXuYsZekrfdy3XyUIUf6dlk6l4Rfg58osce5y9XUG
         vbWA==
X-Forwarded-Encrypted: i=1; AL+hErHpvSKuQtmBHsA3vn+DmTNDK76QszEP2adcSRlAgpFmCD67U0wWVppkYr0gMobRqNLKR7y8K6ocmg5bOLQAzL3w@lists.infradead.org
X-Gm-Message-State: APuU4Z/M1CbOoU2RmCP4KLhXt7uTcGFywtAFO8utF3MhVRN8U+ycIwFz
	jGR05f9M7mKbnmypzKdYQskRRJJRxFEm8q3KMftj+JXx38NNaAxA4APsmFCZ7dq5l89SnzYxFQO
	c4zLa9g==
X-Received: from ioi24-n1.prod.google.com ([2002:a05:6602:c658:10b0:9ea:82ee:9a23])
 (user=ctshao job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f60:b0:572:f1d1:d6c2
 with SMTP id 5614622812f47-57f205e37a1mr13343876b6e.18.1796689955712; Mon, 07
 Dec 2026 16:32:35 -0800 (PST)
Date: Mon,  7 Dec 2026 16:32:33 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208003233.2129953-1-ctshao@google.com>
Subject: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read hit/miss metrics
From: Chun-Tse Shao <ctshao@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>, Stephane Eranian <eranian@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, 
	Will Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, 
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chun-Tse Shao <ctshao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_163237_658198_FA3CA00F 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add L3 (System Level Cache, SLC) read access rate, hit rate, and miss
rate metrics to NVIDIA Tegra410's uncore-ucf.json using UCF_SLC_ACCESS_RD
and UCF_SLC_HIT_RD. On Tegra410, the SLC in the Unified Coherence Fabric
(UCF) serves as the per-socket unified L3 cache.

The metrics are placed in MetricGroup "UCF_SLC;l3":

  ucf_slc_rd_accesses: L3 (SLC) read accesses per second.
  ucf_slc_rd_hit_rate: L3 (SLC) read hit rate (%).
  ucf_slc_rd_miss_rate: L3 (SLC) read miss rate (%).

Clamp the denominator of ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate to
max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit rate stays <=3D 100% and miss
rate stays >=3D 0% under counter multiplexing or boundary skew, while
keeping ucf_slc_rd_accesses on the single event UCF_SLC_ACCESS_RD.

Signed-off-by: Chun-Tse Shao <ctshao@google.com>
---
 .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json b=
/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
index 9cb964f7c53d..8df2498da49b 100644
--- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
+++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
@@ -760,5 +760,32 @@
         "BriefDescription": "Average SLC-to-memory write bandwidth for rem=
ote memory, for traffic initiated by a remote socket.",
         "PublicDescription": "Average SLC-to-memory write bandwidth for re=
mote memory, for traffic initiated by a remote socket. Includes write-backs=
, attributed as described for UCF_SLC_WB. Data-bearing snoop responses to e=
victions by a home SLC in another socket or a connected GPU's GL2 are not c=
ounted (see UCF_SLC_WB).",
         "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_accesses",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
+        "ScaleUnit": "1accesses per sec",
+        "BriefDescription": "Average L3 (SLC) read accesses per second.",
+        "PublicDescription": "Average L3 (System Level Cache, SLC) read ac=
cesses per second across all sources and destinations. On Tegra410, the SLC=
 in the UCF serves as the per-socket unified L3 cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_hit_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_=
SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "L3 (SLC) read hit rate.",
+        "PublicDescription": "Percentage of L3 (System Level Cache, SLC) r=
ead requests across all sources and destinations that hit in the SLC's L3 c=
ache or in a peer requester cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_miss_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) - UC=
F_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "L3 (SLC) read miss rate.",
+        "PublicDescription": "Percentage of L3 (System Level Cache, SLC) r=
ead requests across all sources and destinations that miss in the SLC's L3 =
cache and peer requester caches.",
+        "Unit": "nvidia_ucf_pmu_"
     }
 ]
--
2.56.1.987.g2ec0ab4260-goog


