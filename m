Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13406606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TbSlEdjs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZjMFFuL8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tb8/j8q/QrZEFM8cvkUXtf7Y3ykPTLl/onEZ1/JGM7s=; b=TbSlEdjsEVDWwq0+m6geRtYdPF
	JmiT5NFZF9iDZ0czDa3dc58KpGS1RmU/wCYFbVdFGEgOLvMyFD5oCAHmtDgXzu14lCtolmx2jgnPI
	zRNZUi9+HYv9GJCIcKmtox5H9zWylY0AeI/SgHa2gQzwPeG3wX4H5/O3jDkvLb4bdjPcKRXL80++R
	uiIJk4ocJrsQ4Rl8U/T2K38zTW3injioFpilIhqKvR24tweMtet4pkyCo2khNvQv4woShXPmdjndb
	HF91DAVrifrkrPaJkR2p5IuxR532gFZBY/LENVuAfhNICuUD2sdGuq9sROCrR3tw6PggcP1YkcQ29
	qj37ycdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacxf-00000006ngH-0oAR;
	Mon, 07 Dec 2026 17:57:15 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacxb-00000006nfD-1BZv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:57:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5C4AA1477;
	Mon,  7 Dec 2026 09:57:07 -0800 (PST)
Received: from e137867.arm.com (unknown [10.57.32.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id C08943F7B4;
	Mon,  7 Dec 2026 09:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796666230; bh=u+F58p0rCOGhhfJt6K4YiWH3gagOet+9tcd/4JLOTPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZjMFFuL8bwxKrW/kHf7foDqnvGE/na8KXwG0X9AuzoGvtj3jxjitnZ+o3/bnRMrt+
	 09RY+K+AJpCqhvstvC47hvIkdYE2Ct/xF2eGj/DHwtqPxnR6IP6fCjKE7+cRW7eCA5
	 wxsj4oqn3XzvZqWSX9XTOo2n6UdlTuuNvkj6IV9Y=
From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
To: linux-arm-kernel@lists.infradead.org,
	Will Deacon <will@kernel.org>
Subject: [PATCH v2 1/4] arm64: sysreg: generate TPIDR, SP and DAIF encodings
Date: Mon,  7 Dec 2026 17:56:48 +0000
Message-ID: <20261207175651.254449-2-ada.coupriediaz@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207175651.254449-1-ada.coupriediaz@arm.com>
References: <20261207175651.254449-1-ada.coupriediaz@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095711_405178_15AEE1A5 
X-CRM114-Status: UNSURE (   9.31  )
X-CRM114-Notice: Please train this message.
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
Cc: Mark Rutland <mark.rutland@arm.com>, Barry Song <baohua@kernel.org>, Vladimir Murzin <vladimir.murzin@arm.com>, Puranjay Mohan <puranjay@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Xu Kuohai <xukuohai@huaweicloud.com>, Lucas Wei <lucaswei@google.com>, Andre Przywara <andre.przywara@arm.com>, Mark Brown <broonie@kernel.org>, Marc Zyngier <maz@kernel.org>, Tejun Heo <tj@kernel.org>, Oliver Upton <oupton@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce missing SYS_DAIF and SYS_SP_EL0 encodings in preparation
for a future commit.
While we are here, replace SYS_SP_EL{1,2} manual encodings with
automatically generated ones.

As the future commit will make use of SYS_TPIDR_EL{1,2} encodings,
replace their and related registers manual encodings with
automatically generated ones as well.

Clean up manual `SYS_CONTEXTIDR_EL2` definition, as it was already
generated.

Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Reviewed-by: Vladimir Murzin <vladimir.murzin@arm.com>
Reviewed-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/include/asm/sysreg.h |  8 -------
 arch/arm64/tools/sysreg         | 37 +++++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/sysreg.h b/arch/arm64/include/asm/sysreg.h
index 42d7415c782b..05e39dd8826d 100644
--- a/arch/arm64/include/asm/sysreg.h
+++ b/arch/arm64/include/asm/sysreg.h
@@ -421,10 +421,6 @@
 #define SYS_PMUSERENR_EL0		sys_reg(3, 3, 9, 14, 0)
 #define SYS_PMOVSSET_EL0		sys_reg(3, 3, 9, 14, 3)
 
-#define SYS_TPIDR_EL0			sys_reg(3, 3, 13, 0, 2)
-#define SYS_TPIDRRO_EL0			sys_reg(3, 3, 13, 0, 3)
-#define SYS_TPIDR2_EL0			sys_reg(3, 3, 13, 0, 5)
-
 #define SYS_SCXTNUM_EL0			sys_reg(3, 3, 13, 0, 7)
 
 /* Definitions for system register interface to AMU for ARMv8.4 onwards */
@@ -522,7 +518,6 @@
 
 #define SYS_HAFGRTR_EL2			sys_reg(3, 4, 3, 1, 6)
 #define SYS_ELR_EL2			sys_reg(3, 4, 4, 0, 1)
-#define SYS_SP_EL1			sys_reg(3, 4, 4, 1, 0)
 #define SYS_SPSR_irq			sys_reg(3, 4, 4, 3, 0)
 #define SYS_SPSR_abt			sys_reg(3, 4, 4, 3, 1)
 #define SYS_SPSR_und			sys_reg(3, 4, 4, 3, 2)
@@ -582,8 +577,6 @@
 #define SYS_ICH_LR14_EL2		__SYS__LR8_EL2(6)
 #define SYS_ICH_LR15_EL2		__SYS__LR8_EL2(7)
 
-#define SYS_CONTEXTIDR_EL2		sys_reg(3, 4, 13, 0, 1)
-#define SYS_TPIDR_EL2			sys_reg(3, 4, 13, 0, 2)
 #define SYS_SCXTNUM_EL2			sys_reg(3, 4, 13, 0, 7)
 
 #define __AMEV_op2(m)			(m & 0x7)
@@ -624,7 +617,6 @@
 #define SYS_CNTV_CTL_EL02		sys_reg(3, 5, 14, 3, 1)
 #define SYS_CNTV_CVAL_EL02		sys_reg(3, 5, 14, 3, 2)
 
-#define SYS_SP_EL2			sys_reg(3, 6,  4, 1, 0)
 
 /* AT instructions */
 #define AT_Op0 1
diff --git a/arch/arm64/tools/sysreg b/arch/arm64/tools/sysreg
index 7ea8c6709254..4cff85019ba2 100644
--- a/arch/arm64/tools/sysreg
+++ b/arch/arm64/tools/sysreg
@@ -3001,6 +3001,10 @@ Res0	4:1
 Field	0	PCRSEL
 EndSysreg
 
+Sysreg	SP_EL0	3	0	4	1	0
+Field	63:0	SP
+EndSysreg
+
 Sysreg	ALLINT	3	0	4	3	0
 Res0	63:14
 Field	13	ALLINT
@@ -3854,6 +3858,15 @@ Sysreg	GCSPR_EL0	3	3	2	5	1
 Fields	GCSPR_ELx
 EndSysreg
 
+Sysreg	DAIF	3	3	4	2	1
+Res0	63:10
+Field	9	D
+Field	8	A
+Field	7	I
+Field	6	F
+Res0	5:0
+EndSysreg
+
 Sysreg	SVCR	3	3	4	2	2
 Res0	63:2
 Field	1	ZA
@@ -3928,6 +3941,22 @@ UnsignedEnum	2:0	F8S1
 EndEnum
 EndSysreg
 
+Sysreg	TPIDR_EL0	3	3	13	0	2
+Field	63:0	ThreadID
+EndSysreg
+
+Sysreg	TPIDRRO_EL0	3	3	13	0	3
+Field	63:0	ThreadID
+EndSysreg
+
+Sysreg	TPIDR2_EL0	3	3	13	0	5
+Field	63:0	ThreadID
+EndSysreg
+
+Sysreg	SP_EL1	3	4	4	1	0
+Field	63:0	SP
+EndSysreg
+
 Sysreg	SCTLR_EL2	3	4	1	0	0
 Field	63	TIDCP
 Field	62	SPINTMASK
@@ -5468,6 +5497,10 @@ Sysreg	CONTEXTIDR_EL2	3	4	13	0	1
 Fields	CONTEXTIDR_ELx
 EndSysreg
 
+Sysreg	TPIDR_EL2	3	4	13	0	2
+Field	63:0	ThreadID
+EndSysreg
+
 Sysreg	CNTPOFF_EL2	3	4	14	0	6
 Field	63:0	PhysicalOffset
 EndSysreg
@@ -5508,6 +5541,10 @@ Sysreg	CONTEXTIDR_EL12	3	5	13	0	1
 Mapping	CONTEXTIDR_EL1
 EndSysreg
 
+Sysreg	SP_EL2	3	6	4	1	0
+Field	63:0	SP
+EndSysreg
+
 SysregFields TTBRx_EL1
 Field	63:48	ASID
 Field	47:1	BADDR

base-commit: 9d3009259f0aa0fe2179f5e09c9c6fc5e4560a0d
-- 
2.43.0


