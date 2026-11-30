Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EF7606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sOflllPc;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PDPSV3vJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=; b=sOflllPc0ucSSF
	aGA4EHbVCvoHhdThql6ft9MrDKu1x/TjF28s+F+Gde+iBv/TVs1E82XylEEFMD/sBp/jJ+ncLN9Lv
	G+GZ38t8sHThPh19MzYcvJh5qlSs/hJGfE2Hhw0WZWOh0L35wpjOgctLz5Qoyi0ziRzk+OC9nxKQG
	etzvNElvBkMaK4QVROGZJWufZXsBawBpQy3Jxk2nGYp+vLUy97ppu1Wqly1CxtY33DdKgyKPtqikC
	b2w7t4avqD9pci1XhZpYpNM2N30IWi/0LbvSWmOGO+bNNgwbZFe8C7Hje/TNVTmHwLEyEbQePdOAN
	zzg8f+3pxK5etWyjPJTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vr-00000004Z2h-0tqR;
	Mon, 30 Nov 2026 12:56:35 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vQ-00000004YoN-0sAS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:12 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so107028675e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043366; x=1796648166; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
        b=PDPSV3vJNi04kDrR03ZszagYoSP/2ZdK7yf/CecKnmdFfNsKIRxnZtgm0OaV1Bg4Sr
         gxJ0SQ/DGqw0paymPnwwzlyVEtQMj3099Pxc4JX3m6W6SMWoWEVlnuq9tb/hG5IXq5Qx
         +AMhBVPA1PeuBPiS59uPkn0gGoWgCIJFPOIHKzT4xmR1ZVKTw4FColvAwdeJfvTaxKU8
         HV7hEiK/miRA7SYf3M7ZQEv9j3NuQuNjt/RPuNGpm4Shy+SUCCeCg8rRlWLngWyxtQjU
         3hnqYn1G7iR5i71i3Gr870jnp3mWJHhopUPkcnYghjwkO6/6qD17ITxysvzg8N088DBI
         HX9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043366; x=1796648166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nO8m5nI3CkRV1ykmT+uymlgm9DyQtIp8KkHOyYs+CM=;
        b=sdA4afMHE6bjWHErUPwMyO+EkbVy7PSw1rgp0STNJIDgtT+XFMDow0vL1wDKztz8qj
         bF7VmKBUpLmY+/Q7yGuG/5i3i3dK15ifh0lrbxXL/CC6bd5YXkw17KL6eJaSY+dB+6Ad
         u2kWnmF748rVYKHye/OyHU+PEoTBUhG4xgUxktMgQ0cGKNGsGBLtDmVBGcQTQv17HexX
         FQdLOVN0Jc2GDsRMyer32MdNcoJO1uqV4Zgg9o/JbhP8UMgKEQFYBeuV8RIO+T3Z89f0
         9X3eJVpouVbG3TQadKzgC3fmMZ3aF4VAGEiOq5qK/4S6koctaYpvuzHbxX3hEUtt4seu
         hUOw==
X-Forwarded-Encrypted: i=1; AL+hErGu6joYHBlHN1kgE1go7AC7n8Me+uUDGszTkxMALR3TAaa1c/B/LfMvufC7OUlwn+MX2S28EgteSK3GvpRG563R@lists.infradead.org
X-Gm-Message-State: APuU4Z/ku+WJ1u3FSFkopTPpI5XDwbe48oWtNg/gWlaDq7KPqQ/GSEGO
	4LYBdscEwi9MWg507QVAt+ZHVPQv6Hbt17FJIiPwzN6C+pf00VxBRpHwY6jWAb9l1RE=
