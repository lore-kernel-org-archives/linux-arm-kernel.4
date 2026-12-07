Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F294606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dkxqoyFD;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dxf6UQev
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6C17pMh0Bjp9u8P2EP8KM2qzOzRdMr40+epo3w9cko4=; b=dkxqoyFDStnqEz8cAz1/BLyzde
	UeOIR/uC7FufDGMe/oJX6yzpOvCB4RW4m1ETW2Mimcp5F4ShbVvrK7lVKMbobVH10qgt3F0bMvoVL
	RL4oBCD3UoZCIuvpItlaBVCgG3emYrcYn872lUpjAYKHc0v2iIUvKzCfym0WnKyeXRGn6JSMM3Ind
	XFHHttZcywwDEcgLPdOGF6NHoacV8XUIebyzlRoQf4wuTU1uf7Gf5qbp7CIAwXbKZzT5e+1bHLOfe
	xajkyPCRMj+Pe6eBh4wtZGFf/Hd28PopRKyMqGoHRmkstaUfbfRyKgHEnhfE4zW539iqvBeRTbFUy
	KfCCLQ/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagEZ-00000007Pps-25ie;
	Mon, 07 Dec 2026 21:26:55 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagEP-00000007PbB-0lfV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:26:47 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-3875029077eso11257215eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678804; x=1797283604; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6C17pMh0Bjp9u8P2EP8KM2qzOzRdMr40+epo3w9cko4=;
        b=Dxf6UQev5c8HVifmqdSIwk5xvOxDb0yaVjQFvnUNbOOk15j8WEHjWngmXZFV652hWL
         2NziWR96UF2MhFWR6Yy8cl+FMROCfuuNwzKyGYbu7fla4a0qQFMPcvcBf3HOKQnVBlkB
         ZKNEedr6tZocbgu48/zhD8iv5acF0w9+I3XzTINIs4cfh8ZbpGwhqVYv4LE/SuHsIPh0
         RZKeOMAbuVsPcYZYP2uUiDZBWz93NYizkB0XZsnz1+y3Px3fjsYR7KWMNugiQPM/x3HJ
         UCFBtN+OW52HxC4nSayxqnZf1sb8Y9VyT2Xwn4mxb4ET2fWBY0bZ4PQ5ORw/IHILboWa
         Fe3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678804; x=1797283604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6C17pMh0Bjp9u8P2EP8KM2qzOzRdMr40+epo3w9cko4=;
        b=ZXq9be7k+SKYCCe6tUwzJTprkSU2DZLTDCcJw0JI+J8CMEOvuZxsG8jD44l1vUvPDf
         EO2RR8b+BXg76lJ2y9GtpRdqZVKBs6Z4aLMejYsYDKyAU3RFbEWRAjUkpwtACpqDblc0
         fsuH+4tB9d2RMZeKWZCoXKAyRC+eDc711Jpz6HgXbtl2Eg9ZRvWP8ycfVyS0AyNgkz96
         Z6zbjOlGL3Gr8VuG8n2IL4/l/XQSLcBKxDnj38zVzOKSJ+DYIy/EXEOxa+XN16ILB/9i
         P7MsYJlorg40hpFnsJMpy7No2+SLyUsMXg6aq+4j1VxuUldeeqEYTsFVVtiXvRh4Xi2k
         xImQ==
X-Forwarded-Encrypted: i=1; AL+hErHdH6MpG/+9I/MHH/vNW+0JdDBCQV/QlM+G/aVdenTc78LAvTWdYDpX/D6eLOpzpFboy05HUBAcId6aAz2CmVxb@lists.infradead.org
X-Gm-Message-State: AB4q+uGrUJ1I/TRqQ3Bx7iUKLG7cXGR+u3lh8khTonbMZFN+s87V5D7t
	jH5logCUrVdrpOpfrnbuWGgRVEWtguxss9zZadEe2pmBwy6KGwLhQsoOuGRzBpu9Ihee71Mbrg4
	T877dV8E+ig==
X-Received: from dyctb1.prod.google.com ([2002:a05:693c:39c1:b0:386:cb77:8766])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:63d4:b0:386:e392:5031
 with SMTP id 5a478bee46e88-387520db8fcmr11675618eec.14.1796678803559; Mon, 07
 Dec 2026 13:26:43 -0800 (PST)
Date: Mon,  7 Dec 2026 13:26:21 -0800
In-Reply-To: <20261207212625.1532012-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212625.1532012-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212625.1532012-5-irogers@google.com>
Subject: [RFC PATCH v3 4/8] x86: unwind_user: Support Minimal DWARF CFI user unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, jremus@linux.ibm.com, 
	indu.bhagat@oracle.com, wnliu@google.com, dylanbhatch@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_132645_470993_54CF2771 
X-CRM114-Status: GOOD (  12.12  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provide unwind_user_cfi_arch() in arch/x86/include/asm/unwind_user.h for
both 64-bit x86-64 (%rsp=7, %rbp=6, %rip=16) and 32-bit IA-32 compat
(%esp=4, %ebp=5, %eip=8) user tasks, and select HAVE_UNWIND_USER_CFI on
X86_64.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/x86/Kconfig                   |  1 +
 arch/x86/include/asm/unwind_user.h | 32 ++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3..750aa61fec34 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -300,6 +300,7 @@ config X86
 	select HAVE_SYSCALL_TRACEPOINTS
 	select HAVE_UACCESS_VALIDATION		if HAVE_OBJTOOL
 	select HAVE_UNSTABLE_SCHED_CLOCK
+	select HAVE_UNWIND_USER_CFI		if X86_64
 	select HAVE_UNWIND_USER_FP		if X86_64
 	select HAVE_USER_RETURN_NOTIFIER
 	select VDSO_GETRANDOM			if X86_64
diff --git a/arch/x86/include/asm/unwind_user.h b/arch/x86/include/asm/unwind_user.h
index 165f5e250168..a41d72686564 100644
--- a/arch/x86/include/asm/unwind_user.h
+++ b/arch/x86/include/asm/unwind_user.h
@@ -4,6 +4,7 @@
 
 #ifdef CONFIG_UNWIND_USER
 
+#include <linux/unwind_dwarf_cfi.h>
 #include <asm/ptrace.h>
 #include <asm/uprobes.h>
 
@@ -15,6 +16,37 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
 	return user_64bit_mode(regs) ? 8 : 4;
 }
 
+/**
+ * unwind_user_cfi_arch() - Populate x86/x86-64 DWARF register numbers
+ * @ws: User word size in bytes (8 for x86-64, 4 for i386).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * Return: true if @ws is 4 or 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws == 8) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 8,
+			.sp_reg	= 7,	/* %rsp */
+			.fp_reg	= 6,	/* %rbp */
+			.ra_reg	= 16,	/* %rip */
+		};
+		return true;
+	}
+	if (ws == 4) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 4,
+			.sp_reg	= 4,	/* %esp */
+			.fp_reg	= 5,	/* %ebp */
+			.ra_reg	= 8,	/* %eip */
+		};
+		return true;
+	}
+	return false;
+}
+
 #endif /* CONFIG_UNWIND_USER */
 
 #ifdef CONFIG_HAVE_UNWIND_USER_FP
-- 
2.56.1.987.g2ec0ab4260-goog


