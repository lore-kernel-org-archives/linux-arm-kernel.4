Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC57606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AQoB2b1e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zp4hCkjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=; b=AQoB2b1eyrDjAUPxuC+PkAeWna
	yc9n92FlUXVyu6/+gICofqcP0sOuhZdk4lO6Ia50hL26VXw7UPik0RFlC61gSDJ3921YvwEClFkFW
	h0VSDwhY7KfqwWygHYKDNUCyIlik42MzmwwnZb4RRxeTKDKUL6gld38AF2yeA3fJI46SfmWICvtNg
	2KWXAdfx1ZdDG5ARR1uExHqoHtiZMH+SBB5wSt/XAzEYlaVi/qjOwvDXyeO6Ms8+RICOTfTV4jBK1
	SX17/zA6JHtZCr1LFCrtTe/7Zuyynx993Muyo5hOJ1O19J5H+ACJtIqAI69cGMNTIaTgRG0GwKIri
	7eEI7oTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwpl-000000067oA-2Hqs;
	Mon, 14 Dec 2026 03:34:41 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwpj-000000067ni-0Uc6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:34:40 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1311118b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 19:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219278; x=1797824078; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
        b=Zp4hCkjPnWDqJN+wcUNuuEEjs6a5GuSus7nE9vdTO5+zVVppAmFVJyBHhEkttmkQEO
         AwuiPRyTdilwaS9kfyBJyaAEufj7KGVagE7Wkp9AJ7SJD0GoBfya/r3Lo6LeWgzmNV2c
         K2JmTMGc4ctn2i4vf6lzCT1+oOON3S7+kZZuGQ9vvTTBLvYCJRZjWOLZfgNMm4WiSxMN
         D66a9eGmfvri6o5SoZfIUYRFRjRMGEVEdhP2uKE/PLBcMxb7ZQHQiebP6RpAgwhjXuTi
         ufJpFAACT7ab1IXWmlY0IPe/HvHd8/KUv0cjXBYI2tgJdc99A7lR7mCGBczrhfoR17pq
         heLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219278; x=1797824078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
        b=xz/BpRnU0qP5qbwka9B2p/UdqUR6hPPMkWpxA41D+mkbG7VsyY5Oidoff5O3SeVGA1
         QdFEu29uuaYdPuiPJJHXgTwab0jipO4ZQyl00sezsOvi6kqFfBHqXXD5ZEBzwMjYXyp1
         h+puChOd2/6FD+tXWpl9JfJHmxA155lMeTIJvWCTYO8dpX61I13eCPtnATc7LXyyUMMW
         cUHyCXBLoCSsIXndN/te3uMqf86ChIRHZ6WLcGoD94tcLJ9KJ2WIV2jeBqDEgxaWCbj8
         R/QaS6LBlKnbY43Bx/xzTBCFp0ZTwF/2IlOkAk94I6ubzbf+L+L3XmgnQsAzQ3OqJhdv
         om3g==
X-Gm-Message-State: AB4q+uG9BAxyPv6uIfBAQP4bAh/LdAxWBvPM3ek+E9PV+bNzSc4BqvNR
	/FBKYSLnqw18Gig9HN6izrakC+7R6g1BYF9DRcEf1APN+/J0MjNgET7w
X-Gm-Gg: AZFdTZeTszbV8TzqPwZvrfHFAP10xLex3jDMRsI1ePs4lqKK2e/6sxU6hemkpfR775z
	FvhsikSVmxTeut7w0EYMeIDS5rn2pBACnHGJosEm6tk9nMiKcP5WNn+o8l0T4k1biKJ7Suy4LUx
	T1T9CJyqNDyzpNt19HXgVV+LDuzXaoKoWBBrlqzeIqvXfcA5bxVZmF4zTKgoEN6/CmfU5Yx/SeC
	TV9tX9SoTAJy3Rs91GCZTKpbzI1wRM0JNbWaHcuugbUk6UDx5Gw4TMjP5yYeMtoyyF2odxo4iK2
	ZOq7QnxqlH+ycDLBqfUG1GxUVyMDpYi+5sP6vgsuBcdeuWqqRCNG0EXnWMUNZu9xdDPjqtXEqrd
	KKIQLeidyCFiqTcALGlgHyqRPQq/jgDPYxC2pyy6hQvu2C7FAMbQMfbVloDyyd2DfN9lurxa/0X
	8gy67gyjbknAPZplSLqixa4ijVAzD50a/r1761v0t9jSnven5vNrdQncaCd6pRAiuKEBLPjxcw8
	zIlSBISe2QSGAO8d1Hw28SRPaLGztZ5sXZcJwOtlBY+J6bHefYEzBdTzS/WWGbVyIpsq89GRn2k
	6WJCrEsuQg1M8Nys/6YC5Y2EqeiKxVbV/V9V7xm9ej5y
