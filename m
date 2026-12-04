Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDF7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gQxvdsMz;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gald+MR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xnzA4BpwhSUHBS0q6xIAibkDfJRI2M4bikM7ccwuLcU=; b=gQxvdsMzCyAwO32ecQUkFBzsK9
	3HzccD9Oqsbqh//6GQDoWP5Qfxs3XBuw84rkbSiAqi3PWmGE3brSGe4ws5WzoUx4Mrt590nEnXEZO
	+Lz4tMqlivXWy16XZITAoqmxoiupUzayC0nkWfpII7SoD83t/17qRt61x8o265wWhrT2H1JffyLA9
	esMZIvzlis66eSNFGrthiyTM7VtDDjER/5qxAk83cQRm6Z8DeRhGcmPc3ximwVg+Iu9BYPzqKahub
	7MrTvJAWHpvsI4vZgZ347jh2Lc3F/8uUdJIrTIrjt7vuESe5f5nIG0erfpr/g2Bj07RfTCTeBXpw1
	z5IPgp+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIct-0000000GOEH-0wdL;
	Fri, 04 Dec 2026 02:02:19 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIcX-0000000GODB-0b6G
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:02:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=xn
	zA4BpwhSUHBS0q6xIAibkDfJRI2M4bikM7ccwuLcU=; b=Gald+MR4DcpsPBUOYp
	HtVL7NXc2pKmo3WMnoWmSVZg5JPZKvcYcR6qzPebOiO4Vx0s0++kE8FeLrvWsdBX
	ilNbPiqq695q/sIC1VeqfsTRGMGj/rcbScmknBvwdW7DRoPTQy6dIXoeVlcgIK7H
	jvl9yXNMzWr4ZK3QbQmjUY7m0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD33_0HHxJrZMIFLw--.44365S2;
	Fri, 04 Dec 2026 10:01:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] arm64: move CFLAGS_REMOVE_insn.o to arch/arm64/lib/Makefile
Date: Fri,  4 Dec 2026 10:01:41 +0800
Message-ID: <179634970118.74470.1923533876716280169@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD33_0HHxJrZMIFLw--.44365S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4DGFy7urWUKFWUZF4fXwb_yoW8tF1xpa
	nYkanrJrWkWay8C3s7XFs3XFy5Aa1qqr1FqFyDWryUtr98Zr1SvFWft34DGayUKr1fZayI
	vw4Yvr1UJFW5AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gco8GsSHwfZhAAA3N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_180158_611750_7DB6A0E4 
X-CRM114-Status: GOOD (  10.91  )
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ftrace exclusion for insn.o is in arch/arm64/kernel, but the
instruction encoding object is now built in arch/arm64/lib.
Object-specific flag removal is evaluated in the directory building the
object.

Move the rule to the lib Makefile. This addresses the stale rule; it
does not establish that a particular tracing recursion has been
observed.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 72fd723694b6 ("arm64: Move instruction encoder/decoder under lib/")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built the arm64 lib directory with Clang 18, W=1 and dynamic function
tracing enabled. The compiler command for insn.o included a
patchable-function-entry option before the change and did not include it
afterwards. This checks the object-specific rule, not a running tracer.

 arch/arm64/kernel/Makefile | 1 -
 arch/arm64/lib/Makefile    | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index fc5d1a0c38b3c74c2930b32a86bfaa95798baf49..442f628bf9ce062512eeafeb82c75ee2a2b73b60 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -6,7 +6,6 @@
 CFLAGS_armv8_deprecated.o := -I$(src)
 
 CFLAGS_REMOVE_ftrace.o = $(CC_FLAGS_FTRACE)
-CFLAGS_REMOVE_insn.o = $(CC_FLAGS_FTRACE)
 CFLAGS_REMOVE_return_address.o = $(CC_FLAGS_FTRACE)
 
 # Remove stack protector to avoid triggering unneeded stack canary
diff --git a/arch/arm64/lib/Makefile b/arch/arm64/lib/Makefile
index 38ffd359123cc39f538cba0a718eae7406bbc700..1616be091886d8e30369fca656b97ac550062ab0 100644
--- a/arch/arm64/lib/Makefile
+++ b/arch/arm64/lib/Makefile
@@ -3,6 +3,8 @@
 # KCSAN uses udelay for introducing watchpoint delay; avoid recursion.
 KCSAN_SANITIZE_delay.o := n
 
+CFLAGS_REMOVE_insn.o = $(CC_FLAGS_FTRACE)
+
 lib-y		:= clear_user.o delay.o copy_from_user.o		\
 		   copy_to_user.o copy_page.o				\
 		   csum.o insn.o memchr.o memcpy.o			\

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


