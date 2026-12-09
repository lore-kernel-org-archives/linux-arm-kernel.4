Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0429606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4v62/xfH;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVnHPjJj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=unR8AIPf5yljsakbg1sajc+n66fVv7aOoKXrKYRhSc8=; b=4v62/xfHgfGaR2X+RnHG1nzdfk
	Q8/qabQeKyP+iu4N0VtN5koyFqnkazrylBOxgKfPY8vYehcQxqucQqoc3zpdmkwKtUXw2TzYGss8a
	u88KRAqpYqPO1SXLOsunU2GmvCUBku/xOGw/c486PgUOHyf37xs1DlzGjNV9YfzFYDq6Fk2UG/wsb
	vPEEu0oAtffPPLcDKf362zQmewVLAYVNqwfzgjZ91FcV92scmKUo+yjka3Gn36bQxEGCtXPhfixoZ
	UEFSHNO9+GEmycoEtYV6rUzkTXU7pas287NFnipYVccuCHiH2MDL6ACBShheCRt64JuD78qq8Echt
	c5C85Vtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyI-0000000BNff-0mu9;
	Wed, 09 Dec 2026 09:28:22 +0000
Received: from out-2.mta1.migadu.com ([2001:41d0:203:375::2] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDy0-0000000BNUJ-3Nu9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:28:18 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Jk4gnzgfH/ZGY9MlEqxaDiqOiSfYuo1QiY4FiXw104g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808462; v=1; x=1797413262;
 b=PVnHPjJjrjk9zYS4Nus6wsuuOmvr340GKVN2qkfjLDf0A79vClHPhxbUFvs9NJgcSzQZfPP/
 WxErnXnbc7dbrodntkbb+amIpuFkt4rqfIiFR0nPHKtf7wzXpX3pkIKPF07xUv559MccjkGLPVw
 dAx6wxSRMX09S+YAGo2mjgbg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d627429ef1f74793;
	Wed, 09 Dec 2026 09:27:42 +0000
X-Mizu-Trace-ID: d627429ef1f74793
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the compat vDSO
Date: Wed,  9 Dec 2026 09:27:40 +0000
Message-ID: <20261209092740.1055831-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012807_372529_81F86B69 
X-CRM114-Status: UNSURE (   9.25  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
__ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
that take operands with the "rZ" constraint. The compat vDSO includes
that header and is built as AArch32 code, for which clang rejects the
constraint:

  ./arch/arm64/include/asm/barrier.h:118:16: error: invalid input constraint 'rZ' in asm

Rather than drop the "Z", which lets GCC pass a zero operand as xzr,
define the helpers only when building for AArch64. The compat vDSO
doesn't use them.

Fixes: 41503c80bfc1c ("arm64/nospec: implement __ternary_nospec() and __ternary_nospec_eq()")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    I hit this with clang 23.1.4.

 arch/arm64/include/asm/barrier.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/barrier.h
index a81bcdcf12bf1..1f7a4908dca5f 100644
--- a/arch/arm64/include/asm/barrier.h
+++ b/arch/arm64/include/asm/barrier.h
@@ -104,6 +104,8 @@ static inline unsigned long array_index_mask_nospec(unsigned long idx,
 	return mask;
 }
 
+/* The compat vDSO includes this header, and clang rejects "rZ" for AArch32 */
+#ifdef __aarch64__
 /* See ternary_nospec() */
 #define __ternary_nospec __ternary_nospec
 static __always_inline unsigned long __ternary_nospec(unsigned long cond,
@@ -139,6 +141,7 @@ static __always_inline unsigned long __ternary_nospec_eq(unsigned long x,
 	csdb();
 	return res;
 }
+#endif /* __aarch64__ */
 
 /*
  * Ensure that reads of the counter are treated the same as memory reads

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.47.3


