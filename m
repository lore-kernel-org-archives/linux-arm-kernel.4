Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E42606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZEbAqNL6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aHOPHmWv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=; b=ZEbAqNL6rLqwgQh2iVh6badTOR
	n7mda1NGD4kUFtNnPX47Gl2QLOfXEBvnqlB5fo5Rx7GHhb1Vt/k5dcz43bLxNJ8b1vXLBnukQUJh7
	dyeJ90C9styuF0NWB2zNAKY/WXjNhhDSABsPB7krs/pmxVcsLVRWnq3qUCNJ1GOT47jW+uQADdIql
	55Dn/9pKjKJc3SgPqsdDK4qOV12brz6nPIfSstueuBy02rzFV0YT13zauT6VdX8X2TFCvWFqe1ctU
	ybvoJenWMgZCc6DrmXmY3qmDDPRh3kUQuStN+LNOc1h8MgeOhJH/mI54wvGQWt9tZ5z5yHfxwugm5
	uRBkR1yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4LM-0000000FnJL-1VPc;
	Thu, 17 Dec 2026 05:47:56 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4L8-0000000FmpA-2IOw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:46 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-3869accaac2so210966eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 21:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486460; x=1798091260; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=aHOPHmWvwk19CdHMls0abmSw/R3KwO3a+8qAZQA2CMMmkbCFHkkUg//y31K3Ml1lIT
         ppgsaloVJv8t/OF/tv/RiwezRUFhXraRTRWss+O5ZtnwRuUr4LfL4jpsI0np0IImLbd3
         PzMozEdsWtVNjdS/vUcINyywUflPnN8bglYBwILBFFvxN6zKt/jmgbtfdP+IfUl4l0wL
         Gp9+dl4ytFCFObuwmal0h5NTysPm4hGznKqDFI0xNEfRDwPqyk/OFUrohhu4ZkXb1hIw
         78dYS3K/KWsmHAoVpJ/RpbWVj7oh65h+jIqTpXC9hQEXGRXTggGepr3/TlOZpopDvyEo
         pYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486460; x=1798091260;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBttM/fW1SC/E1UM6WGadSQPq9rh6JBQHXUvJL80hUA=;
        b=i9/+iJgACH85yCcIMzKje9RJ1VAqRU6v0lpuNuO5w6E4icTI4KLeCSrZ7EujvS0VvB
         Q9+3kG1e5NFzBFHoTWCE+GAvzIvlRRjdfnwAFbUmFXvCjoJHRxFSrl98Ayfyg+eNmhkE
         Xi8D7j1lKM0IuexUa8tXernVPRfBEQamevflikvtcVQI15yOQ5kMoOUakuTzkiZbEaTb
         k2hKwZ0g77VmiB9x122icJcOMMlEy5dYVH6rxzayNdrMB73P9WoMrByu2TyN/mJgwrEn
         wz4YDCunrFgCKh35PCkvwhupLlbgAK8avYesU3obTcRWBOQ/SHsTyyCjw+y1UxQTueU9
         Ql+A==
X-Forwarded-Encrypted: i=1; AL+hErHfG+uAga3IXuaTx8MbBpbc5+YyLLX3kwrRX5rOTac3ffX6AyEMcBS6q4LK3aSfWC/rSchMquL4teKmLmyMpBDJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEagxMOrP8rgFPzdKbTUC4e21hfyXOrqOtpweT4/BROP20hsD64
	Md+khgIVl2UlotT4yjqr1M5cffp+IMFyQQxGeWkdnVaaHhI8NTm0Ae/pF63pSKqs+uIeRC27QlO
	0YhBZWqw3aw==
X-Received: from dyckg3.prod.google.com ([2002:a05:7301:d183:b0:386:c6ca:4211])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:188b:b0:385:5ea7:73f
 with SMTP id 5a478bee46e88-38a725d1fffmr991223eec.7.1797486459989; Wed, 16
 Dec 2026 21:47:39 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:30 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-16-irogers@google.com>
Subject: [RFC PATCH v6 15/15] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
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
X-CRM114-CacheID: sfid-20261216_214742_657055_14671255 
X-CRM114-Status: UNSURE (   9.52  )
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
2.98.0.rc1.299.g237ac43ce3-goog


