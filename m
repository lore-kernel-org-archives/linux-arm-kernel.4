Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5433B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SFdWArNY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=n9S4sY70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hsv9/Hkwy2wHBD7iqg+tCZItgLrmsUsCsJhxi6KCPqc=; b=SFdWArNY5BRoVLNfO0siXseyjH
	kh/4peuJoGdZOVzGV7rM8FPgIgS0iLdwWk5XqFQ0leK6sZPDy3B+IAS3bjt3CUFib5hctKoY3t6fq
	jZIVOYzhpUlGQCwMDsINUjZ0TIIWznUX18TLGCNjWKRWeb0wvxwVdI/0eGL0kSuF/eKTCNZPHOuu1
	8o3Pn0hw1qyjMyV0koyfMlPbLKEOyQWBTwy3U/Vq0wvHU1QbscEG6K0+p5ziz/QS5Fvcf1IYAqics
	c2a5SvKWb3xMB+kHaD4KE57zoHuCaHr3G/92hrvLVR8MMvz+ztcxe3WRAAlxGzi7K689lqKmqktE0
	6skgr4nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacxk-00000006njM-1VHB;
	Mon, 07 Dec 2026 17:57:20 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacxe-00000006nfw-2OQB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:57:15 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4477A14BF;
	Mon,  7 Dec 2026 09:57:11 -0800 (PST)
Received: from e137867.arm.com (unknown [10.57.32.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 795743F7B4;
	Mon,  7 Dec 2026 09:57:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796666234; bh=+8AJLaN4hEbDHKe7YbM2V5F6ROVxrBzyHA2bJ+nr+8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=n9S4sY70ubW+h+fEMqBNmULQt23aGyzjSe45MaHBkrEGktNOJbYww1ZicpeFrxeDr
	 N6Gmxw8J8R5ZPyOsQeBSpJP9E1/6fEKxNT3Vky5aUIchR9YIIyXEUsxTOgp5RKH5SB
	 LicrzQAKJ6Kkebjh30z1QREh1oaxggbcqFSss8ek=
From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
To: linux-arm-kernel@lists.infradead.org,
	Will Deacon <will@kernel.org>
Subject: [PATCH v2 2/4] arm64: insn: fix system register inconsistencies
Date: Mon,  7 Dec 2026 17:56:49 +0000
Message-ID: <20261207175651.254449-3-ada.coupriediaz@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207175651.254449-1-ada.coupriediaz@arm.com>
References: <20261207175651.254449-1-ada.coupriediaz@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095714_695788_C4D485C0 
X-CRM114-Status: GOOD (  10.32  )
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

Two registers in `enum aarch64_insn_special_register` are defined
incorrectly :
 - SPSR_IRQ is named SPSR_I*N*Q
 - SP_EL2's encoding is incorrect and does not correspond to any register

Fix those issues and re-order the registers by value.
Update `enum aarch64_insn_system_register` values and order to be in line
with `enum aarch64_insn_special_register`, so that we can make
`aarch64_insn_gen_mrs()` use the same mask as
`aarch64_insn_extract_system_reg()` while we're here.

This does not change the behaviour, as `aarch64_insn_get_mrs_value()`
already encoded bit 20 being set, even though it is technically part
of the system register encoding.

Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Reviewed-by: Vladimir Murzin <vladimir.murzin@arm.com>
---
 arch/arm64/include/asm/insn.h | 12 ++++++------
 arch/arm64/lib/insn.c         |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/include/asm/insn.h b/arch/arm64/include/asm/insn.h
index 1ce75a442638..5ca8e1d4a164 100644
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@ -118,27 +118,27 @@ enum aarch64_insn_special_register {
 	AARCH64_INSN_SPCLREG_SP_EL0	= 0xC208,
 	AARCH64_INSN_SPCLREG_SPSEL	= 0xC210,
 	AARCH64_INSN_SPCLREG_CURRENTEL	= 0xC212,
-	AARCH64_INSN_SPCLREG_DAIF	= 0xDA11,
 	AARCH64_INSN_SPCLREG_NZCV	= 0xDA10,
+	AARCH64_INSN_SPCLREG_DAIF	= 0xDA11,
 	AARCH64_INSN_SPCLREG_FPCR	= 0xDA20,
 	AARCH64_INSN_SPCLREG_DSPSR_EL0	= 0xDA28,
 	AARCH64_INSN_SPCLREG_DLR_EL0	= 0xDA29,
 	AARCH64_INSN_SPCLREG_SPSR_EL2	= 0xE200,
 	AARCH64_INSN_SPCLREG_ELR_EL2	= 0xE201,
 	AARCH64_INSN_SPCLREG_SP_EL1	= 0xE208,
-	AARCH64_INSN_SPCLREG_SPSR_INQ	= 0xE218,
+	AARCH64_INSN_SPCLREG_SPSR_IRQ	= 0xE218,
 	AARCH64_INSN_SPCLREG_SPSR_ABT	= 0xE219,
 	AARCH64_INSN_SPCLREG_SPSR_UND	= 0xE21A,
 	AARCH64_INSN_SPCLREG_SPSR_FIQ	= 0xE21B,
 	AARCH64_INSN_SPCLREG_SPSR_EL3	= 0xF200,
 	AARCH64_INSN_SPCLREG_ELR_EL3	= 0xF201,
-	AARCH64_INSN_SPCLREG_SP_EL2	= 0xF210
+	AARCH64_INSN_SPCLREG_SP_EL2	= 0xF208,
 };
 
 enum aarch64_insn_system_register {
-	AARCH64_INSN_SYSREG_TPIDR_EL1	= 0x4684,
-	AARCH64_INSN_SYSREG_TPIDR_EL2	= 0x6682,
-	AARCH64_INSN_SYSREG_SP_EL0	= 0x4208,
+	AARCH64_INSN_SYSREG_SP_EL0	= 0xC208,
+	AARCH64_INSN_SYSREG_TPIDR_EL1	= 0xC684,
+	AARCH64_INSN_SYSREG_TPIDR_EL2	= 0xE682,
 };
 
 enum aarch64_insn_variant {
diff --git a/arch/arm64/lib/insn.c b/arch/arm64/lib/insn.c
index e70ac0238515..65b951e57dab 100644
--- a/arch/arm64/lib/insn.c
+++ b/arch/arm64/lib/insn.c
@@ -1624,7 +1624,7 @@ u32 aarch64_insn_gen_mrs(enum aarch64_insn_register result,
 {
 	u32 insn = aarch64_insn_get_mrs_value();
 
-	insn &= ~GENMASK(19, 0);
+	insn &= ~GENMASK(20, 5);
 	insn |= sysreg << 5;
 	return aarch64_insn_encode_register(AARCH64_INSN_REGTYPE_RT,
 					    insn, result);
-- 
2.43.0


