Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21751606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=upfangQl;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tHYiUxNh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=; b=upfangQlFhz9eyW1YeMrD5eznF
	mGouN6p9atdvP1LEZ3RAhX5MTQGejNVezYKdxknSe2+XoVO1G9WcWkxvjh9tEUz+tts1zeZgyLewJ
	Q3KaY5+0NhKXnKzgPWXs1lJkbdOP0eCmFeF5e0zPwoToYcZSKcWHBBSkmlCNNlIbTYnwNuH7e2Sw7
	igv9r/Y128Y2o4xPHsEnVsY3IGIMP6kVuyrWjdkOPpvQ1EKdfkOLztp8AiiSGXSot5YlR/8mqL4hE
	7dG7dXJTMYXtASD4WHBqJsdmKMuPgFpU61PQvN5mOflKHt/Otsjd3nxeEeS6i6wZfeS79FfjAK2XF
	n3xrG7WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vN-00000004YnD-1fgM;
	Mon, 30 Nov 2026 12:56:05 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0vH-00000004YlR-3Pwp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:56:02 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso47073565e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 04:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043358; x=1796648158; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
        b=tHYiUxNh/ytAIT5A2RlcjQG+2sZhvWfD9sWc3da3j+hkRQWymbABttIKiWspSVdoLA
         K9qRnBTAH+pXS6CHqLcez2G+Dff4MvH3MHGfpMUX/AcLRh+8n2gsnQQ75NRiR/S6CVxo
         69qMwFWU8eUFg0KAcXeHjjqhtx1ypzLVOZvEfsI/Iujosw6BWf92xHDe1QS4GsaygX+D
         NpyB8CufkLFU3WMdalko3a97l4ikeVjcBsehyJR/iFoq4bl06D2ZCpsg35Se7LJY/cmT
         3qKfTAslrvTmfxIaLZCh0/+T9+NtMwWbu5CbAFm7rFcc/JSWvZaJfxmnqrPOZH+K9Rym
         Wa7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043358; x=1796648158;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
        b=cERwZ8QnfNvQV7K88yxXRz3Wvw+uVnL7K5GP5UP+5BZdbaQde89m19CveN88UvHbjM
         cTYLu/4v938Py/bYnWzfMBbOUm4/WtEYlaffgNy1K7dfycVkqC7OnQfqkOa2xe9o0Es4
         PHSIw/ma0ow9V9Rsd/7VZ7jH86czxMCxZnPFSRv8TkCGgyP6GENfuuYFIwtS7h/9Ewg4
         QSNCKBOwRg3UqIoTDvLcJ7mV0rvh8650gIvumFe+y92kB7z76Cx+kA3gN33j1KqR23aD
         R36wjUOuQiiiEkMBsYKVmcLk2ENyncuhcYNEcT1wZC0qR1l+MOJPtIDoE1dd43OWaGcI
         FOfg==
X-Forwarded-Encrypted: i=1; AL+hErGOxZ0P1z//1oQgKrOMJfyyKdX/4pmAeSuxRk3a8UryABKDtnHAMq/5BnKpV6MbbMsJxyyUWQ4KEihBjI9oYOxS@lists.infradead.org
X-Gm-Message-State: APuU4Z/m5BsiH1sIwk0IrXyZhu9mwRjdfF/adYg4MAez3qk6q5y9BIgj
	6ru8acXX4hQ2lcqtc2Wjcj9trH1r9ZoYIF+b2dY3ceNiTBWYPThpjcVMUquGVnFQJq0=
