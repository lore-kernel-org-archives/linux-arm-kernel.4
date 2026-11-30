Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E578E606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vVK3oaWr;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VMFCixxM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=; b=vVK3oaWrcrSLGe
	O5aATgXSq+QdbjB71E+bqA6xwstbts03bbsffwycLLr9n8HdM0JuzzqucZPX56rpIXvuhn10JBCpt
	xb0fst+v0qi1LoZBlz5IX85A7T06VLX0g7CPPTCDIsw/8Z3vpmrUKAZE5cjbbyHoZnfTrb08q3T4e
	p7AU9Uz18NwExig4pcL21jFsmkIpyKWR+IkhbpBKpFdnCMPOfzRnCdFJk76pGy8NEb2lrkg2EeNwu
	SpYxuLhUpyD1NYWeW3eUei9DkG3z9bAsM463JC9kbd1CqP0mpVQr5prJI0KKjWzgkxgea5gGVao2a
	ftsmxOclW3VpPO9kBRlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vq-00000004Z2N-44Wk;
	Mon, 30 Nov 2026 12:56:34 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vN-00000004Ymi-1b16
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:07 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so86844635e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043364; x=1796648164; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
        b=VMFCixxMuBPxnmSmIK34WWzZP2U5nQ1KfScfgkT0urn2YHY9P5nBP+uwXmUDENXmD1
         KTcOhXebcHrD1SosXimlKYPQlSh0kWG3xgW0KnNXAnuY81Qr81ytwiwolTPz43JGLH4b
         Fz/Bab/KgAOAtRgC0hX57alCfjdHmeIa2k7FJaKQ1FHphAmxwli5alsvEYrSBozqDiqI
         x+YJ/gmcCf92+4MSwISiFXyYVyAiyimfF4XjIIE3Z76YR77EQaQUq3z1Imy5+nBiQPPz
         ZMqBLGcTSneiJlb1erGdrE54fxiDBJ0oZzG2WOzPEocHG/hbRvWFuO987NmVzYDz5vTW
         oTxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043364; x=1796648164;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mxHV54FaepsT0awIaKF0UBCSCGNTd9UkndG6bdXB1r0=;
        b=Ax1wB+TmdX3pXpVfS+GAQrB7j9Cq87QIc8ycL6c+dfmeGCZ4Scc71Z0T8Geg01uioS
         /BXG3/SwAkyIPR2YL0jkRr4kVNct41BzbvghWOL9U0dM/bH+Dlc3QXH8NSAYb4uDihdQ
         HzYEHoWjo9Ni4p42R0GHGz+V6tIPqKwNwCXQYyCBEVg1U7uN+BK929wf8ob5W8wHm3rt
         xu0K2Exg/83ZnvEp30QXJ8dWR9y6gxFQtvh6//7+9QIkgbVuskQRpOZNBzIGVD3RHukd
         mCgF5OIw+d16HkWnCMddk7aCwv75vwcgMkUlhzj6ic7m34Ts4dekKIwMruFv0iMkepa6
         +9jQ==
X-Forwarded-Encrypted: i=1; AL+hErHjnWobIK+Uf7AYElOkl+4MR3ZHKNuCrRuYcbYGWUAbzYGWiqwxgjAJW12BDFW+hzFeR4TU0qkG3BhpDk8Is339@lists.infradead.org
X-Gm-Message-State: APuU4Z+oX0scLBGCTwuzyexvMn7W61BHgTx1B2LZOMm4JF36pr4Fz9AJ
	AmedmOY9pmaYnR2vQ/N4B/WmPZcCOTrcZR7Yv6S3O3mP/G7BCij5s5H5w7fZ9SqgdyA=
X-Gm-Gg: AZFdTZdJ3rWgiKNScqk0yybynZ//4TKJBhIhbEks3fLp1Hos3sD2m/AFaV64+EuS1oj
	nJsGdVKZNbLjzgdqtg69tBM9YfFK9Rh500Vx9Cwsb1GXdoI8/WluzT6oHo0diTkZVewlVkwe4yi
	I8aono3csyA/w6uOD5i7bGg3dBgZSt8/KdV61mHjXwj61wVgVnwqxcjrF/n5X2PmujQh+r+JA4m
	Lkb3iLKP1dVmxMWwYxux1vjfCbijMS/7BJi5rCZ+zM03H2+lb+YtNbbt4ynjyVUeWr7mWCh1LgD
	LAiaq9xLM++7NVRDP7Tp4O4P0Mug3FiMMGhRfRvH+hy48sCfU8n51zQXkhmBkfMz6rFE78WojIK
	0CR2+V+TWzADWqN4TIgHg2w4UdoSBgtinNip6V3Ft4Dw1NpzOrfyySGETkl0m+8AOrrPgnghPDs
	h5Oda31+wDDKFy/5ebNdFeIUlneokooZeeo5eapio7fn23jl1UiFN5tt02hH3PKJ01tGov0TvYw
	VPuCbs3qgRu4TiY4ICCfnU0XIgZWUM9oE4vkfwiV+2g85+3KDdldhkngLMbJAaC4vPCkm7lmS5h
	livoDnCpc46BQRG7F4bBxcfoYl8nANiw8IMCmOM4mz0lR/DclHLcWA==
