Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0855A606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 04:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E15UpaSN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiu3Yptk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=McgfQUW57LUPapuqQoqXymw00X3GPh5NtogRjUKUOPc=; b=E15UpaSNPekhtA
	i43tQ70UxrELIbLlTEb7FLGVwK57JcT1jG3GGpEjY1xMf4A93iffVqGc1fD30MCWUOOIx3moFwwi+
	zwgeGM7fahEBUHzim4dsUnBAFZs3jwjwv00pSqmYyqN/PoHIlJrXQIFuxgotBKS+aJC+5AwB8g6Dl
	6TCo0TN06T6h2A39TEcF9VJJeZtIR90yz7YDI8aLPxA/QrXKs1t67FjNWIoFDm6ogTYf8anR/9V0a
	vnx2blN0/MqndV1YMpzlc+iXu5TWPxYT5la6fuBoe/qd4cONi/84gua/rikgyHS/TEhyVZUGdBOES
	k4bEWJjPUT+YPqRmpGSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFPw-00000006Xbt-08mw;
	Tue, 01 Dec 2026 04:24:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFPk-00000006XPS-1xyk;
	Tue, 01 Dec 2026 04:24:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D32E060D27;
	Tue,  1 Dec 2026 04:24:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B01D1F00893;
	Tue,  1 Dec 2026 04:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099063;
	bh=McgfQUW57LUPapuqQoqXymw00X3GPh5NtogRjUKUOPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fiu3YptkOBKFjBO+hk23u+qhIqi/So+kojn63MOolvgA1mvb41WBO30u4AACeId9J
	 F/BYXdTj3TEB+uOfw5aoqG2EnM30J6og1OMOxi2aUHfeucHleEYHkjYPtoIFuUy4ti
	 OqqCmk6f9BOG0bTouTDwRIEk3s2Lk76XApGu7jYGczqlVUyUX/czsEAyyNHIlVfhSg
	 Slci0cKQxyyCh/EfXZ5Q/zqqSjWKWXUETfXh6ti9BYJrDH/+lHgtyIM1kGXOzWAANg
	 w1kBbVzvCbf1RbDf7A81eORwnJrkez7xXMjzawX+JteCK7IO4QZwQKBMVdnaEiJS3k
	 6eT5eVYsdFyAQ==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	tglx@kernel.org,
	frederic@kernel.org,
	paulmck@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	ojeda@kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v3 07/22] tracepoint: Mark __do_trace_##name() notrace
Date: Mon, 30 Nov 2026 20:21:46 -0800
Message-ID: <20261201042201.3199928-8-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__do_trace_##name() takes the tracepoint SRCU read lock and calls the
probes. It is called from trace_##name(), trace_call__##name(), and the
notrace rust_do_trace_##name(). It is a plain inline function, so if
the compiler emits it out of line, that copy is untraced only because
inline implies notrace.

Mark it notrace explicitly. No functional change.

Acked-by: Steven Rostedt <rostedt@goodmis.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/tracepoint.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/tracepoint.h b/include/linux/tracepoint.h
index e0d838c9ce93..1cd18b56c0a8 100644
--- a/include/linux/tracepoint.h
+++ b/include/linux/tracepoint.h
@@ -308,7 +308,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
 
 #define __DECLARE_TRACE(name, proto, args, cond, data_proto)			\
 	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
-	static inline void __do_trace_##name(proto)			\
+	static inline void notrace __do_trace_##name(proto)		\
 	{								\
 		TRACEPOINT_CHECK(name)					\
 		if (cond) {						\
@@ -332,7 +332,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
 
 #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)		\
 	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
-	static inline void __do_trace_##name(proto)			\
+	static inline void notrace __do_trace_##name(proto)		\
 	{								\
 		TRACEPOINT_CHECK(name)					\
 		guard(rcu_tasks_trace)();				\
-- 
2.53.1-Meta


