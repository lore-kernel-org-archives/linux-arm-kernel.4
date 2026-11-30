Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E19F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Il42JIns;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v0uJV3HH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=; b=Il42JInsRAe0ji
	nL7Q9G/o7ida3BN2pI3wYVA5aPkXP6Pjzx4DAXjim0pe7V3OGyukZnfZ0EwsSh5rg+QyEdjOwA/ll
	auySfm9oHinVUVoSu0FJw1Bka4lpBBXq8pyavbWjFHc+PcRpGRCOIbVxrB/ze9tX+mAu1HZ4N1TBX
	DAlMYJUYnB14mKF1UtcMmWkPydaniu0OH5VfB8vRWgAjVDpQmgu7RFuA9p3umra0mU4FL/9xC9y2X
	yUOVbjnMOt2ROweMUTa3siSl7o22Vu1WjNne/OpdpWS+5yQK6A/uF1FGY4sWbvGIuUOLKCYmJr7oA
	5LI7G2NQ+xE0hXXNUWFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0w0-00000004ZCO-0xmk;
	Mon, 30 Nov 2026 12:56:44 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vZ-00000004Ytz-0Pkt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:19 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso829831f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043375; x=1796648175; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
        b=v0uJV3HHKQK95BSC18EJiD8mF018DE3XvWjTMFfVZqTmfD/d0fdeUaKjgohf9tiar0
         lHl58aH5GckH1BtfynVhSUGPCOtnEPIMzWSr/rNb1VnsgMmOKa83ZYcWXGZxUq2kALdx
         VlRYtrwyicnQud06vGVwQVbDABuOdUBi6K3FqDu+hOwSR7hUcsIXNibzzTqLBGSQ6HUQ
         dxOT1QmXbGuW+tyfPt8uZtViph/l44M1DgXYaeqKO+kyVaIeN6yyPTZ7+8YBtYZQ+x0h
         iDBl/EDd4ARkWK6UxYYYPJhfS4w+dCekMR0Zft2FIU1bmaR+NVt5XGxmh52a4V+CxmYL
         IaoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043375; x=1796648175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a68BKKMglH5TP8+wBNHRgJpynwPwheEsP6Bdfvk9QC8=;
        b=xS3vPM90pUVedzBZ7mFaTpozIelvVn6FOG5xKs1Ld2UJkqU+OWoKKmH72P535/Pa7s
         Ig378awIl5iTTGKPxKyMEJ6ZrOv3N3CoC8202ApLufMYbdaWm0xOM1FiiBIWfxk09fAm
         j0drlJKEaGw0a8DCuWYS4+hkbtyOkIl9jc1sRbfYNAbFYYlaUK1ynYRDn9XPQFwR/9W0
         pmRM4Fob99WGX/1YPIwCKk1KPAWS2SOtqk2TqpzpEfBslRZLmsWZKS9w0MMRzFd56Vyk
         OQAp7lwRpCbO4gwaRKASyw7b5e5DYIiO1K8iNT4oqnKOuJjn2FOK6UxjztPdQYRScnLv
         1KGg==
X-Forwarded-Encrypted: i=1; AL+hErHQijUgp97yb1H7YCDb9CmKYQ3urBb2Y2Kmwq5pOY9IbDIwk40jU3uInIg61xP/5f0R9AvU86I+2X8Jx08+ikX6@lists.infradead.org
X-Gm-Message-State: APuU4Z9HLKG8kcvjkn4v2U+RT28eRGJPm8uieSnYujTwkksDjFylLyck
	QnS+EVsa+GSIrJaywiJhyNUrix4vahauYTfF+HMCgz3koC6NSNPv9kOYpAII3c8oO80=
X-Gm-Gg: AZFdTZfJhU7PArEAaB9ypXq9pWT9A45fEZSOTmtT8LVbw8QwwDTvpncAbztkwoZzhj3
	Hqee73BrihNvH788BLkbUJWrrOTJLc+hbNSejU6962WPe3Wf+QYZVXD6NuI7V4nucI8y6FOoX6G
	ulku3knL3VbLovftX8US0PlTwXgg1hbkJUnHuaF6IeqJMEK7V2LcRV0GkUih7gD0XU5n9e3S3I9
	hvwJ3XtIuFSB0AgYlcH4mu0UD/YzlDQBWbw7CGzCetPCaY/GtoW8sGPdEYqIwLdCmgoIqNncbY4
	HL5IKoz7wu4fUho01UOX53X8AujVhCeKuY2kn9dmKNckv1qyMuMMBTP5Ias4I7DpR9pEP7GEeZN
	igyS/kGXKB3xsTY4EUM4+AC+QGxrrlR9zYuRQkOrvOHyTZzpyL09W794fH2HsQxwxvHKQfQlkAr
	MKH4N3cLF4QDWidMXxaIIDJS77z0EOwb3wl/86JjRHqfsyI9mRGzPccaeAA/YAXaPcQXfTmhMfQ
	Db8IwAY3WJ6J8lkbqxx2qgsU2B00BUow1YcZ2cSSC90Fkiw8Ze5a2B4oSFo6z5ed3KrwnWwx6MT
	MVDcIDgwwDKI/j9+QDShnxZwUCL91Foy
X-Received: by 2002:a05:600c:8b83:b0:4bb:60da:56af with SMTP id 5b1f17b1804b1-4bb8893053dmr603673155e9.25.1796043375096;
        Mon, 30 Nov 2026 04:56:15 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:14 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:25 +0000
