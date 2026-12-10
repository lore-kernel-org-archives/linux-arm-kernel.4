Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FD3606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1o49kkk9;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zTiwez/I;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OTjBXMrn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=; b=1o49kkk9zzUHM2
	CIGpMIShjx1xZ9X5Tv517uLi0rYon8urokzh3yLd+CUPmhcvexBqF0WHjVbTuwwsNfLnFDoDlYAEU
	N2qV7v8vWcRzasrAjsdru1hP+SFzrwvCNExvLtGPkFZBrfd89SlqYcZOm01kH6JsBJRV67xxWCgRr
	QfwUgtsMLknoHw1VY+EEYOGCB3uGI7jjBwPBPpp0c/Ku+pdwY32BxaiK6YbkDeUrv2zvPO/SvTsUz
	pEb1uwdMpc5paLGZ4X4bsQCq5yeyLhYD+nkLQjfPkNX2fdW95HjsSSTPtKWysk9nz1KTIw2VlnRJx
	Arna/hkX0RCT6+s1BzjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfB6-0000000FX9Y-4904;
	Thu, 10 Dec 2026 14:31:24 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfAx-0000000FX7v-2lMQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:31:23 +0000
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=zTiwez/ILiLPKFg7XyoMp8IwQUH9Nf+XN8N8DYITJtEGlu5p5qqA4oV1Eq5O6moel7wx/H
	i4yUuEOK1uoYh1rW2erK/Yn88wdem+oAZdmddAkYIee/Fd3y+ckKPhC3PkSM6QU8zkVFdP
	sKEh9n1yTgMpi5SCOLA9JN/B2aPff9kVLY3alXdxmnqlTU/j+iAIijlRLYkySuEI7k0sp6
	mJKhFX5Kixbq9+IL59JGgBORzAAo+gLzwlY71rE/MAaHKFFVcsZ07CWvQeucGbEvBkDaGF
	uq18bxQxcRGWBEHEjYRo+UlDqQTbIykdBBDdm5Lr5ofnzPRzrIcazUYv8c5VcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iVZVV5i7/rzPLfeRrUEOJEGifhm5XtF8Rrx6Otht7NM=;
	b=OTjBXMrnSb4F8RVfhMuge5kVKGBYz+k0pCRtz8hIeMqxfKr6xjyR8EdaRy23b5T2FlpNSo
	AEclq5tsU9ypjYAQ==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 2/4] ARM: Pass unmasked fault address to handle_mm_fault()
Date: Thu, 10 Dec 2026 15:31:00 +0100
Message-ID: <4ce48b881d7730ba98140085dbd6cbae4b8ed5df.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_063115_872601_8F6B0FBC 
X-CRM114-Status: GOOD (  13.65  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is not necessary to pass the masked address to handle_mm_fault(). None
of the other architectures do that.

More importantly, this causes imprecise addresses to be passed to
mm_account_fault(), causing PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] to report
the wrong addresses.

Pass the unmasked address to handle_mm_fault().

Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
---
v2: new patch
---
 arch/arm/mm/fault.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 19575a1afa31..e5ded01033d5 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -446,7 +446,7 @@ do_page_fault(unsigned long addr, unsigned int fsr, str=
uct pt_regs *regs)
 		goto bad_area;
 	}
=20
-	fault =3D handle_mm_fault(vma, addr & PAGE_MASK, flags, regs);
+	fault =3D handle_mm_fault(vma, addr, flags, regs);
=20
 	/* If we need to retry but a fatal signal is pending, handle the
 	 * signal first. We do not need to release the mmap_lock because
--=20
2.47.3


