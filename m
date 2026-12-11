Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D48606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LCdrUwVb;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f0aqYUn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gf953cZSQCdImmHGteP/jTuA7hytekTgSk0SxMqSUJo=; b=LCdrUwVbDdREI1
	eb0nkqtqjqGEGeiGZl9PgDDz24nzJUr4TAIl3eAS/5r1MBtvOOSS08NTHky9SBPM494wqvTUh6m2Q
	SpTvCI/tOsDO3N6lC8ZtXp1Nolo3pKHzO34TpYJ71v6cgvpL2JLvGky2Su8TPXZ3GB6Y+wSRTmiKQ
	64bbDLhZ6fKM04HUlpuQXPKK4bMciAisX/+CTRr3OaSeuuDG9B+HSwY0XvNLlT0B/tixMITu6iO4X
	j3BlPeIwRIfYNv+9aU/Gl1admbEnpKrchn0XgWGHYpj6BWFyz+4x9SFXosVAkGEjGl0Upsrha1ROH
	zr5xcytvkHDkZiSvyf6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwf6-00000000AaI-3Qo0;
	Fri, 11 Dec 2026 09:11:32 +0000
Received: from out-77.mta1.migadu.com ([2001:41d0:203:375::4d] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwep-00000000A9b-1uyP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:11:18 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=f5Wq1GBLelv/vlmdViy3g5Rko+KW6ccOr0u/NPvSXpI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796980273; v=1; x=1797585073;
 b=f0aqYUn5LNwkDNmbVh0YNPp+1KlwZ2Yxc3TRQfEiogxdF3bnPr67KZ7ewtC982csdgiCA3Qt
 pGNScFZMkX3JoLp0E05A2GPkOSy0OpKF18PmX+S59OGMUmb3HCk0BZo5MLT3ZMawL52lQalpP3x
 Qc47a/CLFgCQc3Rqy59JzciQ=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id 9a96aa416689bb0e;
	Fri, 11 Dec 2026 09:11:04 +0000
X-Mizu-Trace-ID: 9a96aa416689bb0e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Fri, 11 Dec 2026 01:10:30 -0800
Subject: [PATCH v10 10/10] tools/perf: Add RISC-V CounterIDMask event field
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-counter_delegation-v10-10-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
In-Reply-To: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
To: Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Atish Patra <atish.patra@linux.dev>, 
 Anup Patel <anup@brainfault.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Yunhui Cui <cuiyunhui@bytedance.com>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_011115_682484_860D7E63 
X-CRM114-Status: GOOD (  11.41  )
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Counter delegation lets supervisor mode choose the hpmcounter for an event,
but the hardware may only allow a given event on a subset of counters. Add
a RISC-V specific "CounterIDMask" json event field, handled like the other
arch-specific entries in event_fields[], that carries the allowed-counter
bitmask through to the driver's existing counterid_mask (config2:0-31)
format.

The value is the bitmask directly so no counter-list to bitmask
conversion is needed, and because the field is RISC-V specific it is a
no-op for every other architecture's events (unlike the shared "Counter"
field).

Signed-off-by: Atish Patra <atishp@rivosinc.com>
Reviewed-by: Ian Rogers <irogers@google.com>
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 tools/perf/pmu-events/jevents.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 862b24e0a2fba..bbef8fe3022d3 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -390,6 +390,7 @@ class JsonEvent:
         ('EnAllSlices', 'enallslices='),
         ('SliceId', 'sliceid='),
         ('ThreadMask', 'threadmask='),
+        ('CounterIDMask', 'counterid_mask='),
     ]
     for key, value in event_fields:
       if key in jd and not is_zero(jd[key]):

-- 
2.53.1-Meta


