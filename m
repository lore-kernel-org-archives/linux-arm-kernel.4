Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0311C606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z5Yt4Vj4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVgYt6RZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qIKsrc7lq52p9w5yh3CcncTLUUwcHoz0jgq+E4o0PWM=; b=Z5Yt4Vj4Ofnytd
	XqO18ORb+sYkDHJcnvrWRBjiCO96cjTwgALf2qDemMSVVNz9AnZhzDVaIjEruGdXvhxiKamIKDp46
	HNw5yPEWH0BhbousVM+RXr7iSoBHj5zWdl7r/ZRX3885ZRbc5wUoyyLeo+/l9NmN63yp1RDvKGaVV
	PL9mnJmbMYaHjBOtrs7ns13KumzV2DY+aLbc1pVypD3bYWf64XMDvq35wjcAj6WW1JcPdGDbQCqYI
	V2hjvBNIc2BJ4yQs0LygilHB+/V2pROraLQJ3XiXYAYo3uVLSop6hnIL3vrGoLv8LbsLnj1py+Cdk
	aCsUr9xuqhS/MK1+rfNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0UW-00000006QvY-3xsc;
	Mon, 14 Dec 2026 07:29:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0US-00000006QtE-1pjp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:28:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93C7D61CD4;
	Mon, 14 Dec 2026 07:28:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE611F0156C;
	Mon, 14 Dec 2026 07:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233335;
	bh=qIKsrc7lq52p9w5yh3CcncTLUUwcHoz0jgq+E4o0PWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CVgYt6RZeRSAe1IWKyz8O0Ry0X/7eMutOfRoLWqJ6cc2/JsFoZyhOTWQz8a4Wfa0t
	 qFe0sQZsKVHVYF6OVSHd8lbc59FCSd7ojD36R++eh67vWSi/Mkmkythk4L0tmOzsCp
	 GkdsumXJ4jj2z/VgnqSIQn4pAhTW3E8NwoFuFtRaO1NIZdtoCX6Pg15vQwJtY98Ga1
	 GJN3v2IP23aezxvQE2z93bB5OA7W7t0pTWLnB7BPTSezcAQVbLdh9n9YJ+gyhOlbO4
	 PXNh0WHfde6Rlj5IKHvY6PZmG5TGUX+w1IrM4WZjVnalT4ue5zEtG9Qoq6oDdBztVE
	 oIhVCQmcfnjdA==
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>
Subject: [PATCH v5 02/22] objtool/klp: Fix abs_and_addressable test for arm64
Date: Sun, 13 Dec 2026 23:27:54 -0800
Message-ID: <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, the abs_and_addressable test fails to build with Clang:

  error: fixup value out of range

The code reference to the absolute symbol becomes adrp/add.  GNU as
emits a relocation for it, but Clang's integrated assembler tries to
resolve it at assembly time and can't encode it.

Drop the code reference for Clang on arm64.

Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 .../tests/generic/fixtures/abs_and_addressable.c      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/objtool/tests/generic/fixtures/abs_and_addressable.c b/tools/objtool/tests/generic/fixtures/abs_and_addressable.c
index 6392ff99af421..2f8171411f960 100644
--- a/tools/objtool/tests/generic/fixtures/abs_and_addressable.c
+++ b/tools/objtool/tests/generic/fixtures/abs_and_addressable.c
@@ -25,6 +25,13 @@ extern char abs_sym[];
 __asm__(".globl abs_sym\n"
 	".set abs_sym, 0x1234\n");
 
+#if defined(__aarch64__) && defined(__clang__)
+/* Clang arm64 assembler can't handle adrp to an absolute symbol */
+#define ABS_REF	0
+#else
+#define ABS_REF	((int)(long)abs_sym)
+#endif
+
 int helper(int x);
 int helper(int x) { return x + 1; }
 
@@ -37,8 +44,8 @@ __asm__(".pushsection .discard.addressable, \"aw\"\n"
 int target(int x)
 {
 #ifdef PATCHED
-	return helper(x) + (int)(long)abs_sym + 1;
+	return helper(x) + ABS_REF + 1;
 #else
-	return helper(x) + (int)(long)abs_sym;
+	return helper(x) + ABS_REF;
 #endif
 }
-- 
2.56.1


