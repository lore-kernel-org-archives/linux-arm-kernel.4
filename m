Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075F5606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V+6tz/BM;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VGNviX8A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=; b=V+6tz/BM1/tsMC
	4hIr7wurXh5IEaX4yDf9Y/K1tRsrZpjIb88Prkh0TivLtN7XpnoaMoqcD/pGzlZ8GUckKfmk0A/sE
	Ro5czXczNEyjb5QR+Rm6IF1eQqUcdu/gmwsSGLCv7BUtlUK6Rq6UziZjoqZIHGD2nHYFjCRkuoqHo
	RaWpKYCyyCilh3ZXTRZNFEOGMoeroFxYAcVEHrEdjr56RYxQbkFVDh5k8XdIEqZAOVmg7HQbYo8R+
	GjOQdTe1zo7kr+OEZ77QC6LeM6uZRi8XsHUC9iRHHPxndJlIh3yWH/jNj6FCnNoIeUN+WFg67otlz
	pD0boL/1hh3s8DzUNy2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vr-00000004Z38-1ayY;
	Mon, 30 Nov 2026 12:56:35 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vR-00000004YpS-1sDD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:12 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4560069f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043367; x=1796648167; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=VGNviX8A2bspt3xeY3DL7zpCMbQnTVkeCvYdZ8yldMhrYdP4TI7zjdPlOwPDcHnyYE
         HIxFqxVItL009h5rjhO6XGZrQfkQ7HPjmQfWsWktWPEHlhNhX1KSVLI/x/NwUz8wQ23G
         wzyFfvwuDantVwGYd7xY0HeqeRO2vtD3h4fUqKKgPRG+IAc8xMHF6yZzwWc7D5S5P6G8
         XeJD8avDAoUxmNtAjzu5ZZsCqu5x6fhQNt8B8ZKQGtQcMHG+26spocw3Zw88J+TjoK1J
         xk5Pz6iVeRup3r9z2eeoe6zhDyhcIAJfLXu6UXbVS0SuHnOewUsS7MoXgb9SRFpR/VuL
         68vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043367; x=1796648167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyKZ34xWET+dLsEUhzxWHNqFspdWMnegk72cFe3Ki00=;
        b=n3Cw9KiqTtgCVhuIQZzyTQKStZhD18eGabTMGlzmIq5icE8/DQm4xK0DQLNLcFalsR
         vQaD0aD7EF/AVFM5cyoPH17IJsdcs96nPLeb6IJcX8o1EHFxjxKc6GIFNyM7lbyaKhRF
         5Gkvbe9LCQa+1GS19l8Q0BMsyS02PWd/IIjXwEIR80XgtmUqB7R2TwZd3Hul83yWkUXq
         DoByhmv4FYP2ZRt6r2chxA0iAnxw4dt9XApdealTsz1fRPEu2rD7FxDeG6+zFWU1x4ct
         NESOc40isa58KxaS4nhzRWBGU+r5rmfI7dzGk5ACp8VFi0VzpyZvHDdhzE/Geurwl1Gp
         Mmpw==
X-Forwarded-Encrypted: i=1; AL+hErFDQeZYVQHSN8DLGwQdzHITCj3lFJlHb90jrmCTO8XwS5WFJW+zV5IU0qCCDVlCIxofsAVG82FGahvHTTydNrLl@lists.infradead.org
X-Gm-Message-State: APuU4Z/tvyw/ZSJkCwy36H1A2UuEQHJMnh4xuWQ3nsml0w6OwqeyNW1m
	ox38h4Lklj00ShWs5MtIYmNO0i8acxDbSBOLLhyVDHI+7jcBlxZWuqZ/DUdanJNM2x4=
X-Gm-Gg: AZFdTZdGHm42nMpEEMcNM0Kez1f+YgyXwbdchX08d+a08u/SXS5waXbAFRsClPYlO++
	JLWTKJYSblAOOzwOZhIfWCnFkAOZrpzIfevlsqMZDx06TTcUZLW2bpcsbpy7ZCiovAKM8wVZYyp
	PCxFL2PpMFwYG8PaFv2qDsNfpMINRmH/5baeGzgMgZj85jDGnWYDZITqgW6Ihf3/0iX8DTIso/L
	V4fnos/vRPbZSjmC5E2/uCdWf2b0jB00juVbqaf2DdLjdxr+QfzMXbDrLDtwYM5nrfNr8TMJyoU
	emwuOtGG2+5nAACc3iOO7703+amlaJlP3wGdQ1yxiFr8imV0mZd6a5V41i4cVBKzsSHQ9WEPkeW
	Ryz2V6rnb2U68kL8McbMcv2gsyzgHaVM9ekh+0qgnCI9EkuZIyqQWpfy720wMAg56WU1qT55+Xj
	5kNq74HzAbjS1i+p4FnRmvVE78s+7G28QfAxh3TCGPhl+rJYK73xhHa2MT7azXwawNTJypoOLI2
	dqh/u6v+PSM0QL6VQoFXff77uRU9nVsAugCL+8Sphi7YUqnV+usn+3UG2ymQkUeu6KHlzQs85Lr
	c7dTuWymahKGlqxbcurMESv2xFOuOpcnrzBgTHGRHLCcFINo9kgy6A==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr663310335e9.10.1796043367577;
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:07 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:19 +0000
Subject: [PATCH v5 07/19] perf python: Expose sample instruction length
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-7-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045610_330508_3E4653B4 
X-CRM114-Status: GOOD (  11.50  )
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

Expose perf_sample::insn_len as a read-only insn_len attribute.

Trace decoders supply instruction lengths on synthesized samples to
indicate whether an instruction was executed or not during a call or
exception. Let scripts read this value directly.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index 087da00728fd..525d34ed08dc 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -215,6 +215,7 @@ class sample_event(_sample_members):
     sample_data_src: int
     sample_insn_count: int
     sample_cyc_count: int
+    insn_len: int
     type: int
     raw_buf: bytes
     dso: Optional[str]
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 18dfe21104f4..abb34776bb83 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -1378,6 +1378,7 @@ static PyGetSetDef pyrf_sample_event__getset[] = {
 	sample_member_def(sample_data_src, data_src, T_ULONGLONG, "event data source"),
 	sample_member_def(sample_insn_count, insn_cnt, T_ULONGLONG, "event instruction count"),
 	sample_member_def(sample_cyc_count, cyc_cnt, T_ULONGLONG, "event cycle count"),
+	sample_member_def(insn_len, insn_len, T_USHORT, "event instruction length"),
 	sample_member_def(flags, flags, T_UINT, "event flags"),
 	member_def(perf_event_header, type, T_UINT, "event type"),
 	{

-- 
2.43.0


