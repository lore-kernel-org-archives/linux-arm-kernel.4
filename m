Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FAE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AAlxFohQ;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=mCFNTJ5t;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=dZNbljKI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yWIxmNq+yzUMPRE6GXyX0g8wxXsvKXtEubpN7NPfzyg=; b=AAlxFohQPATqEBVNDQoMBtwsfd
	Pnd1TQQ5KN0jBXzz1CU1KQA6zsenbPx3ZVsIvXhwAYGpXSRpGAuxtfKg3N2C1OAqLQRS9jgxtMTd1
	Vk4HoDMP1AxZfKtJ3xOSE+3/ldIu+XIHp1oFytBv+lgqgqMd8O+vRZ+NmPLRkbJwKdxgm/NdAJs9b
	KXW1WlvwAddiDwSQ6Gz7qVmykFY558LzNGoWw/OeKGw6wC/NlOWk6aTs93G0t3jDro+c7MJHDjQql
	Z57t9klpustruzSZC8jGTBXpOej9jsT7sVLiF/wO7wxjRxxomWiDSXxP6apE5kRG4hZvqb90idpkx
	P3bARvpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTQ2-00000009CAw-0soO;
	Tue, 01 Dec 2026 19:21:38 +0000
Received: from fout-a6-smtp.messagingengine.com ([103.168.172.149])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTPz-00000009C9p-0ZnL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:21:37 +0000
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 63B53EC12DE
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 13:20:58 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Tue, 01 Dec 2026 13:20:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796149258; x=1797013258; bh=yW
	IxmNq+yzUMPRE6GXyX0g8wxXsvKXtEubpN7NPfzyg=; b=mCFNTJ5tA0N3leg5+4
	UGeDrxUlxK4bPXXEcY4oXl5jiejV7FF1+eATMv/sDnpF5ai8bIQGhanjAgp48gqT
	SlN1NXpIeVluSTxp1PrYIa6Wxvyof9aJ7zV2R2pmiPNDRLWRgSFZt6QgdwGEY+g6
	fBVtgICjlbPY1T3imml244j2FBYhIcX4rptkzCdXqLdQtyrdN79rOVDPpDWCYLrt
	4saZI/j8ALrSDKn5e9HmFzvYG5oGPGpiQsMmrRDMwcI2mLi0KDY648uSis0jg+uz
	ObdcW6y5ZWc1dZdKnTP59KwIZsV8tjWY/VHm3WdtGqcMfvdaXpNBqYUQxor6nKdh
	EZMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796149258; x=1797013258; bh=yWIxmNq+yzUMPRE6GXyX0g8wxXsv
	KXtEubpN7NPfzyg=; b=dZNbljKIqMKCulv7CqfpSep/L+XfIzl/hC+6EyxEhvXD
	dZ2mpoKPLTKxP1I7ys+SbYAJjXzfSrVfUZ/DmDiDqIUmWjwVWLJFQZb0cGkUPILm
	PRBOZOV0xAlnhJGOWxeJ/TekPVh2apod9+KFP7/N9STnvmWYflnFqS+BaqHtXuc/
	/hn2wnU7saUWoCzspUtat6z99CjocnojGhICS7rLrsRf12KcPx10m1TzR1kCHohN
	E6W+KNhS0OpLAF6iYW/iPfKiPCIIJltm6u79/M3m5+hlmMyiq/Vj+SMu/drLszH/
	h0UtIgAvNlJKQQcm4Gx+r7TRo7yEexxQXw75U2XzeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796149258; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:XdidQ/ZblkaSRBdfOl73dCBIssdwmu4U8QupeUVd8Md43qK
	NSk0gr1MReuOZ88nARmMPS51VW+3DDFF++kZxFdioyNZHl4h3yJK3bdrNp6xal05
	ExR7SANapuQxcdxVA32ra709m3X19pzMt0aGkvi+/VhmmTnlWYj1mqydQHwPIB2g
	xW5sZy0JV4g1COJSJRw5f83SDoeDy/IPIjstNI13+ul+VjkMqxLVce4ETy0OVA0Y
	9of/g8cbwGip1uostufMcdkDe7f9ziMGqp01BupqoKdTqyra6yvvkVlqgtTEbg9u
	lnMppyHlgQZuoPKxsax121chbqdZhKQDOplTZRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:uBn+9CKJ9NOeE1OckVhXSSS67Wu9n6ecEj7ZzbCG+Uw=:SpGZ68aA6isgM2Hg8tM0+MW/4GRSBDWsy5s9tsSyZRI=;
X-ME-Sender: <xms:CRAPa5lquB1qE_eX8cSenQ4lUWfwH_bRzwF9Eeew1wnHJZJhP06wjg>
    <xme:CRAPa_qs5SWnvE-A4INyU3htDAt3ulgryIcaJ-VDMEntWRX_9fENpkLwmBxBg5wGM
    1OyW2OA3T6W7iuztA3uIzdXBszPfE7pWhZbHCOf51S_9zu-g8gWlQE>
