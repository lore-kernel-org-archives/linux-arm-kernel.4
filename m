Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6397C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nUVZEqcc;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lCyy0fBH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MuUBtPEIsuQGHKQIGqWVoHTGwGT2+PwAuQx3qI2vsgI=; b=nUVZEqccOEML62
	Z6RNqZeQHSdZv92qLbRmV4cmFXd4GKK7fHzBYDoYAtqlwj0Q6YCHeqdlh8PGIIAnPpZozObl4F2VK
	9UMASDxKJ/D2wkGS57T3iXwA83ysFBt251Eq8yj8yyZXsPbYknRkNPJtyIoS11OoZuRIL9zNCLJQS
	n0o8LgVoo3lA0umSwKcef3wCWiB02JUuY3mhmAgaZur4niAMvTRgCVgd+HNZ8oNPopSGqu6DZV4LY
	fcQNL9gSISuArpTp1K9zXoiQ7jI8MbONfOQh7ecH/Ew6M+3dAEKDbdQlIj7iv7GLv2vWBAvDRMx/k
	QSVpmfLbBuFbJTx/y1ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3jQ-0000000563h-0tB1;
	Mon, 30 Nov 2026 15:55:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3jG-00000005606-0XaO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:55:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3EA911655;
	Mon, 30 Nov 2026 07:55:42 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 907263F86F;
	Mon, 30 Nov 2026 07:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796054145; bh=Nud9BG5nI2qq45ZWzPkhafVAZsMp1Mr2VT0zY1MybCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lCyy0fBHryf6Lzq43nWIPC3VCzt4ZgI8J6v/7t4XhuDk70X7JxCrYj3mn9gX4a+6W
	 IlTIu1P2EsAUXUJwbq2pCnhCeaf3QWWZaI/RM00X6IMdxOyFGvAJpYvFKcU6U/6v17
	 eqFOQYpCTX3dgZLvZYR0fRaTpvplUmM4oza82Lj4=
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lpieralisi@kernel.org,
	ruanjinjie@huawei.com,
	liaochang1@huawei.com,
	ashok.raj@oss.qualcomm.com,
	maz@kernel.org,
	kas@kernel.org
Subject: [PATCH v3 02/44] arm64: acpi: Drop redundant IRQ state check from apei_claim_sea()
Date: Mon, 30 Nov 2026 15:54:24 +0000
Message-Id: <20261130155506.118408-3-vladimir.murzin@arm.com>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <20261130155506.118408-1-vladimir.murzin@arm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075546_243310_29B7B143 
X-CRM114-Status: GOOD (  18.32  )
X-Spam-Score: -4.4 (----)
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

Currently, apei_claim_sea() can be invoked from two places: KVM and
the arch fault handling code.

The former always calls apei_claim_sea() with IRQs enabled:

| /*
|  * Give APEI the opportunity to claim the abort before handling it
|  * within KVM. apei_claim_sea() expects to be called with IRQs enabled.
|  */
| lockdep_assert_irqs_enabled();
| if (apei_claim_sea(NULL) == 0)
|	return 1;

Since KVM does not pass regs, apei_claim_sea() relies on the live
interrupt state:

| return_to_irqs_enabled = !irqs_disabled_flags(arch_local_save_flags());

which always evaluates to true.

The latter guards the call with a user_mode() check:

| if (user_mode(regs) && apei_claim_sea(regs) == 0) {
|	...
| }

In this case, regs_irqs_disabled(regs) cannot be true.

Thus, return_to_irqs_enabled is always true for both callers.

Drop the redundant check and simplify the code.

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
---
 arch/arm64/include/asm/acpi.h |  4 ++--
 arch/arm64/kernel/acpi.c      | 28 ++++++++--------------------
 arch/arm64/kvm/mmu.c          |  2 +-
 arch/arm64/mm/fault.c         |  2 +-
 4 files changed, 12 insertions(+), 24 deletions(-)

