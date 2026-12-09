Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED73606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IrYz1NL3;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eGGPciSp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aIIc4GeF3ptMfCEcXAS0GHV997go6tpfnha/neDARos=; b=IrYz1NL3CsfRQHMRZ/1wkZ5Ych
	Q6rvxkBlAIya6FYgDh+VMToLXAXyK0eB9uv8XxW4R7vE3a3MO23bisnZ7lDKYT2eqIjtsRJECg7eQ
	txgC3ODiZvnsQ2OXTMCf26Ra8nhQWETS7/yMlUUhWaKOI/Tfblbzy65wH5R8B28JnrZirWEA6gevW
	MAB5IVRqVTd5Xj9r9RgyCVLNyWHgLZdZPem3CXrtScPdSQ3aaxFBL94kLG0eJA3DfoYOyJjLM5Hlp
	Kd8DptxApfpKkt/6EBujoZ46tA/s8rMgYs4WrnWfTnoZMH+EFp+ahqAvTxpYpeELy9rSICKO1+1ud
	VS2AjR8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCxE-0000000BDf4-3h13;
	Wed, 09 Dec 2026 08:23:12 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCwL-0000000BDGN-0c8E
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:22:31 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5E2E72F;
	Wed,  9 Dec 2026 00:21:37 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2863D3F7B4;
	Wed,  9 Dec 2026 00:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796804499; bh=9db8yQSmxq2vqbooNT1Mk3QQNXgeHAoesum6yHdWMxk=;
	h=From:To:Cc:Subject:Date:From;
	b=eGGPciSpaR/F2KtHX5MbVvKXSQ5td7qlFZtMxd7EO54KygIRVljQ0hyFLcBWgZeKG
	 G1wDoRPqR62tNHmeO9lpI0Mj//EC7Yax89HgZcsu63ErggkgXQQ6TLiTufWIr6oUHQ
	 3NLUYD6pRm9pvpd1DSrxvQ6KctOATifQZ5p/jzi8=
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Anshuman Khandual <anshuman.khandual@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64/mm: Change prot_ns_shared's type as ptval_t
Date: Wed,  9 Dec 2026 13:51:35 +0530
Message-ID: <20261209082135.3527557-1-anshuman.khandual@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002217_622821_53B46519 
X-CRM114-Status: GOOD (  11.76  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Page table protection attributes should use ptval_t ensuring all operations
involving these attributes are performed with the correct descriptor width.
prot_ns_shared is currently defined as unsigned long, which could result in
incorrect EFI runtime mappings when pgtable descriptor width changes to 128
in D128 translation mode.

__pgprot_modify(prot, mask, bits)
	__pgprot((pgprot_val(prot) & ~(mask)) | (bits))

create_mapping_protection()
	pgprot_encrypted()
		__pgprot_modify(prot, PROT_NS_SHARED, 0)
	pgprot_decrypted()
		__pgprot_modify(prot, PROT_NS_SHARED, PROT_NS_SHARED)

PROT_NS_SHARED evaluates to unsigned long inside __pgprot_modify() because
prot_ns_shared is defined as unsigned long earlier. Subsequently ~mask will
clear the upper 64 bits from pgprot_val(prot) for 128-bit descriptors.

Change prot_ns_shared type as ptval_t to ensure that PROT_NS_SHARED always
has the appropriate data type irrespective of page table descriptor width.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Anshuman Khandual <anshuman.khandual@arm.com>
---
This patch applies on v7.4-rc6.

This problem was detected while debugging some also random permission faults
in ata_tf_to_fis() when D128 is booted with SMMU V3 in UEFI environment. The
patch fixes those permission faults and D128 now boots all the way.

 arch/arm64/include/asm/pgtable-prot.h | 2 +-
 drivers/firmware/arm_rmm/rsi.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable-prot.h b/arch/arm64/include/asm/pgtable-prot.h
index e71f2e344448..5d76fb007906 100644
--- a/arch/arm64/include/asm/pgtable-prot.h
+++ b/arch/arm64/include/asm/pgtable-prot.h
@@ -80,7 +80,7 @@
 #include <asm/pgtable-types.h>
 
 extern bool arm64_use_ng_mappings;
-extern unsigned long prot_ns_shared;
+extern ptval_t prot_ns_shared;
 
 #define PROT_NS_SHARED		(is_realm_world() ? prot_ns_shared : 0)
 
diff --git a/drivers/firmware/arm_rmm/rsi.c b/drivers/firmware/arm_rmm/rsi.c
index 0fcc4e33bd92..9c9589669c3e 100644
--- a/drivers/firmware/arm_rmm/rsi.c
+++ b/drivers/firmware/arm_rmm/rsi.c
@@ -17,7 +17,7 @@
 
 static struct realm_config config;
 
-unsigned long prot_ns_shared;
+ptval_t prot_ns_shared;
 EXPORT_SYMBOL(prot_ns_shared);
 
 DEFINE_STATIC_KEY_FALSE_RO(rsi_present);
-- 
2.43.0


