Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD1E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kFf4x7yF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=vCDAtqXv;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBznU8ip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=; b=kFf4x7yFrcfYWG2JzgcWuzS++m
	wf5qv8m21L0DIESVKi9Nslzdl3BTV6XeMm2fMd1arfFbrRcmzobhY5UsvZv8kibiam/pASvNI4ppu
	0EQm94lVt1NopqZ0RwkHNhexfSDyhvgM3lbxIMl0iKuNXk9g1wG+D6KhRjTYi2/23V5C7Y89URYyA
	JizDVL5bDkxDN4P5ReUOGqlXfiREvFLe2XIO7zMTEI6A3TVsD1UgVm0hGpVSU7jaF58By5maCVZye
	RlcYhK2uk7vUWiMUKAd9LdZS+BSC81yXlYOi1ztChxjgZ0opwbBcwPPK5Mt5H+sjlMhdPIPv3Ojm4
	QGsKcYZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhe2-0000000CWZJ-3Ek0;
	Wed, 16 Dec 2026 05:33:42 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdl-0000000CVu8-0mAo
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 16 Dec 2026 05:33:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=; b=vCDAtqXvEUz5tocwgd6KE+Msws
	eMjhGEer8Tg83r8a7T3OW6YYqvAadNA17u1P68CQq2x8b0F7DQoYcmNCWOW64uiG77WpqLojSqBSj
	+nBnt6qV5JvoYq0GroizIZPsr5MOhCCSccaTQe2VYUMPK72H1sQAwPCznc+YBKQN9X+PgpO7unT2H
	yQ19VqFqFDPv7cNYKbqc5P0u96NEJ4qw2ca+mQ9C52NSktbmAZPC7tFNV3i+YZ/rSATKjAVjBVroH
	JC6gdtCQdFUcbcMthp/rg/E3Sa2oUBBWIWOYiKLLfuF1YSJUP7PC9WDAojaTjgmPO9RxgqgM1XwBf
	Lds7EIUA==;
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdZ-00000006TvH-0f3k
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:33:24 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-386a0f79047so1940063eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399191; x=1798003991; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=;
        b=BBznU8ipynYO5nQVxxR8FYDb3+sSRT2ODPq1oko9QSgXfbU3q0dnlkbQaQSrecTdvy
         Z4gf4w8Yp08TkiaQR1bbFH+Ov1EWaRDvodqgMHWxXP7iL1kdfb2aUmn8Ol65CIzsHLv9
         1F4/4cLE7uZbePwDRopPyXRe0oGPTYzBX4WEpPsPx57gxJg3czaOIT3q46oQXZkjgKN/
         /AKT4fAEZWuzAk9rZzUsCnObDlDeCCJwl18SrrBfIbCJKPVPinrlfDtOUqLI0hnsSzf7
         n7ITwTOXZpHUWnL/HpFuIBZfoCAeziDDwkIj6FX7oq4Cs0nk1iesCKAUf2hP7WOIfUto
         A07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399191; x=1798003991;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=;
        b=clw40ijRd54ixd0Mf2cmrMtxPFaWS4N0sbx08oyZtidO0KwqbHWnl8xV68x9FaYE9O
         l3pgTBGTGHs/btvxkOJmJJr9RW19kAe6JcIFIoAsGSZvn9l1oMuOJohN9iInBHrSfYr/
         +9kECtZnx0q3YyYVYITtOz7CTGYj6pHym/ZyHq5eVqgXBGKFwD+uEi+uvzjXeaHTItpI
         OIQwbAN1+f5FgfvNPCt3WFpsWuv6cRHjRCiPI84PwB+Yzv56msDWyEuXbXbTPUXBMGzc
         wTUxAYbnw/pmClpwQTLYHJR/uTygT8XKXVX/Ds8qVsGxYBd/FcULsi4245lPAw0EpgKT
         4fsA==
X-Forwarded-Encrypted: i=1; AL+hErHfZyPS2oU5tdjVK8oYacG61PvhihN2B3xWQmPzuQUqLjF0jn/5OYyolsFBOPxcQ59XxJvZYyELL8oKDla21E3g@lists.infradead.org
X-Gm-Message-State: AB4q+uF5N76CKPmDmdH/dsMcdg5vHhxZSm5EMhjk1M7bE2E9GgS0QUGZ
	/4weSLSRwcmEBX/gfFf6HAjSTToHAIpEAozA3PlMN8yMBSdZ0ZF7V6ZqvsFHqxH5hPzS6Tyi4UD
	8AHmbp3eP1w==
X-Received: from dybmi43.prod.google.com ([2002:a05:7301:fab:b0:387:48d8:26c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c87:b0:387:58bf:9f57
 with SMTP id 5a478bee46e88-38a540d579fmr2510453eec.17.1797399190268; Tue, 15
 Dec 2026 21:33:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:26 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-15-irogers@google.com>
Subject: [RFC PATCH v5 14/16] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_053313_238845_9B95BA42 
X-CRM114-Status: UNSURE (   9.71  )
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 8d2da9ae06dc..cc9bc8c732aa 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -687,6 +687,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -742,7 +744,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


