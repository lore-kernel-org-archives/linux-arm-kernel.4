Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F14C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D0a9pmHD;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qgYEhmGK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FHPoDvEn1ec27NA7f6hoB6AdbeSgBZ2t5/LtQnPekYk=; b=D0a9pmHDKCAtSSI/CeTlQFQAfN
	3Kv0vFTFVxYG3Yjbw4aLcA2zKT8JUgjKr67mfNbo2DaUp6A9zdqvkXqYAqktAOUuf1zsLmfJx9ij1
	Ka7jB7T4O/DbnWGrE6de3XZ/6N+3EU8eKlXbj9YCbkmW6WrugjumhWLsWyXe6PzXpqgvJp4/agJdS
	wNrpCKwaDScknBTOGukU1276MQaa159I6oGpYprigEjWv2d39pKerT62VB185AjuFuHR88kmQ3z3A
	RrGyvWCJ0oowT6vru9YpxTSlUR/qoXhAt2wxFzPT+h7wg0xVHzqjEQBMpJgiyJiRp75dtYZwIAIB+
	BVvaLmGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVG3-00000003pLU-0VKD;
	Tue, 29 Dec 2026 11:20:47 +0000
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.26.1.71])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVG0-00000003pKh-2NdI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:20:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798543244; x=1830079244;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FHPoDvEn1ec27NA7f6hoB6AdbeSgBZ2t5/LtQnPekYk=;
  b=qgYEhmGKa/CJJfVDRXe11n4jBYxDBgiJNXEOe9sQcBsy0SeKqKM0E1iY
   113sv1FNvWvgJmkSrgBotYR/Bke9KlZydW9tggP6GM5U6sSipR1M02Xjm
   +a7rGsFykITfVA2MvJHIK9glyjZCtoSAWNqb/g4TK4G1XdCZg/c/SGRFe
   Uy7rFjmV6FA53Hb4EXq3U+c0fjWJVyKzPtd2qzWLbXIGCA4cJVwJCl4fT
   3jVkAnt0KHsH5Z6OB+jRmxrSsTUS4Jo6sreJeSQbL1dSwzjzD43ZldyVw
   YQb/0CU5dJskBcKT1TQG86KpvKpa5oBbI+Cljx+6uX9cbxCWuLp7GvqRe
   g==;
X-CSE-ConnectionGUID: kS8OvQYySzO473HPmBzWIw==
X-CSE-MsgGUID: R6oaGZPzQPmqGvgHmQsI9g==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38415479"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:20:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:19301]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.7:2525] with esmtp (Farcaster)
 id 4367a677-7117-499a-ab10-6a0ca141bcda; Tue, 29 Dec 2026 11:20:43 +0000 (UTC)
X-Farcaster-Flow-ID: 4367a677-7117-499a-ab10-6a0ca141bcda
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 11:20:43 +0000
Received: from dev-dsk-epetron-n-1c-c320696c.eu-west-1.amazon.com
 (172.19.87.150) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 11:20:40 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
CC: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Peter Zijlstra <peterz@infradead.org>, Kan Liang
	<kan.liang@linux.intel.com>, Paolo Bonzini <pbonzini@redhat.com>, "Sean
 Christopherson" <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <nh-open-source@amazon.com>, "Evangelos
 Petrongonas" <epetron@amazon.de>
Subject: [PATCH 2/6] perf: arm_pmu: Do not reprogram a running counter
Date: Tue, 29 Dec 2026 11:18:37 +0000
Message-ID: <20261229111841.1900768-3-epetron@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229111841.1900768-1-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_032044_652586_028338A7 
X-CRM114-Status: GOOD (  14.93  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

perf stops an event when it throttles it, and starts it again at the
next tick. An overflow handler may have started the event in between.
KVM's kvm_pmu_perf_overflow() does, because a guest counter has to keep
counting. armpmu_start() then programs the period again and drops what
the counter has counted since the handler started it.

Leave an event that is not stopped alone.

Fixes: 15073765285b ("perf/arm: Remove driver-specific throttle support")
Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
A kvm-unit-tests guest counts cycles on an event counter, which it
restarts after each overflow, and on the cycle counter, which it leaves
alone. The same writes start and stop both, so the two have to agree.
Cycles missing on the event counter, out of 1.6 and 1.1 billion, on a
192-core Neoverse V2 machine (VHE mode, HZ=1000) with
kernel.perf_event_max_sample_rate=1000, which is one sample per tick:

                            before the series   with the series
  restart after a delay              14065315                 0
  restart at once                      191507                 0

Over 250 more runs with the series the two counters differ by at most 2
cycles, in either direction, and they do the same without the series at
the default limit.

Before patch 4 this takes a limit of one sample per tick, because each
restart gives the counter a new perf event. Patch 4 keeps the event, and
a guest then gets there by taking more overflows of a counter in a tick
than the limit allows. At the default limit neither loses counts.

An LLM coding assistant was used for the investigation and to draft this
patch, its tests and its changelog under my guidance. I have signed off
the output.

 drivers/perf/arm_pmu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
index 115069565389..6d316daa09d4 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -301,6 +301,10 @@ static void armpmu_start(struct perf_event *event, int flags)
 	if (flags & PERF_EF_RELOAD)
 		WARN_ON_ONCE(!(hwc->state & PERF_HES_UPTODATE));
 
+	/* An overflow handler may have started a throttled event already */
+	if (!(hwc->state & PERF_HES_STOPPED))
+		return;
+
 	hwc->state = 0;
 	/*
 	 * Set the period again. Some counters can't be stopped, so when we
-- 
2.53.0