X-Gm-Gg: AZFdTZd99QO0Z464K8TLrz1Ras1SNlzHl5BG88MQQjpgk4wXiSzB9i7dmsVstnkx4m2
	e2YgXELE5IIiQ7zuVfSxnkdc0pAdif6GP5HnGLWcJ4EI3gySUy+M7jrt43iDGltvbriIK0ZUmVT
	Jib9mQMAskqrHK/7OoBJ2HpHUTkh2kKlK/eqJ2+iFq3cQDDAOZS6ahAG25J/2xzydrdknKP+04k
	kSsorydLbZDiH+QXyN4vIEKu49UMK2kolh1+pWd5dHMYSjTOJQmY4zA/3njRTq25UQxkDm47Q1/
	RYo+2af9v4uJQN3kcDwwbxq9/BmrXhm4xeaLrNuwWUI/Aw0D4tHsD7v8rj4/i3y/b2YW2K6lYMx
	7KPZ7dO34SrGrfVh69Y/bpj5NDx8IcXau3skxMp7UIoozHwahk10uf0TT/1I/Su6OeHhGHCjq8S
	rkU/8qTPPRJwyd24GEGggBGlf/ZlCnSGLukJUOaO6qUvV215PyNkO0JC9cvXz/sJEVtn2Zra0Co
	9VpTjwAzR0m+JtEQJPxqgVcG4yASutx1AotnwWz/jGBffjCetlR5Z6UP9lFmk9izSC5Xal6iSmd
	uFIEuo3zXfitkM0vTtH0KTG2ReAXdDKCi+Qc+sotFn10DzfVaRpKlg==
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id 5b1f17b1804b1-4bb88820436mr685374465e9.35.1796043357753;
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v5 00/19] perf cs-etm: Per-thread mode fixes and snapshot
 wrap support
Date: Mon, 30 Nov 2026 12:55:12 +0000
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADFyDWsC/43RTW7DIBAF4KtErEs1YDB2Vr1H1QU/Q0zVmBQIS
 hT57iVJVaXKxss3i+9Jby4kYwqYyXZzIQlryCHOLciXDbGTnndIg2uZcOA99CDpp95jpjbT4+x
 j2utS0NEDJlqmhNpRH05UAireaa08IGnSIWE731reP1qeQi4xnW+llV2vd39gbJVfGQU6guxlx
 wYv/fD2FWad4mtMO3ItqPwB5StR3lAAK7wDBcyIJ7T7QxkDvg7tGuqMNWD5wMxonlDxiK6bt4q
 GKiVHBItciPEfutwHT/h9bN8sv6svyw/03jNQ6wEAAA==
X-Change-ID: 20260605-james-cs-unformatted-per-thread-fix-50e723aa7f0e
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
X-CRM114-CacheID: sfid-20261130_045559_922500_53383065 
X-CRM114-Status: GOOD (  19.74  )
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

Fix a few issues with per-thread mode:
  - On nVHE, everything looks like guest trace instead of host
  - Tracing multiple threads didn't really work

After adding a tests for those, it turns out there were some snapshot
bugs not picked up by the other snapshot tests. That showed that the
different snapshot searches for Intel BTS and Arm SPE were inconsistent
and I think all tracers can benefit from using the same pointer fixup
logic, so that gets refactored into the common auxtrace.c. Then SPE can
just share the Intel BTS search as it was obviously copied from it
originally. IntelPT keeps the more advanced duplicate data search, but
in the future that could probably be made the common one and all tracers
would benefit from using it (except maybe BTS if it always has a very
small buffer, but I doubt the overhead of the duplicate search would be
an issue). For now this is more of a refactor rather than behavioral
change so don't do that yet.

