Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18EC606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CxykN7Rz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAMVDXNc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=; b=CxykN7RzKDMyAp
	l2D3l33yBo74I6LuRB1/byL/+Y1Vc0KEdLxvcVrMiPj2V2s+UesZ+zDwggh8t/6hKm9QAAWyHt9fm
	FyR3RuTpZVQdAUtkETFQWTIIN/2EgCNapQUnjGbLrANfUg1Jj7UDgSAr/j2TM6zlHXO6fQsHPWl1D
	TVx5HS1Drh3VpxZIqSvzV9ylvcu++VEdDInKKZlmURI7gVvpWT5c3oRkrwQ+gXwdZtjYHxOTSSaWQ
	7bfE2ZM7aQ4PJZHMkBPygvD4Rqx0HJD6yKQNaz4LDRCVL0S5xMFGFSZcoxrQbqRduaUeEWS+1+K06
	9vaRs5UqJGyR2O29mBmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Vh-00000006SDt-04qh;
	Mon, 14 Dec 2026 07:30:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Uj-00000006RCW-2xvy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6DD2045115;
	Mon, 14 Dec 2026 07:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6CA91F0157C;
	Mon, 14 Dec 2026 07:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233353;
	bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SAMVDXNcbKKCNzdGtHFKqTRDAusEQdEPUq6bCAmrhqydCbEcr7JeDTpUGpixA/CWl
	 T0xNZmt+vHoKw0pZBd5f4SIXlT1o6ZMPvoJQdBLxijp4xqoCj1ehA50G/lqYd05SK3
	 p4O4iE1Kir43nyWTnM+KUleiUQM+2WHeuTDbryffCBIuEdqGj9wtr371PD3ZTsuMyY
	 ceqC3/C5NHOy15mIg2DSB30S7sWt9S1f3aKGmVL6unmmKAd7I/IaqiL3Cs7eseKXMd
	 OOWoHgO/nVUtBGYCl/zq9AqyrO9Evr2UE0amb/799mE9g3RIF5ID+x9mopeViP3lmU
	 pTZvg49xux/rQ==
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
Subject: [PATCH v5 04/22] arm64: Fix EFI linking with -fdata-sections
Date: Sun, 13 Dec 2026 23:28:19 -0800
Message-ID: <edcc0886152239b174458a34789321e0413940d6.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072819.vx7pvMzcS41lQXbEVQb0AyOoz3N7fojAso5xYiuewfk@z>

When building with -fdata-sections, the .init.bss section gets split up
into a bunch of .init.bss.<var> sections.  Make sure they get linked
into .init.data.

Acked-by: Song Liu <song@kernel.org>
Reviewed-by: Miroslav Benes <mbenes@suse.cz>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/kernel/vmlinux.lds.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/vmlinux.lds.S b/arch/arm64/kernel/vmlinux.lds.S
index c95243a8b24ec..402e3d3fd0b4a 100644
--- a/arch/arm64/kernel/vmlinux.lds.S
+++ b/arch/arm64/kernel/vmlinux.lds.S
@@ -289,7 +289,7 @@ SECTIONS
 		INIT_CALLS
 		CON_INITCALL
 		INIT_RAM_FS
-		*(.init.altinstructions .init.bss)	/* from the EFI stub */
+		*(.init.altinstructions .init.bss .init.bss.*)	/* from the EFI stub */
 	}
 	.exit.data : {
 		EXIT_DATA
-- 
2.56.1