Subject: [PATCH v5 13/19] perf cs-etm: Queue partial AUX records
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-13-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045617_945151_F402D40B 
X-CRM114-Status: GOOD (  21.64  )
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

In snapshot mode AUX records may straddle the boundary of multiple trace
buffers. Currently we only queue AUX records whose range is contained
wholly within a single buffer.

Fix it by queuing any partial AUX range that overlaps any buffer.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 54 +++++++++++++++++++++++++++---------------------
 1 file changed, 30 insertions(+), 24 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 1045960cb126..66a2dbc856ac 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3257,7 +3257,8 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	union perf_event *auxtrace_event_union;
 	struct perf_record_auxtrace *auxtrace_event;
 	union perf_event auxtrace_fragment;
-	__u64 aux_offset, aux_size;
+	__u64 aux_start, aux_end, auxtrace_start, auxtrace_end;
+	__u64 frag_start, frag_end, frag_size;
 	enum cs_etm_format format;
 
 	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
@@ -3305,25 +3306,23 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 	}
 
 	if (aux_event->flags & PERF_AUX_FLAG_OVERWRITE) {
-		/*
-		 * Clamp size in snapshot mode. The buffer size is clamped in
-		 * __auxtrace_mmap__read() for snapshots, so the aux record size doesn't reflect
-		 * the buffer size.
-		 */
-		aux_size = min(aux_event->aux_size, auxtrace_event->size);
-
 		/*
 		 * In this mode, the head also points to the end of the buffer so aux_offset
 		 * needs to have the size subtracted so it points to the beginning as in normal mode
 		 */
-		aux_offset = aux_event->aux_offset - aux_size;
+		aux_start = aux_event->aux_offset - aux_event->aux_size;
+		aux_end = aux_event->aux_offset;
 	} else {
-		aux_size = aux_event->aux_size;
-		aux_offset = aux_event->aux_offset;
+		aux_start = aux_event->aux_offset;
+		aux_end = aux_event->aux_offset + aux_event->aux_size;
 	}
 
-	if (aux_offset >= auxtrace_event->offset &&
-	    aux_offset + aux_size <= auxtrace_event->offset + auxtrace_event->size) {
+	auxtrace_start = auxtrace_event->offset;
+	auxtrace_end = auxtrace_start + auxtrace_event->size;
+	frag_start = max(aux_start, auxtrace_start);
+	frag_end = min(aux_end, auxtrace_end);
+
+	if (frag_start < frag_end) {
 		/* Old per-thread files have no CPU (before v6.4) */
 		int queue_idx = sample->cpu == (u32)-1 ? 0 : sample->cpu;
 		struct cs_etm_queue *etmq = cs_etm__get_queue(etm, queue_idx);
@@ -3332,18 +3331,19 @@ static int cs_etm__queue_aux_fragment(struct perf_session *session, off_t file_o
 			return -EINVAL;
 
 		/*
-		 * If this AUX event was inside this buffer somewhere, create a new auxtrace event
-		 * based on the sizes of the aux event, and queue that fragment.
+		 * If this AUX event overlaps this buffer, create a new auxtrace event
+		 * for the overlapping range and queue that fragment.
 		 */
+		frag_size = frag_end - frag_start;
 		auxtrace_fragment.auxtrace = *auxtrace_event;
-		auxtrace_fragment.auxtrace.size = aux_size;
-		auxtrace_fragment.auxtrace.offset = aux_offset;
+		auxtrace_fragment.auxtrace.size = frag_size;
+		auxtrace_fragment.auxtrace.offset = frag_start;
 		auxtrace_fragment.auxtrace.idx = etmq->queue_nr;
 		auxtrace_fragment.auxtrace.cpu = etmq->queue_nr;
-		file_offset += aux_offset - auxtrace_event->offset + auxtrace_event->header.size;
+		file_offset += frag_start - auxtrace_start + auxtrace_event->header.size;
 
 		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64
-			  " tid: %d cpu: %d\n", aux_size, aux_offset, sample->tid, sample->cpu);
+			  " tid: %d cpu: %d\n", frag_size, frag_start, sample->tid, sample->cpu);
 		err = auxtrace_queues__add_event(&etm->queues, session, &auxtrace_fragment,
 						 file_offset, NULL);
 		if (err)
@@ -3383,6 +3383,7 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	struct auxtrace_index *auxtrace_index;
 	struct evsel *evsel;
 	size_t i;
+	bool found = false;
 
 	/* Don't care about any other events, we're only queuing buffers for AUX events */
 	if (event->header.type != PERF_RECORD_AUX)
@@ -3416,11 +3417,14 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 			ret = cs_etm__queue_aux_fragment(session, ent->file_offset,
 							 ent->sz, &event->aux, &sample);
 			/*
-			 * Stop search on error or successful values. Continue search on
-			 * 1 ('not found')
+			 * Stop search on error values. Continue search on
+			 * 1 ('not found') or 0 ('queued')
 			 */
-			if (ret != 1)
+			if (ret < 0)
 				goto out;
+
+			if (!ret)
+				found = true;
 		}
 	}
 
@@ -3428,8 +3432,10 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	 * Couldn't find the buffer corresponding to this aux record, something went wrong. Warn but
 	 * don't exit with an error because it will still be possible to decode other aux records.
 	 */
-	pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
-	       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+	if (!found) {
+		pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
+		       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+	}
 	ret = 0;
 out:
 	perf_sample__exit(&sample);

-- 
2.43.0


