Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A017606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q4TIAwuM;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pnvxU5uj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=; b=Q4TIAwuMzSCNJ8zVFDKdkCwZh+
	dtmYlR6yYFzLC8M0hRtkK1lHWRwJcx/ASl2Nw4Q2Cl68xTrtqN+YIvjwzXFxkU5U34YlH01NEuDWY
	4kgttqqEylCY1Orr6VvC/j+Pzz5iOMji3EX14bBuGnTuTBhiUaKCvmN4SpLllfmU0UJdDayYkIj7g
	XbcxoBgbNpdyaQMnK5LhzAUTVkW2q9KsWBKI9bbBQY5M2l0q4u8wrlhMZrXskUhG7lJK7akJpa3Qd
	oHrsKnjGnhHeA1j22YsZIn4pj+MQYNUmyajn8s6Hn/VZ0QZ+UZxGTV/ktmES/B8APqIAof6iMah9Q
	lF8xmifg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhe8-0000000CWlu-2Kyu;
	Wed, 16 Dec 2026 05:33:48 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdb-0000000CVfZ-21B0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:33:29 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-341eff9e381so2654708eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399194; x=1798003994; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=pnvxU5ujV2RqjYB4sBJEcqUfASfRrwzpUqmOtZsMTSAJRGGeEEwdHAt4D5Iko3JPvf
         XJ1LosO9v4x95kVf1hx+Ra+QIP5LIDhXfnxLPBNDxpdFWp8eN430kOH4ycE5riDI44Bk
         gwj1FWjymbXqqJoustgFSkuNs0spKhlgMOzpbAxqhb2BP8fTIR+2Tw0r1z3kz0diI4ir
         hSQm3TDyI38kfV1NlYVmBo/das7hzVvRx5CACHDNlQpifqMqMxp36pSqgVk0Gp9sLZFo
         jvrDbUMDbUaoh6Jt8nbhgDhXxVR3VmD4MWKGxOd4/Tg7LZqIFh3e+kw1lBP2p4FXy7pF
         s/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399194; x=1798003994;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=BSo0v7xx1j6dhBqlfJ7hCVgnGzJTnqY49ehl5YyP0VDAZca1OVpdDQdaXX7saOflU/
         PLughBcBigfgOhBC67X2ygKzefXV7IVrPO+DzWvY08jBM/TBIaJ2Xc4QjX/H7GSSSQfi
         WvacdcoC/avQFATP9ymA0Jmvfyii2KAQ+S/Me8rLD8wIGHH9XBujr8TBdufkDCbEyute
         U5bcd6vtvWa87S1KRX79/2YqD+y2dylTIi9wIL9lzdIIqpAP2bAUgfo9KShbNa87QRHX
         z5y2R8rcrpnf0BBuETkSD+kgrpEhW5a8DRXgmXT0UNQRXXaLFueztF3snfrUOrEnWGXI
         gyvQ==
X-Forwarded-Encrypted: i=1; AL+hErHn7QOuzJWlbX6l/U4E3jmX+0Ou+svgV3cq04U5E9fh6wIll6kwG51D4BUSOiFRxqB2dy0ayKP7hUrHAiDz2til@lists.infradead.org
X-Gm-Message-State: AB4q+uEASwDyWZjDEgBS75EJuwpntBZbks9Js4nWTlSobURhAIVxExWg
	vj3tllgxUsVh4u30gdzdkODlV4A2e9dUJC1/wFxrU00C/3m+ilc/77XpSbI9hmd/HjQMxJ47UuR
	Qlyr98DM6rQ==
X-Received: from dycoz6.prod.google.com ([2002:a05:7301:fc86:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f691:b0:38a:474c:f835
 with SMTP id 5a478bee46e88-38a577f772cmr1304252eec.31.1797399193790; Tue, 15
 Dec 2026 21:33:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:28 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-17-irogers@google.com>
Subject: [RFC PATCH v5 16/16] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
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
X-CRM114-CacheID: sfid-20261215_213315_654061_BC5DD1EA 
X-CRM114-Status: GOOD (  10.27  )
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

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


