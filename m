Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5B0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n5F57qNz;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CYAt1vag
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=; b=n5F57qNzN+GbqytL25cfrBM4Lf
	ZKgj7RCEuxBwVD68MUq1rUFz2mfjfuuodlhoTgNyNakuY57TbFvSVGqSJghEj/enomOeuDkzrUbMd
	91cf3p9slqjXDOEB8dtHckNsuEio0Tyj3dkMH9LLMvpTSVbPmbcjCbBGJH8IIAQGqf6gDqfkjDy9b
	CjFBJBRCmgrGsmx+aFIE8PWxpjQ0O+rQ3Xzc9LkQGsp+nKHYMtkhWlIDkSob076BXBLSBmY5mAi2t
	KyEl30cqSv1Oq2Corb/tUGqMRH02zrfgzBvRqvc2q2iYRA47xqT8JldyA5Xiimxk86O3AcK0kzLBm
	L0AxK9vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXlT-00000009hKx-0vR8;
	Wed, 02 Dec 2026 00:00:03 +0000
Received: from mail-dl1-x1248.google.com ([2607:f8b0:4864:20::1248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXlP-00000009hK8-1LP6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:00:01 +0000
Received: by mail-dl1-x1248.google.com with SMTP id a92af1059eb24-1b5bbce6a34so1508413c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169598; x=1796774398; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
        b=CYAt1vagrSNNj6We9zfcyDH4H4cxFn4qZ7u/e48+HsVkiIJ1yToxIRN5Cq/+vAZGGx
         qE2+wcL3pkb514Ux4T3c3uZgi2ZmCBkYmiNciKC5Z80oKbvGwKQfeHuLJq+ZnssZ4Lla
         XvDgu5SIJhFcEmvbJ/cvkgBK3LL56E8jgfjpBEJN33A3Lmx4rIKFCLS4I5YSE9ePUbJP
         gXJSxMqIdlkVgTUy30iD2M4THcwYxDBq6W15rVefvMweKYfbZOOUCI1EBYjVjyC8dCBU
         k3TLpi1bd+tl6t7MjjrQBHXZ0UxAdLlR1wUiZPSm7/KbuiuzOpBdiHWz2iZsZe19+t64
         uuIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169598; x=1796774398;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
        b=SEqNso54aqKjs+Xw9swzaGSD2nMWByyw9trrD2ataxe+7JDtAB5dafaorMSuJ9GtbU
         NCNk7Is+m4O87Cpgyz6WdbkT8ShA2+S5/6SOBM4GTwCHB57gLt9KQeBSqLoskBFj3CjF
         zfbbgfOgC/CafPtUEOrWg+JFQoq6Ug338O5J++GDgE+IPf3uIhsHFenTRthVYLdrNNn7
         aFgt5ETuAn/ftIPFKVwhG+N7upIt3L3KMDV82lN5qvfUEtxoaMOqo13BBgY8ozt/8dOI
         tZcTErojqsnm/9by8+e8dtdGVJGxt1colzmEtrTlzekHHSsge21ryG7TmFpiQ/ZZ/XRe
         ykUA==
X-Gm-Message-State: APuU4Z8EVl94YRNigfBxRu0Ppc8xjPnYcpJoltJJ4ivHqhHQK28utVWK
	dINXbs36QEYsk+DJTquhTAu95oCgZxLsU+twtVA4IOUtqEiPiS2BPy6ZQ+ITp1YKaKNrqoKXKk7
	WPNExhg==
X-Received: from dlar19-n2.prod.google.com ([2002:a05:701b:21d3:20b0:1b5:4a31:d69a])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:3a89:b0:1b2:558a:d777
 with SMTP id a92af1059eb24-1b5567b459emr37932786c88.2.1796169597244; Tue, 01
 Dec 2026 15:59:57 -0800 (PST)
Date: Tue,  1 Dec 2026 23:59:54 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201235954.1732864-1-weihsu@google.com>
Subject: [PATCH] ARM: mm: handle VM_FAULT_HWPOISON and VM_FAULT_HWPOISON_LARGE
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_155959_369894_5250601F 
X-CRM114-Status: GOOD (  16.25  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 32-bit ARM, do_page_fault() only handles VM_FAULT_OOM and
VM_FAULT_SIGBUS, falling through to SIGSEGV (SEGV_MAPERR) for any other
VM_FAULT_ERROR bit.

Although ARM does not select ARCH_SUPPORTS_MEMORY_FAILURE, core mm returns
VM_FAULT_HWPOISON (and VM_FAULT_HWPOISON_LARGE for hugetlb with ARM_LPAE)
when userspace accesses a page poisoned via userfaultfd UFFDIO_POISON. As
a result, faulting on a UFFDIO_POISON page delivers SIGSEGV instead of
SIGBUS, breaking both the mm kselftest uffd-unit-tests ("poison" /
uffd_poison_test) and LTP userfaultfd06.

Factor out the common setup in __do_user_fault() and add a
__do_user_fault_mceerr() helper mirroring arm64's handling to deliver
SIGBUS (BUS_MCEERR_AR) via force_sig_mceerr() with the appropriate page
shift (PAGE_SHIFT or hstate_index_to_shift(VM_FAULT_GET_HINDEX(fault))).

Fixes: fc71884a5f59 ("mm: userfaultfd: add new UFFDIO_POISON ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/mm/fault.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7..a31c40eec 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -16,6 +16,7 @@
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
 #include <linux/highmem.h>
+#include <linux/hugetlb.h>
 #include <linux/perf_event.h>
 #include <linux/kfence.h>
 
@@ -168,8 +169,8 @@ __do_kernel_fault(struct mm_struct *mm, unsigned long addr, unsigned int fsr,
  * for preempt RT.
  */
 static void
-__do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
-		int code, struct pt_regs *regs)
+__do_user_fault_prepare(unsigned long addr, unsigned int fsr, unsigned int sig,
+			struct pt_regs *regs)
 {
 	struct task_struct *tsk = current;
 
@@ -199,9 +200,24 @@ __do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
 	tsk->thread.address = addr;
 	tsk->thread.error_code = fsr;
 	tsk->thread.trap_no = 14;
+}
+
+static void
+__do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
+		int code, struct pt_regs *regs)
+{
+	__do_user_fault_prepare(addr, fsr, sig, regs);
 	force_sig_fault(sig, code, (void __user *)addr);
 }
 
+static void
+__do_user_fault_mceerr(unsigned long addr, unsigned int fsr, int code,
+		       short lsb, struct pt_regs *regs)
+{
+	__do_user_fault_prepare(addr, fsr, SIGBUS, regs);
+	force_sig_mceerr(code, (void __user *)addr, lsb);
+}
+
 void do_bad_area(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 {
 	struct task_struct *tsk = current;
@@ -501,6 +517,14 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 		 */
 		sig = SIGBUS;
 		code = BUS_ADRERR;
+	} else if (fault & (VM_FAULT_HWPOISON_LARGE | VM_FAULT_HWPOISON)) {
+		unsigned int lsb = PAGE_SHIFT;
+
+		if (fault & VM_FAULT_HWPOISON_LARGE)
+			lsb = hstate_index_to_shift(VM_FAULT_GET_HINDEX(fault));
+
+		__do_user_fault_mceerr(addr, fsr, BUS_MCEERR_AR, lsb, regs);
+		return 0;
 	} else {
 		/*
 		 * Something tried to access memory that
-- 
2.56.1.911.g883d8bcb20-goog


