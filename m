Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1FA606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VThzzZsS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iryXSsXZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sz+sQQgo5yOpP/Ka/S7Yq0yayFVl1JlPcvhqxlph+Lo=; b=VThzzZsSzVeKk1
	I0TN6Vg6bVUyO+g/zFeqDzfCT274CpH7zHnB8bK4BPFpTQJ3X+OTrhjfNznS/HUoKP2Cy3jis1jw1
	COQuU8QWl8fUZc7gNIgmOaesdFTCZQYty9U+EDPtNaTyDZe11AgKt4fA2Qfon72bwWwLkc3crkh5U
	6HRqDlIn/o+CQLOG5J8tORdS9gnqZ/mxx4O17kmgwbWq/068xlt6pzFKgJKyNMx+B6VkNi7mc+nDR
	DVPeBzRQmaYjfrl0n6sX17mVlruujrz6Ke8CF5IIac0VPPbsokpLJxvJxmm0ybCyIMy+zcxNK17QT
	w0xG6Yw84jxaXUqqmQlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6gd-0000000BWAU-0lSE;
	Tue, 22 Dec 2026 20:42:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6gX-0000000BW93-2WU0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:42:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DB1FF61175;
	Tue, 22 Dec 2026 20:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B111F000E4;
	Tue, 22 Dec 2026 20:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972132;
	bh=sz+sQQgo5yOpP/Ka/S7Yq0yayFVl1JlPcvhqxlph+Lo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iryXSsXZuMkzQQCX9oWFcXSDT3R0VhY2yBtMcf47VEGREpaIDXQnSnNKPd9322J/U
	 7UCIbZPvBOTThyWojahfu32Qq0eGme5bQK/S4ejJdTiaS3GZj8TqHGyMnmnhxkzt9j
	 UO1ckV38lmhsd4w72tcafmNojJNme/JihYReONPC1KHimgIMbn7Tf/XV4bBlvvEQKV
	 mkRST8V2/WZBapSr2Qim3e8tEkudqxzfw2jHE1lWFT1Me/QMwlaR99Jp3l/frvpsG3
	 FbkUZVZMtlNYNPLCAqCrmOrRK0OBrbg0U/oGgwByG8D/WeRXDLaoCCG7tO1SZQyEw9
	 AYNFxxuljFWEw==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.orrg,
	rostedt@goodmis.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	linux-kernel@vger.kernel.org,
	leo.yan@arm.com,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v5 1/4] perf: Make perf_fetch_caller_regs() __always_inline
Date: Tue, 22 Dec 2026 12:42:03 -0800
Message-ID: <20261222204206.847953-2-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261222204206.847953-1-andrii@kernel.org>
References: <20261222204206.847953-1-andrii@kernel.org>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

perf_fetch_caller_regs() passes CALLER_ADDR0 to
perf_arch_fetch_caller_regs(), which architectures implement as macros
that also take the frame or stack pointer in place, e.g., with
__builtin_frame_address(0) or current_stack_pointer. All of these are
meant to describe the function calling perf_fetch_caller_regs(), so
they have to be evaluated in it. If the compiler outlined
perf_fetch_caller_regs(), they would be taken one frame deeper, in
perf_fetch_caller_regs() itself.

Make perf_fetch_caller_regs() __always_inline, so this doesn't depend
on the compiler's inlining decisions. GCC and clang already inline it,
so this is not expected to change generated code.

Suggested-by: Mark Rutland <mark.rutland@arm.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 include/linux/perf_event.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index e1e11500df09..ddd3ad5b265d 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1598,7 +1598,7 @@ static inline void perf_arch_fetch_caller_regs(struct pt_regs *regs, unsigned lo
  * NOTE: assumes @regs is otherwise already 0 filled; this is important for
  * things like PERF_SAMPLE_REGS_INTR.
  */
-static inline void perf_fetch_caller_regs(struct pt_regs *regs)
+static __always_inline void perf_fetch_caller_regs(struct pt_regs *regs)
 {
 	perf_arch_fetch_caller_regs(regs, CALLER_ADDR0);
 }
-- 
2.53.1-Meta