X-Received: by 2002:a05:600d:18:b0:4bb:9001:1aa with SMTP id 5b1f17b1804b1-4bb900102b8mr501863055e9.10.1796043363707;
        Mon, 30 Nov 2026 04:56:03 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:03 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:16 +0000
Subject: [PATCH v5 04/19] perf cs-etm: Use per-CPU queues for per-thread
 mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-4-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045605_527902_7C625DA0 
X-CRM114-Status: GOOD (  20.19  )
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

This makes it easier to support multiple threads without creating a
decode tree for every CPU for every thread. It also fixes the CPU field
of synthesised samples being incorrect when the CPU can't be retrieved
using the trace ID in unformatted mode.

It also simplifies by removing a special case in the decode path for
per-thread mode. Per-thread mode is now decoded in exactly the same way
as per-CPU (apart from pre-initialising the context).

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 6f981ea53ca2..1045960cb126 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -296,9 +296,6 @@ static int cs_etm__map_trace_id(struct cs_etm_queue *etmq, u8 trace_chan_id,
 
 static struct cs_etm_queue *cs_etm__get_queue(struct cs_etm_auxtrace *etm, int cpu)
 {
-	if (etm->per_thread_decoding)
-		return etm->queues.queue_array[0].priv;
-
 	if (cpu < 0 || cpu >= (int)etm->queues.nr_queues)
 		return NULL;
 
@@ -436,11 +433,7 @@ static int cs_etm__map_unformatted_trace_ids(struct cs_etm_auxtrace *etm)
 			return -EINVAL;
 		}
 
-		if (etm->per_thread_decoding)
-			cpu_data = etm->metadata[0];
-		else
-			cpu_data = get_cpu_data(etm, queue->cpu);
-
+		cpu_data = get_cpu_data(etm, queue->cpu);
 		if (!cpu_data) {
 			pr_err("CS_ETM: Unformatted queue missing CPU metadata\n");
 			return -EINVAL;
@@ -1304,7 +1297,7 @@ static int cs_etm__setup_queue(struct cs_etm_auxtrace *etm,
 	queue->priv = etmq;
 	etmq->etm = etm;
 	etmq->queue_nr = queue_nr;
-	queue->cpu = queue_nr; /* Placeholder, may be reset to -1 in per-thread mode */
+	queue->cpu = queue_nr;
 	etmq->offset = 0;
 	etmq->sink_id = SINK_UNSET;
 
@@ -2197,6 +2190,7 @@ static void cs_etm__flush_all_stack(struct cs_etm_queue *etmq)
  */
 static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 {
+	struct cs_etm_auxtrace *etm = etmq->etm;
 	int ret;
 
 	/* The current block is not finished */
@@ -2225,6 +2219,29 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
 	 */
 	cs_etm__flush_all_stack(etmq);
 
+	/*
+	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
+	 * different threads. When the TID from the AUX record on a CPU changes,
+	 * re-initialize the thread using the AUX record/buffer fragment TID so
+	 * we can start decoding even if the context ID packet was cropped or
+	 * they're disabled.
+	 */
+	if (etm->per_thread_decoding) {
+		struct cs_etm_traceid_queue *tidq = cs_etm__etmq_get_traceid_queue(etmq,
+							CS_ETM_PER_THREAD_TRACEID);
+
+		if (thread__tid(tidq->decode_thread) != etmq->buffer->tid) {
+			thread__zput(tidq->frontend_thread);
+			thread__zput(tidq->decode_thread);
+			tidq->frontend_thread = machine__findnew_thread(
+				&etm->session->machines.host, -1,
+				etmq->buffer->tid);
+			tidq->decode_thread = machine__findnew_thread(
+				&etm->session->machines.host, -1,
+				etmq->buffer->tid);
+		}
+	}
+
 	return 1;
 }
 
@@ -3307,7 +3324,9 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 
 	if (aux_offset >= auxtrace_event->offset &&
 	    aux_offset + aux_size <= auxtrace_event->offset + auxtrace_event->size) {
-		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, auxtrace_event->cpu);
+		/* Old per-thread files have no CPU (before v6.4) */
+		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
+		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
 
 		if (!etmq)
 			return -EINVAL;
@@ -3320,6 +3339,7 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 		auxtrace_fragment.auxtrace.size = aux_size;
 		auxtrace_fragment.auxtrace.offset = aux_offset;
 		auxtrace_fragment.auxtrace.idx = etmq->queue_nr;
+		auxtrace_fragment.auxtrace.cpu = etmq->queue_nr;
 		file_offset += aux_offset - auxtrace_event->offset + auxtrace_event->header.size;
 
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64

-- 
2.43.0