X-Gm-Gg: AZFdTZeNDyzGAlDe63DjoYZfFYkyahrykncm7J94l6o2qPqOsaPniTigT+IXKsL9oXG
	PJMerp2EABy/GTfxU7DthWZb4c5TWe1AsNiRp3rLMwDyIlpLdJ8KDM5r6Dxp3lJhmbHzqarMx+f
	GBHAMQo2q9YN9qbjinDoKULIqdnyRMGa4pCLEalmpSUvf5mScaX7AZ5EWFsMq1hQv9Eq/oSIdi5
	ygK3UZDKsm/uzkbd3U7QA4yJk+WG7+UBn6GObNHzupVC6rqUMx9ciEVM0xAxumgGBEaHnFZrj/Y
	LS0JyEXijI5tfOdcdMLqAAXd7TUn1VsvpJuJkRhPgD8tzvNXlJao/vw471xEw1kvhBaAJC7UZHA
	ZnbafC+JtXVIi0Z+7tb6oeL+F+OuGEhF7w38flRCDtckKyH9AeaXe4WCgAjuWd6w1ZtJ27e3Eqd
	qHPCZmKhmfyYz4dg4WV4aH89/MI/EHQNMzmoiePK7nHjVZMSU3adRAaExkLZrs8lTziAXQJ3Bdo
	go3DA8EOPWOfxeKeZ38O8F1c5IDsYBzg1FE891oIeZ7JXdfUIMQBaEz0X3l9I8vKUtiWP7LITkv
	3YgBxq0NnFeJrU07TmH6UEdp+CPLVl0W/A==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr811833265e9.12.1796043366311;
        Mon, 30 Nov 2026 04:56:06 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:05 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:18 +0000
Subject: [PATCH v5 06/19] perf cs-etm: Don't drop previous target for
 kernel samples
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-6-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045609_864320_01D44A17 
X-CRM114-Status: GOOD (  18.28  )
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

The branch target of the previous sample is used as the start of the
range to disassemble, but if that sample's DSO is "[unknown]" then we'll
drop it even though it's useful information. This happens when recording
userspace only. Save the address earlier for "Trace On" samples, before
we get to the early exit condition for unknown DSOs.

In a later commit to change the default timestamp interval, trace will
be collected that triggers this issue, so fix it now.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/arm-cs-trace-disasm.py | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
index 1812ccaf4b20..5a7daf927bea 100755
--- a/tools/perf/python/arm-cs-trace-disasm.py
+++ b/tools/perf/python/arm-cs-trace-disasm.py
@@ -52,6 +52,7 @@ DISASM_CACHE: Dict[str, List[str]] = {}
 DISASM_RE = re.compile(r"^\s*([0-9a-fA-F]+):")
 DISASM_FUNC_RE = re.compile(r"^\s*([0-9a-fA-F]+)\s.*:")
 CACHE_SIZE = 1024
+PERF_IP_FLAG_TRACE_BEGIN = 1 << 8
 class _State:
     sample_idx: int = -1
     source_file_name: Optional[str] = None
@@ -252,12 +253,12 @@ class TraceDisasm:
             print(f"Event type: {ev_name}")
             print_sample(sample)
 
-        # Initialize CPU data if it's empty, and directly return back
-        # if this is the first tracing event for this CPU. This must happen
-        # before the dso == '[unknown]' check because the initial
-        # CS_ETM_TRACE_ON sample has ip == 0 (dso == '[unknown]') and
-        # carries the starting target address in sample.sample_addr.
-        if self.cpu_data.get(f"{sample.sample_cpu}addr") is None:
+        # Initialize CPU data on the first event and whenever tracing resumes.
+        # Trace-start samples may have no source DSO map, but carry the next
+        # range's starting address in sample.sample_addr. Instruction samples
+        # in the first range also have TRACE_BEGIN set, so only check branches.
+        if (self.cpu_data.get(f"{sample.sample_cpu}addr") is None or
+                ("branches" in ev_name and sample.flags & PERF_IP_FLAG_TRACE_BEGIN)):
             self.cpu_data[f"{sample.sample_cpu}addr"] = sample.sample_addr
             return
 

-- 
2.43.0