diff --git a/arch/arm64/include/asm/acpi.h b/arch/arm64/include/asm/acpi.h
index 8a54ca6ba602..2ca5221bdd52 100644
--- a/arch/arm64/include/asm/acpi.h
+++ b/arch/arm64/include/asm/acpi.h
@@ -118,10 +118,10 @@ int get_cpu_for_acpi_id(u32 uid);
 
 static inline void arch_fix_phys_package_id(int num, u32 slot) { }
 void __init acpi_init_cpus(void);
-int apei_claim_sea(struct pt_regs *regs);
+int apei_claim_sea(void);
 #else
 static inline void acpi_init_cpus(void) { }
-static inline int apei_claim_sea(struct pt_regs *regs) { return -ENOENT; }
+static inline int apei_claim_sea(void) { return -ENOENT; }
 #endif /* CONFIG_ACPI */
 
 #ifdef CONFIG_ARM64_ACPI_PARKING_PROTOCOL
diff --git a/arch/arm64/kernel/acpi.c b/arch/arm64/kernel/acpi.c
index 681aa2bbc399..2f36f2aafb7b 100644
--- a/arch/arm64/kernel/acpi.c
+++ b/arch/arm64/kernel/acpi.c
@@ -384,24 +384,18 @@ void __iomem *acpi_os_ioremap(acpi_physical_address phys, acpi_size size)
  * Claim Synchronous External Aborts as a firmware first notification.
  *
  * Used by KVM and the arch do_sea handler.
- * @regs may be NULL when called from process context.
  */
-int apei_claim_sea(struct pt_regs *regs)
+int apei_claim_sea(void)
 {
 	int err = -ENOENT;
-	bool return_to_irqs_enabled;
 	unsigned long current_flags;
 
 	if (!IS_ENABLED(CONFIG_ACPI_APEI_GHES))
 		return err;
 
-	current_flags = local_daif_save_flags();
-
-	/* current_flags isn't useful here as daif doesn't tell us about pNMI */
-	return_to_irqs_enabled = !irqs_disabled_flags(arch_local_save_flags());
+	lockdep_assert_irqs_enabled();
 
-	if (regs)
-		return_to_irqs_enabled = !regs_irqs_disabled(regs);
+	current_flags = local_daif_save_flags();
 
 	/*
 	 * SEA can interrupt SError, mask it and describe this as an NMI so
@@ -413,19 +407,13 @@ int apei_claim_sea(struct pt_regs *regs)
 	nmi_exit();
 
 	/*
-	 * APEI NMI-like notifications are deferred to irq_work. Unless
-	 * we interrupted irqs-masked code, we can do that now.
+	 * APEI NMI-like notifications are deferred to irq_work.
 	 */
 	if (!err) {
-		if (return_to_irqs_enabled) {
-			local_daif_restore(DAIF_PROCCTX_NOIRQ);
-			__irq_enter();
-			irq_work_run();
-			__irq_exit();
-		} else {
-			pr_warn_ratelimited("APEI work queued but not completed\n");
-			err = -EINPROGRESS;
-		}
+		local_daif_restore(DAIF_PROCCTX_NOIRQ);
+		__irq_enter();
+		irq_work_run();
+		__irq_exit();
 	}
 
 	local_daif_restore(current_flags);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 86aa0b6fa8b5..e53d99c3bc4b 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2364,7 +2364,7 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)
 	 * within KVM. apei_claim_sea() expects to be called with IRQs enabled.
 	 */
 	lockdep_assert_irqs_enabled();
-	if (apei_claim_sea(NULL) == 0)
+	if (apei_claim_sea() == 0)
 		return 1;
 
 	if (host_owns_sea(vcpu, esr) ||
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..6438532b6909 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -881,7 +881,7 @@ static int do_sea(unsigned long far, unsigned long esr, struct pt_regs *regs)
 
 	inf = esr_to_fault_info(esr);
 
-	if (user_mode(regs) && apei_claim_sea(regs) == 0) {
+	if (user_mode(regs) && apei_claim_sea() == 0) {
 		/*
 		 * APEI claimed this as a firmware-first notification.
 		 * Some processing deferred to task_work before ret_to_user().
-- 
2.34.1


