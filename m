Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26112606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TH6iBsPS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=WvK1NQVy;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L81digb+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=; b=TH6iBsPSLSCGkqT9GOCS0ZWM8o
	f0G0uFLmiSvRs43xqUeC+mfntgCTx7cUJmXKzKD1CFb+ZUetaNUGnAZ7VZidWsym1iAf7MxXluN1e
	Gau6rBDNB731h+qbUOyooHF5vAyv2UwlFkisnM2n9BxFfSrZwrFCOySt4lCd+nhtIkiPVXePi4YGb
	EMqJAhIUPrPmyBIcmNUnYFuAB4/TJ3Ry9/rJvx9CXlx/doIZ5GfHR59jUH97tY4enzv2U6qbxOMHr
	p1eJlrPibWAPLbKZMFNxRYWoOtCTnrq6TwRT7JgpAx5SpQTjk5CjzpvOb8w92tEAzluIIsfkQ5d9g
	oSTpX64A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4Ld-0000000Fnjl-0Bwu;
	Thu, 17 Dec 2026 05:48:13 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4LL-0000000FnHE-3CD5
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=; b=WvK1NQVybqbPdiiQVgAkIJrzlo
	RPdQNvLkrDpHNbBJnSIclps92vFmMkHjttSizFKoKVssmg2QOGIomsWpaHwkQDwr1/dZyDTKusLAO
	iyXAgz6pMF/Ui09lYQmiKYSwD9ZmCoIoTtIqAMEmGWkJBQaKSt1Rs4P3XvRKPfgThURN/LFuYoYKx
	bnWVTb6qAY+spdjpROhMYvaH39FGAm3S4n5HWAtcvFsiM2aLeVzdBuwqMw64RyOdtdRuBSWCGaSnU
	KKGRtVHVqE41dqpbYwBWJ+N6rIEXy7HWZq/mDrvCJz7zEgXGDOL+Mb1GbGiOkSzA6D9l6Ie0rhTfS
	/PJYxayw==;
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L9-0000000DJm4-0JWu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:53 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b5d5f81059so288460c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486459; x=1798091259; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=L81digb+Nl/92T9+D8EV8Z5CRw7NZloiYqc+jrZ0ixHWH4IOhOvqzQf0mSzFoP/63F
         Y71DFtMpqu4t9Q3Ww6GJ1mpFDkLpZwlCt/vucyKbwn1NCN6igcJfW4DQTUagQ3Dsx1n/
         vdZ5owSh6Uv/oz1bG80UauYSaMDxMcRqA/JLkmw2UNp7U6XeGf+5OBj3P09m7UkPsbQJ
         6c/yEBsahc/xAVYKnv+4wqeGHgOcLJuWPxe2EmpKOQpv1ZQmqgLFvdTuJoZhJmaEjagy
         VrFoZntTQ/H9zrt8S6Xdw/MAby4rMvbKG8KiXt8prchpV+F6bmQbAUw4es1aAPwp8KZB
         asew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486459; x=1798091259;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=Lo4v2HFQ6uqgHekSG7jxMk06fBXRl/gHw0RB5TW7NkUDFeCSe+1yp3NnCn5ybJkmO2
         OIAFfGClds7KT0MNyCbGP5pjS78mNRa35JDd5XgrL61Mf81nPz6YW5nLBE49A+tX95h+
         ixbTr9Yzo5DEza+TyIoDR5uf7VrXu+CyACSVU5W9eVmeIyZ2MnuTR3nvplp7iViLlrfB
         to9DlRVk5rSLqmOzreX3M48f+q97Llq/bBK3kt54NjY7Sf/pAuGqSuyqy1uS8oIQSf7S
         U46FbZB/NjNKQFUuIhlDAMMdUCJWxQxZqzxI2Y9yjJw0yWd5zUCMJKLK/zhAYAMeE8zw
         1FbQ==
X-Forwarded-Encrypted: i=1; AL+hErHyWVQWxf8rx+RfkjplTm/OeAqrFt1WwZT0xo3YrHIhYahL3dbNaQzegJPB25QAan9TyYl1+7fnHuqkpqPYyXSM@lists.infradead.org
X-Gm-Message-State: AB4q+uEs7fdp675/qNO/nzza+abywctNcJwuqblsgEt2Botkq/pnz3nc
	vZSPUm/c87fB/G2lxvngCbxLZ4Tkw4e+cjQ5XcDksykoRzraLroy4OCPiPiUOtFfqnsXLkYZtmf
	kkVv4LJArXg==
X-Received: from dldz15-n2.prod.google.com ([2002:a05:701b:418f:20b0:1b5:55a9:d18a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6942:10b0:1b3:abd2:2eb2
 with SMTP id a92af1059eb24-1bc0a41061cmr634533c88.10.1797486458192; Wed, 16
 Dec 2026 21:47:38 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:29 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-15-irogers@google.com>
Subject: [RFC PATCH v6 14/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054743_895461_604D5FA4 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Remus <jremus@linux.ibm.com>

Enable the Minimal DWARF CFI deferred user unwinding selftest on s390.
The s390 64-bit (s390x) ELF ABI only designates r11 as "preferred" frame
pointer, so clobber r11 in cfi_clobber_fp().

The JIT frame-pointer stub sub-test is not applicable, since it relies
on a standard frame-pointer record, which s390 does not have.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/testing/selftests/perf_events/unwind_user_cfi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index 217bf2051fd8..79620cb985e4 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -511,6 +511,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -563,7 +565,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