X-ME-Proxy-Cause: dmFkZTFNUUhSsW5Sv8Zw4xz+Ot8UUOM0o2eOiPgnjhDQKCQh6iuIGkLkr7PiMHo9FbovM5
    oJ2iILdwG0yYdqxz1RVNEVWzxya/BRtF5bahlmu3p2xW7wpV7CbRtaMHyoInfJADJZQmIz
    KnXDdVfbOf48SWfum8aV/U5aoBbiDOa+dLTdlcs23z+p6VGxLCj2k6w2cgMiEuiCrmsS+X
    2YRf+6BFSu7/9TTwZk1uQ0demNIxDjHMtA7pZzdu+35VOgCWIqRDh42ZIajjSo2+0bTASG
    bedIv31+aMoeZV8c12e59GqW8tjaJSw8le2q0sy6ur3gWOMKE4uYPnHs60hHK3K5ZoOJJn
    ZoVFwF+ZCJiSVSreSFtPRph/ObbaTZTGD5MFOBGJDiClF4NHVtBE66w4MOnBvZgk4KobHu
    10NwS+jD4nd97PdBWY01iKyO8z50NItmhJ/xcaZ6R4bPIfsvG/d2nyXvevAWyRO9/epdL7
    zCKcS6a086bMJ3wCdE5OTtoZDFwLZ9Ex7rVrqJGo3LsWWV/xsfwE90sEuJ1VHilDwzHTq9
    J79ODA6XMO8JFAjl4U/FbcRGTo6o0NhJ8zV+JEi//7M77R9TFI+057QtCqA5J4IuqwWzl0
    0oRVetfAGffektZi5MUHgFJ81YKa3qz084DQMA0UUXzxnrgVbZVAUbVZkOPA
X-ME-Proxy: <xmx:CRAPa9vJoXkotb05pHxOpaiYclE4AGWufKKMzm0D9RXaKOnAnJP4kA>
    <xmx:CRAPax7GaiTL7ZmZRqO5YywEfBrlUMh3jGQT9T5AoCx3XGipHTijmw>
    <xmx:CRAPa_d0Dmc748cVNeoi97tml3VroobaHiQhpyMrQZcNEANdU_GKJQ>
    <xmx:CRAPaxXmkzwr-xSpLHmGlT72xDJ7YjQOIU7npZyywDIoMi8CdBnm0A>
    <xmx:ChAPa7alSQpcyoLLz2IV_3iQCdVTjrNq-kyK0QpvXXHiZmzLOGpLKoRC>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 2CF51B6006E; Tue,  1 Dec 2026 13:20:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A2V5uzrLCCxZ
Date: Tue, 01 Dec 2026 13:20:37 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Paul E. McKenney" <paulmck@kernel.org>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>,
 "Uladzislau Rezki" <urezki@gmail.com>, "Alexei Starovoitov" <ast@kernel.org>
Cc: "Steven Rostedt" <rostedt@goodmis.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Lai Jiangshan" <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>,
 "Peter Zijlstra" <peterz@infradead.org>, "Thomas Gleixner" <tglx@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Puranjay Mohan" <puranjay@kernel.org>, rcu@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Message-Id: <179614881389.4.17347597738097573591@bacik.io>
Subject: [PATCH] rcu-tasks-trace: Let TASKS_TRACE_RCU_NO_MB default on without
 RCU_EXPERT
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_112135_596905_1E0FE98C 
X-CRM114-Status: GOOD (  12.92  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Josef Bacik <josef@toxicpanda.com>

TASKS_TRACE_RCU_NO_MB defaults to ARCH_WANTS_NO_INSTR, on the grounds
(see 1a72f4bb6f3e) that architectures with noinstr entry code only ever
run tracing where RCU is watching and so can dispense with the read-side
smp_mb() in rcu_read_lock_trace() and friends.  But the option also
depends on RCU_EXPERT, and a Kconfig default is not applied to a symbol
whose dependencies are unmet, so on an ordinary RCU_EXPERT=n build of
such an architecture the option is simply absent and every Tasks Trace
reader pays for two full barriers that the architecture does not need.

Keep the prompt behind RCU_EXPERT, so that overriding the default in
either direction remains an expert decision, but let the default itself
apply unconditionally.  On x86-64 and arm64 defconfig this turns the
barriers off, as intended; architectures without ARCH_WANTS_NO_INSTR
are unchanged.

Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
---
Alexei asked for this one on its own.  It hasn't changed since v6 apart
from Paul's Reviewed-by.

v6: https://lore.kernel.org/all/20260929-b4-rcu-tasks-preempt-qs-v6-1-c111ee02caca@toxicpanda.com/

 kernel/rcu/Kconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/Kconfig b/kernel/rcu/Kconfig
index bc9483c0b5d84..7a9fe0ad0a9fe 100644
--- a/kernel/rcu/Kconfig
+++ b/kernel/rcu/Kconfig
@@ -142,8 +142,8 @@ config TASKS_TRACE_RCU
 	default n
 
 config TASKS_TRACE_RCU_NO_MB
-	bool "Override RCU Tasks Trace inclusion of read-side memory barriers"
-	depends on RCU_EXPERT && TASKS_TRACE_RCU
+	bool "Override RCU Tasks Trace inclusion of read-side memory barriers" if RCU_EXPERT
+	depends on TASKS_TRACE_RCU
 	default ARCH_WANTS_NO_INSTR
 	help
 	  This option prevents the use of read-side memory barriers in

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d

