Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2444B606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fABCmx1C;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UsdiR0wa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=; b=fABCmx1Cy7BVcP
	7VIU3+kwA12Xck99fYh5U0pp70yBGC69L2JrJzXIK41vvktcV/P9adIDif1GEPL0zEWCnI1sAUedK
	/t2uFryh7e02XZvU3JVOidDO3l2y3jyxMm+Kx9XKcIkebd8qFvcxHEo0W9mBIS/2h1P4z4FFJbdGx
	psN6s9IY+SanxWt+ZBd0U8eRTVy0J0otQJ6r0ChdPC/y5oEYx1l1PXRHgpywFqAbDbBp9D+wzWwE1
	0QOcXv79xLgprnGB28Aquc7bbZyveNoN3PR+i34lWSUuKQGPxSE3mIemPmpZnD70UWWFj8nJQyWTM
	Z5X+D1P7mA+8724pe1Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vs-00000004Z5X-215A;
	Mon, 30 Nov 2026 12:56:36 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vZ-00000004Yu4-3x3L
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:19 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so80892305e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043376; x=1796648176; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=UsdiR0wal9GX8YSKtxfbk3gZPB4jqI3lDIIR8UCgeZ2Xwi9jh4bO86btWC8mlRR6/u
         zYi/k7AJbaQKrUBM6Ks00jN+xtGu4/PKVY02t02hFx8r57j7nZZPs8jJysyrrrdJhK6/
         uIDPKjpLp/+yaX8NVaMvciS86nof+2PuFD4WlJmo2YB6K8Hj9pvd2pL+rDBvzzelXenf
         Q7ryIyWHsIKzD0ijoS41GEA0cP1OXYW3A3kMe48X8sA7yjdQXxuwofbdddVe+zpuR2wU
         aJ0iFCVIqAkd1sYbvTaemMrJONQprP5TLl+Nqd4jNSwA1Lj9FzmGu9FjGC1v+qPR3L0e
         DpmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043376; x=1796648176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=EFWAPyEgVCskWWSjsXyF1DI/QnxPlO7JYuwjwUFGZRfbzajzwNAidrnwcYGjVvK2Ux
         f3u1OFs4qUiEUWA9CZYbfvW3ybM12mIGtgMnPp/ylSl+v5jRQnfHB3L1sghxN6VuMO1+
         HZ9dgvbejZCERbpjc3WDD+62PVmW2KgDGIz56Fo1XUIbNgoAAXK8H2qjpe7VP5PTxab+
         PMSXXCD4c11zeo8PbCU9+mrJZ+G3MzRyxSjON7J40D25zggJHwJK1fft3BjBX5BdeSz+
         Yp0Bfq+JevH3/DkKtZq+WiH2ljZZh0j95zOtnBQ9a1et+up5sSwpIvFNILmbZpsoIP14
         /baw==
X-Forwarded-Encrypted: i=1; AL+hErF84dtxA9wAGGwUHY4YUGBJ7LuKY2XxbW+w91w/hCBWITpfFQ9JAVJcMn8+90+sgoJ2Ed9j+qtZRQorG/IHsGEP@lists.infradead.org
X-Gm-Message-State: APuU4Z/Y45Ek5TFOlyIrU0wNj8abzpwUe/LlXgqpIiy6KNt2PvzousQN
	7IrR/7XgXd274oSxEbPX+Qgf+G2a5iVeAPBoH4YZDYTjwR73nb4vFlBKBGZY9mMn1aM=
X-Gm-Gg: AZFdTZcV38X+osQtVqJ0G+mxUkLhzjdaQb9svJgrp0POV/iBYpqa2oi6fBtQWmouPwq
	b8Ab51wC7+BmkQNI5qoMF7r/chQoMJker7KfGwjCb1SSAeML8epbGeRaaU2sb+GThUTtFjVck8O
	LFkKxFKxZAwpL4j5g/xM4oYb9WrLlXev8D/bCbggCcwLNJVvDYfJlRItaJvH5C6AOqh6Ff4wMnY
	BzOOZQsNBT08M+OuUc3Oj7RRurnTmFPSItIAImW6jrkyvVLLk4eOruMj/VnXwrTCJnK5IbX65N5
	2GT9C8IjPd5TsiaCQFuD3B8L56dYqsC7XJqwZWbt1mQj2imlZiSUxqQrcvwdOQmGfN8g7FfbPXy
	ZF4Fh6x3OQ5BEj2xv2qtAQmXa61felGCetczlvyBul2aOxoKYPhoXMgXqYi6Jzl/VBqSBgSiYyP
	5/01jaNk/ALgkM1IFITtaQ6wmCdYoFRNPKe62KhOFm4enplFspB96+DaK07BKnWxHwAbfm7bRDQ
	Ku76wJ+CWAk0fIr2GVYza1amp4UjTremubR/ALPhtw4yF5zrFIfNARkcODNeVGzyXyTZ+8/j9ow
	lrSSZarFzk/SNnZDMgUlKnWC2v7UIxu6
X-Received: by 2002:a05:600c:a11:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bb88812c92mr698234405e9.18.1796043376370;
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:26 +0000
Subject: [PATCH v5 14/19] perf cs-etm: Don't print missing buffers in
 snapshot mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-14-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045618_032937_DDC3A512 
X-CRM114-Status: GOOD (  14.36  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver produces lots of AUX records for trace data that was never
captured in snapshot mode. Downgrade this to a pr_debug3 message as it's
only an error in normal mode.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 66a2dbc856ac..a75b550f1267 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3380,6 +3380,9 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	struct perf_sample sample;
 	int ret;
 	struct auxtrace_index_entry *ent;
+	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
+						   struct cs_etm_auxtrace,
+						   auxtrace);
 	struct auxtrace_index *auxtrace_index;
 	struct evsel *evsel;
 	size_t i;
@@ -3433,8 +3436,10 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	 * don't exit with an error because it will still be possible to decode other aux records.
 	 */
 	if (!found) {
-		pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
-		       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+		int level = etm->snapshot_mode ? 3 : 0;
+
+		pr_debugN(level, "CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
+			  " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
 	}
 	ret = 0;
 out:

-- 
2.43.0


