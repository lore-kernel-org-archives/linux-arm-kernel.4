Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976A1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DhwyJSSI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCw5V4f7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z59oSzyUCuzcgC6ejc3BszidvxHERBW9cK1w0dD6PlM=; b=DhwyJSSI3nhiQR
	H4BXdMN2PkLu81XJM9Bm5FR+jYFGkKiuxKIWjsoubr3+vQ2otOdbnQzf3FbUoB0fKSCux5SRmH7Na
	wzJc9lJMCsiAcV1+kH2FByoS2iPlCXEJFPP/JuyumQl8eloIzUWCIuhcPZqu4aBBVz5mIzhudO8GU
	OsABncMsmRdPBKg8CJV3WjhmPAbYM790bM1z4xRIqwJVGM08nh/i4C67IjNdRqv+973wsWoeVQ8QN
	QCvadAzpNSN0xTxUy/OEYbzQsIp8qx7GMVCpvBeosCydBvURZkfSe9EUu7h3lXvnzBvd+0N1Ne0kb
	5j13iUtM26VL+QPg9fKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUiv-00000009OF3-1v50;
	Tue, 01 Dec 2026 20:45:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUit-00000009OEG-1FDO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:45:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDAD145314;
	Tue,  1 Dec 2026 20:45:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687721F00923;
	Tue,  1 Dec 2026 20:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157910;
	bh=z59oSzyUCuzcgC6ejc3BszidvxHERBW9cK1w0dD6PlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCw5V4f7cP1BBIvJ73o4iD1aYkUf2EYgpAAlN0h3an+JNMEjtvtF+9LVUniOMirY8
	 +jQOROFZlAtjOQiM2dhnenQixbBrF6fy66Hh+e/NH4B6nHqB/gaZAvO+t/PA57X4lS
	 wnhuQIDb2aOdlRuoo3Dbkjwtma+aNEybMz0yF1c/3nGWDkynYINRQvXNSP2n/gsv6f
	 nt9C9Ardwb3hZc8YMNvUlSlnv2W9kWi2rK0SE0sM8iTOgkTESxBH91uzNRJQxR8LwU
	 GYzqrDAgjmy34X6fS5h/UMqpZyZA2mvLKAvV8zZvwC8C4o33Uf5nq3kWTsT6JD3fzh
	 QOH1rgReFKkZw==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Neal Gompa <neal@gompa.dev>,
	Radu Rendec <radu@rendec.net>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-perf-users@vger.kernel.org
Subject: [PATCH 2/4] perf kvm stat: Add new 'ARM_EXCEPTION_FIQ' exception type
Date: Tue,  1 Dec 2026 12:45:00 -0800
Message-ID: <20261201204502.1813335-3-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201204502.1813335-1-oupton@kernel.org>
References: <20261201204502.1813335-1-oupton@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Align the tools definition with the corresponding kernel definition.

Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 tools/perf/util/kvm-stat-arch/arm64_exception_types.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/perf/util/kvm-stat-arch/arm64_exception_types.h b/tools/perf/util/kvm-stat-arch/arm64_exception_types.h
index bf827f19ace0..7dafd0fc941e 100644
--- a/tools/perf/util/kvm-stat-arch/arm64_exception_types.h
+++ b/tools/perf/util/kvm-stat-arch/arm64_exception_types.h
@@ -10,6 +10,7 @@
 #define ARM_EXCEPTION_EL1_SERROR	1
 #define ARM_EXCEPTION_TRAP		2
 #define ARM_EXCEPTION_IL		3
+#define ARM_EXCEPTION_FIQ		4
 /* The hyp-stub will return this for any kvm_call_hyp() call */
 #define ARM_EXCEPTION_HYP_GONE		HVC_STUB_ERR
 
@@ -18,6 +19,7 @@
 	{ARM_EXCEPTION_EL1_SERROR,	"SERROR"	},	\
 	{ARM_EXCEPTION_TRAP,		"TRAP"		},	\
 	{ARM_EXCEPTION_IL,		"ILLEGAL"	},	\
+	{ARM_EXCEPTION_FIQ,		"FIQ"		},	\
 	{ARM_EXCEPTION_HYP_GONE,	"HYP_GONE"	}
 
 /* Per asm/esr.h */
-- 
2.47.3


