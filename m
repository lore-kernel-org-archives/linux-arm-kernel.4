Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3806606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=II+8TVJo;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bd2cJ6QS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7vpwmfJH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=; b=II+8TVJoRAYpYd
	hsnD3PaAlHnSgUpGLndJufEaTWm3o3U6OjpAoOxSfq/H1elOhdNTITMecqS+edCODtCRumA+iiYls
	CCeFP28FA0AuX2Pwj4te5TEwTPZdUAyk0f5QEmaYnC33FxAjIAGE1RF92e3zUemL7CYcuuNHCrR3o
	QDylaZ4YfDf9bM+ilquM2H+xm4NAk9DOsuw9TKCxyEQY9cnwi7TVPI/azFX2WoBk0qFjWqXOix4EF
	ZwFWCsuMBaswZbdd5kDykZTYx3U1IeRikbcztdicmg0OSmYS6aHj3mWDL/IT2KntWSn0aDGL6ZtrF
	Ft3L6tTscVf5VeTxb85A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfB6-0000000FX9T-3LtR;
	Thu, 10 Dec 2026 14:31:24 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfAx-0000000FX7b-2nXN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:31:23 +0000
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=Bd2cJ6QSpHnqirzg/sMCprMT7smUspn9NkdyTFq1n7ofRk6y/Ay9QN0dNbJE4exNiL9ggY
	y5wSlOgxxjfWF/SupY2p36kElVraLcJExIXraWsDipQaeXu+dms+rz1twZPLZwUs3dcoEt
	ci+MIxd356IW0h2dlTMjiDbDRsz0xjxCS0JhXYq6Ak29fhC+Ry2ehIvWei4NRlePrVFm+7
	OLsKDSMcoxa5DrTbwbnK831S50gChq/GuagMYZ38yRv0tYF+kRtwW92jHx48q0LPtAdh4O
	XGBHvAtrt6fdMvDrSCctbdcgsbLCdhjIuX8kfcyhrdYy7j4VEtm+jx+QbTTN5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=7vpwmfJHSYJ5p0r6CvTHAYCGmIBBTQKSpAMHjcyoRXruGVc8ijxTA7QNWzwW+Qkj1Af30H
	hLDsO3paLd2z8HAw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>,
	kernel test robot <lkp@intel.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/4] ARM: Add missing linux/string_choices.h include
Date: Thu, 10 Dec 2026 15:30:59 +0100
Message-ID: <4094a42557c36b607aa78d4f4de613619c14db03.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_063115_868964_E3423225 
X-CRM114-Status: GOOD (  10.95  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

str_write_read() is used, but the header where that function's declaration
resides is not included.

The code still compiles because the header is implicitly included by
linux/perf_event.h.

Explicitly include linux/string_choices.h, so that linux/perf_event.h
inclusion can be removed by a follow-up commit.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207232920.VE8AQ6qm-lkp@i=
ntel.com/
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
---
v2: new patch
---
 arch/arm/mm/fault.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..19575a1afa31 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -15,6 +15,7 @@
 #include <linux/page-flags.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
+#include <linux/string_choices.h>
 #include <linux/highmem.h>
 #include <linux/perf_event.h>
 #include <linux/kfence.h>
--=20
2.47.3


