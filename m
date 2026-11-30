Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDBF606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=15q7+0jm;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UNg6L0cP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=; b=15q7+0jmp9RC5H
	4DX9OQygsxA/gRVc5NydM2jkJi1sQh+BYH6C6lZ3C6jXGeJe7W7eRR3e49+p7grW7QtaJLpiOB5CS
	6D7GywYsRLTOcqhWhbenCNrhzaA64dClVUTUY+WA5/BoEsHNkjSK2hxWFYY86RWpoE+UJmrW6LMrN
	d3vmxF+O+mCgznHRkxtraY+37bb0ZJ9nIucmT2qRhQwcIc9b1TevQ42cAifD7Gl0wxA9qzGcKTWuL
	kFTDFCCPk9s71j9JANPV/T9AeCyLnpqBXWFcs72SV5k7NodMGbtlPtqQN828kN0baVkYrF2KzvW/O
	7P9vCsAyYz2CPbiz3D+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vz-00000004ZAh-40qG;
	Mon, 30 Nov 2026 12:56:43 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vX-00000004Ytn-42Fn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:19 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so80891825e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043374; x=1796648174; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=UNg6L0cPo2k6NaI7tpzDWptIVxC7R+gi3nFnJCv0nkzRTbpk+q/g3b0JGYYqxgCTcr
         1nth3dGttdyoUkT9/FWznxAAf21L1c0g35Ess99V4oSFXQhQOroZ2XHlgoAbzyWYFKcY
         yMUX3D0TfWS0tpwe7BBVpt5ltgm/Xug2+rNatzm1PDBjdcOjwTi7EvqCVOdEwZZmAM73
         Rt72TReIs9n26rQ3TZvhAJOT8HorWkX89NyJbsrsQ+sS8XuWiS9TqNMdpoiiUHf8TBBl
         7MZ+2knnQXG30T667kzN2RRV/wLmGQP8ydBQPJlo4YuH0uuhIq/BZ6j4D+qHosA+9nfa
         +2WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043374; x=1796648174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOAETBgVrRDg3VFgJrXCa76VJyT69uIwrU6aIPxjWeI=;
        b=kRS8hQLg/shgyXV1+0qHPRPM558Chun2qEyc4zq41JGwI8+xzN/ThsiJ9EWy1y2lK0
         Mowfe/f74+ZM1XvxFppz5zDDAEdqGtpBP0kuMRUyu+W3Oy1/L++jl37RbU8ZUoAoRgrz
         lb6TASapeSPftz4WnPV9D3N3EwuWmOBk4UTGPluo8TgGY4DNgUpr5Iy6iUS/WwJGGQID
         Sfe5EFOk2CHTo+HyHh/mAAwPSMXXFGKIQdK85dTqkpf3WbzenyepYXr5rEGsJ2M3NhbV
         PWVHDohNoHklCUSAAdb41L7CmmVDhXTztGhTbMMjVu+pyzVOSMif16FwG/eEqrlfHF2C
         o0aQ==
X-Forwarded-Encrypted: i=1; AL+hErHHlXbPeBN0M6e9bKBcP2Uh6IQLryjOtXPPbqrRjIdToJH2ziFIqRVU3i4zImDFNGa3Q9bEjCZ/UnXIHSMRhTIs@lists.infradead.org
X-Gm-Message-State: APuU4Z/PZGrDSBApFHSchE7xVLhzlAtOE0+aBQg3x78MVcXscaK2lUCW
	0jMhnCuMmRvpW5zuXvcLRYaFtpyJYyEoL8iYv5Kvaz9lOPE9JB3E+DANsoLaoSeZrIc=
X-Gm-Gg: AZFdTZdEjw7z/sCY5uVQ5mAmJiQY77iHrr1HntLk2nrjTmDQhA5yjhrRpl2ZILCTC0t
	MB4vdsDZAQ5wUSBTebIqW7EX964GeLHV6Mf0dJ1w7DiRC0rfkdkT08TTVb7KISj8I251W7cRqBO
	RhVM5uewu/3DPN+uMvJHKHQgrdJz2Lpo40+SIBcVNmp77B52gDeHpU6aNlkMfR2mYjhGHU5QdrQ
	c6zgLBHIDnkC3doezMg715sBmBdNbS8t7QD8Xqd0bV30qDtFjBcScgC1kol50MK7MTAj6jBF0/3
	YQxYbl0g2VHAWfVvx/jMPB+8J2S1oYjV70EjmcMqHKS2MEPYemq3GS/CwNBxVey0q32+y0EkNOo
	ombVP307qANdjOUntmzw9m2Mre0youtQnZqT02zD/o9rXiTuoPmMo5SPFNRt7rCRybTzQpzc2Ml
	W7bL2m8re9P8XPXeh0lgR5Q5yA5GnD4D6b33p0TVnvLBvyjG9Hd3N9Xk5avophcM0HxFaFwG+gN
	vIaoV/h9Q3A7x0TdgDHfmzIeaUPO+9ttCunRzZHF3EhQhKG4YqSuX3CDcVm7Dq0f6FRRAavOb6g
	XeHI7CQGVCnHdizc8fokz24NI6snxwIW
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr681423275e9.7.1796043373836;
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:13 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:24 +0000
Subject: [PATCH v5 12/19] perf auxtrace: intel-pt: Use common snapshot
 pointer fixup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-12-f1bcc4d18c9b@linaro.org>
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
X-CRM114-CacheID: sfid-20261130_045617_947093_7D7C836A 
X-CRM114-Status: GOOD (  14.01  )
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

Intel PT has its own wrap search but the same pointer fixup logic as the
generic auxtrace_record__default_find_snapshot(). Replace the duplicate
code with auxtrace_record__snapshot_fixup().

No functional changes intended.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/x86/util/intel-pt.c | 21 +--------------------
 1 file changed, 1 insertion(+), 20 deletions(-)

diff --git a/tools/perf/arch/x86/util/intel-pt.c b/tools/perf/arch/x86/util/intel-pt.c
index 4c183ccf4e5b..654da508993e 100644
--- a/tools/perf/arch/x86/util/intel-pt.c
+++ b/tools/perf/arch/x86/util/intel-pt.c
@@ -1151,26 +1151,7 @@ static int intel_pt_find_snapshot(struct auxtrace_record *itr, int idx,
 		}
 	}
 
-	/*
-	 * In full trace mode 'head' continually increases.  However in snapshot
-	 * mode 'head' is an offset within the buffer.  Here 'old' and 'head'
-	 * are adjusted to match the full trace case which expects that 'old' is
-	 * always less than 'head'.
-	 */
-	if (wrapped) {
-		*old = *head;
-		*head += mm->len;
-	} else {
-		if (mm->mask)
-			*old &= mm->mask;
-		else
-			*old %= mm->len;
-		if (*old > *head)
-			*head += mm->len;
-	}
-
-	pr_debug3("%s: wrap-around %sdetected, adjusted old head %zu adjusted new head %zu\n",
-		  __func__, wrapped ? "" : "not ", (size_t)*old, (size_t)*head);
+	auxtrace_record__snapshot_fixup(mm, wrapped, head, old);
 
 	return 0;
 

-- 
2.43.0


