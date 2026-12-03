Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D930606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WjJMp4o8;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+iW888I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fiYglMyZJSDCeCuWiO8BAvvYPZt6oVFpF2u111+mJ0o=; b=WjJMp4o8U030PB
	JIv3YpP8AO2b4uyZZpoNnhmHVfrQfB9dS8XZBd0Bq6R7dSYNDZgmHrc+Mm82eUyw15xlQk4zkRqpN
	QqlJTeTyLgQopeSQYDbrh89mAjBygQuLvgaaQxllp7782/Gbpvp1E1zrbYwFExG0IiIxPSBQrGU7s
	KwxBUaS7SxwVtj7xOmKUk3TvAFAH++6gdLN7M2IlE7YeiQ1G4KulNExYpi1jgTd4FUzCHyJaOiHF+
	ELy4HZY3L1eH4VZ6OreMQGMIx1tgTDm0iCZko0ZL/ufgMutP/Y+fPVKCksWQL74LLG1FSC2gAh9mz
	xfcIB0vFLEx7DA62vJdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6oR-0000000EiOV-12Yy;
	Thu, 03 Dec 2026 13:25:27 +0000
Received: from out-162.mta1.migadu.com ([2001:41d0:203:375::a2] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6oP-0000000EiMX-1BSQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:25:26 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ozcKo8WDKU79SZPJSPjacS6wO7fpatkhxPOtrTlP4s0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796304323; v=1; x=1796909123;
 b=L+iW888I4f/HXApN13sT3thSCoFAD4Y02oKtsAzHkI/zhZK5T98zvSfcODUcfCt2KvZ0mugb
 LNMlq5X7ZuWQ9Ie9Jb4xGWF281g2g2+GFyT79ahLk2sA1pgjH1SDWe74WbPyu6fIO1SXE2O0NPC
 vhwFs7IfBxS2TQ8XsuM3/agg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5a9386e179711a23;
	Thu, 03 Dec 2026 13:25:20 +0000
X-Mizu-Trace-ID: 5a9386e179711a23
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Carl Worth <carl@os.amperecomputing.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 1/2] arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
Date: Thu,  3 Dec 2026 13:25:16 +0000
Message-ID: <20261203132517.428942-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203132517.428942-1-fuad.tabba@linux.dev>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_052525_468533_BDA2422D 
X-CRM114-Status: GOOD (  11.58  )
X-Spam-Score: -2.1 (--)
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

kpti_map_pgtbl(), added by commit 47546a1912fc4 ("arm64: mm: install
KPTI nG mappings with MMU enabled"), maps each page-table page at a
fixed address near the top of the address space, after invalidating the
address with TLBI VAAE1.

The operand is the address shifted right by 12, so its upper bits end
up in the TTL field as a hint for a 64K level 3 entry. On a 4K or 16K
kernel the hint is wrong, and a CPU with FEAT_TTL isn't required to
invalidate the old translation. idmap_kpti_install_ng_mappings() can
then read the previous table through it instead of the next one, whose
mappings stay global with KPTI enabled.

Mask the operand down to VA[55:12], matching __TLBI_VADDR().

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/mm/proc.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
index 12aacc74f7647..e122622838ff3 100644
--- a/arch/arm64/mm/proc.S
+++ b/arch/arm64/mm/proc.S
@@ -252,7 +252,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_ttbr1, idmap_cpu_replace_ttbr1)
 	str	xzr, [temp_pte, #8 * (\level + 2)]	// break before make
 	dsb	nshst
 	add	pte, temp_pte, #PAGE_SIZE * (\level + 2)
-	lsr	pte, pte, #12
+	ubfx	pte, pte, #12, #44
 	tlbi	vaae1, pte
 	dsb	nsh
 	isb
-- 
2.47.3