Signed-off-by: James Clark <james.clark@linaro.org>
---
Changes in v5:
- Rebase onto tmp.perf-tools-next to resolve conflict with commit
  e48155a1bbf1 ("perf intel-bts: Free the old snapshot reference array
  after growing it"). The new shared snapshot search also has the fix.
- Drop dependency that has already been applied.
- Link to v4: https://patch.msgid.link/20261105-james-cs-unformatted-per-thread-fix-v4-0-7759e0ce2449@linaro.org

Changes in v4:
- Change test snapshot size to 128K for 64K machines
- Put patchset depencency in cover letter text
- Link to v3: https://patch.msgid.link/20261102-james-cs-unformatted-per-thread-fix-v3-0-dbcb0c281b9b@linaro.org

Changes in v3:
- Keep the find_snapshot() callback instead of adding
  snapshot_has_wrapped() and monotonic_snapshot_head boolean (Adrian)
- Add auxtrace_record__default_find_snapshot() for the simple search for
  BTS and SPE (Adrian)
- Add auxtrace_record__snapshot_fixup() for any snapshot search
  implementation to use to update the pointers (Adrian)
- Reword UINT64_MAX timestamp comment (Leo)
- Fix disassembly test after rebasing onto exception sample fixes
- Only take 'perf_guest' into account if there is no PIDFMT_CTXTID2
- Improve decoding of old files by hard coding queue 0 for per-thread
- Link to v2: https://patch.msgid.link/20260821-james-cs-unformatted-per-thread-fix-v2-0-00c4fd0701b4@linaro.org

Changes in v2:
- Remove stale "may be reset to -1 in per-thread mode" comment
- Set CPU when queueing auxtrace fragments otherwise
  auxtrace_queues__add_event() overwrites the queue's CPU
- Link to v1: https://patch.msgid.link/20260811-james-cs-unformatted-per-thread-fix-v1-0-90565318f5f8@linaro.org

---
James Clark (19):
      perf cs-etm: Fix nVHE per-thread decoding
      perf cs-etm: Warn for invalid timestamp option
      perf cs-etm: Turn on context packet timestamps in per-thread mode
      perf cs-etm: Use per-CPU queues for per-thread mode
      perf test: cs-etm: Increase window size in disassembly test
      perf cs-etm: Don't drop previous target for kernel samples
      perf python: Expose sample instruction length
      perf cs-etm: Use instruction length in disassembly script
      perf cs-etm: Increase default timestamp generation period
      perf auxtrace: Turn Intel BTS snapshot search into a generic one
      perf arm-spe: Use generic snapshot search
      perf auxtrace: intel-pt: Use common snapshot pointer fixup
      perf cs-etm: Queue partial AUX records
      perf cs-etm: Don't print missing buffers in snapshot mode
      perf auxtrace: cs-etm: Capture wrapped snapshots
      perf test: Allow infinite named_thread loops
      perf test: cs-etm: Add test for per-thread mode
      perf test: cs-etm: Test multiple per-thread threads
      perf test: cs-etm: Increase snapshot size

 tools/perf/Documentation/perf-test.txt             |   2 +-
 tools/perf/arch/arm/util/cs-etm.c                  |  34 ++++-
 tools/perf/arch/arm64/util/arm-spe.c               | 147 +--------------------
 tools/perf/arch/x86/util/intel-bts.c               | 116 +---------------
 tools/perf/arch/x86/util/intel-pt.c                |  21 +--
 tools/perf/python/arm-cs-trace-disasm.py           |  22 +--
 tools/perf/python/perf.pyi                         |   1 +
 .../perf/tests/shell/coresight/per-thread-multi.sh |  76 +++++++++++
 tools/perf/tests/shell/coresight/per-thread.sh     |  48 +++++++
 .../perf/tests/shell/coresight/raw_dump_stress.sh  |   5 -
 .../shell/coresight/test_arm_coresight_disasm.sh   |   8 +-
 tools/perf/tests/workloads/named_threads.c         |   7 +-
 tools/perf/util/auxtrace.c                         | 145 +++++++++++++++++++-
 tools/perf/util/auxtrace.h                         |  18 +++
 tools/perf/util/cs-etm.c                           | 113 +++++++++++-----
 tools/perf/util/python.c                           |   1 +
 16 files changed, 420 insertions(+), 344 deletions(-)
---
base-commit: 4a7008f739a30ee4c22d9f21af362a5128f2628d
change-id: 20260605-james-cs-unformatted-per-thread-fix-50e723aa7f0e

Best regards,
--  
James Clark <james.clark@linaro.org>