X-Received: by 2002:a17:90b:5186:b0:3ac:bc3d:6fe8 with SMTP id 98e67ed59e1d1-3b8e9fef551mr3817752a91.34.1797219277841;
        Sun, 13 Dec 2026 19:34:37 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm3051698a91.4.2026.12.13.19.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:34:37 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: linux@armlinux.org.uk,
	akpm@linux-foundation.org,
	david@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	ljs@kernel.org,
	rppt@kernel.org,
	deller@gmx.de,
	linmag7@gmail.com,
	klarasmodin@gmail.com,
	anshuman.khandual@arm.com,
	will@kernel.org,
	steve.capper@linaro.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] ARM: mm: use upper_32_bits() in {pte,pmd}_isset()
Date: Mon, 14 Dec 2026 11:33:59 +0800
Message-ID: <20261214033359.1231222-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_193439_184638_18354480 
X-CRM114-Status: GOOD (  12.32  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vernon Yang <yanglincheng@kylinos.cn>

With CONFIG_ARM_LPAE=y, pteval_t and pmdval_t are 64-bit types and
software flags such as L_PTE_DIRTY (bit 55), L_PTE_SPECIAL (bit 56), and
L_PMD_SECT_DIRTY (bit 55) reside in the upper 32 bits.

pte_isset() and pmd_isset() test whether the flag fits in 32 bits via
`(u32)(val) == (val)` to decide whether `!!` is needed before downcasting
to int. Casting a 64-bit constant with bits set above bit 31 to u32
triggers sparse warnings at every pte_dirty(), pte_special(), and
pmd_dirty() call site, for example:

  mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)

Use `!upper_32_bits(val)` instead of `(u32)(val) == (val)`.
upper_32_bits() safely handles both 32-bit (non-LPAE) and 64-bit (LPAE)
values without shift-width or sparse constant-truncation warnings,
evaluates `val` once in the condition, and produces identical generated
code.

Fixes: f2950706871c ("ARM: 8108/1: mm: Introduce {pte,pmd}_isset and {pte,pmd}_isclear")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 arch/arm/include/asm/pgtable-3level.h | 4 +++-
 arch/arm/include/asm/pgtable.h        | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/pgtable-3level.h b/arch/arm/include/asm/pgtable-3level.h
index 7b71a3d414b7..66ac5c06cedb 100644
--- a/arch/arm/include/asm/pgtable-3level.h
+++ b/arch/arm/include/asm/pgtable-3level.h
@@ -111,6 +111,8 @@
 
 #ifndef __ASSEMBLY__
 
+#include <linux/wordpart.h>
+
 #define pud_none(pud)		(!pud_val(pud))
 #define pud_bad(pud)		(!(pud_val(pud) & PUD_TABLE_BIT))
 #define pud_present(pud)	(pud_val(pud))
@@ -173,7 +175,7 @@ static inline pmd_t *pud_pgtable(pud_t pud)
 #define pte_huge(pte)		(pte_val(pte) && !(pte_val(pte) & PTE_TABLE_BIT))
 #define pte_mkhuge(pte)		(__pte(pte_val(pte) & ~PTE_TABLE_BIT))
 
-#define pmd_isset(pmd, val)	((u32)(val) == (val) ? pmd_val(pmd) & (val) \
+#define pmd_isset(pmd, val)	(!upper_32_bits(val) ? pmd_val(pmd) & (val) \
 						: !!(pmd_val(pmd) & (val)))
 #define pmd_isclear(pmd, val)	(!(pmd_val(pmd) & (val)))
 
diff --git a/arch/arm/include/asm/pgtable.h b/arch/arm/include/asm/pgtable.h
index 8dd17d20faa3..0147c1653dfc 100644
--- a/arch/arm/include/asm/pgtable.h
+++ b/arch/arm/include/asm/pgtable.h
@@ -45,6 +45,8 @@
 
 #ifndef __ASSEMBLY__
 
+#include <linux/wordpart.h>
+
 /*
  * This is the lowest virtual address we can permit any user space
  * mapping to be mapped at.  This is particularly important for
@@ -155,7 +157,7 @@ static inline pte_t *pmd_page_vaddr(pmd_t pmd)
 
 #define pte_clear(mm,addr,ptep)	set_pte_ext(ptep, __pte(0), 0)
 
-#define pte_isset(pte, val)	((u32)(val) == (val) ? pte_val(pte) & (val) \
+#define pte_isset(pte, val)	(!upper_32_bits(val) ? pte_val(pte) & (val) \
 						: !!(pte_val(pte) & (val)))
 #define pte_isclear(pte, val)	(!(pte_val(pte) & (val)))
 
-- 
2.56.0


