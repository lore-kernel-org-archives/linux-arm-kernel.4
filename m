Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF654606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 03:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DALBtKGz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1+wTzyh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9x5FEgsGxkAJMGJoQlOIeKvc4Bac/2ftfhmk0Uxyj88=; b=DALBtKGz6lds0hENSMlEy7egFp
	HSxkG32hjweaHXjZAc1PtTAhWbXYKBeNteF1/wS+kONKKEBxb0Du54HjSb8rLPOs3N44gh8Ym0bIA
	ffHDt9Z4RrzkwS1X7NdPWaqDtYkBsQnwp55wYqbnGAdxlSPbtYmt6sD3dfoPZ5rn11z/uw8R/RFUq
	Nr1DFZYtOaoISeejuvNIs2emh+7k5RiuwG6RZKHG+QZpWSM98aPkAntkWt/jNEC0VxMD1Pg4By2Kg
	j0IMm+fEAJXGn5u942ALBVnpimcjNmf1hR2qnwM09RNgjXPTGGc+IzFctg+/uf0amAJRmkSj6tPAQ
	24NC/7AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJSb-00000009YSG-2UFm;
	Tue, 15 Dec 2026 03:44:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJSa-00000009YS3-366v
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 03:44:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D26786140F;
	Tue, 15 Dec 2026 03:44:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797306255;
	b=iq5YBKhDAY6gzIYDIf92h8GgBu+VHfeDBGHsn4yrsU4QnH/hz8M8KwVnnnCKWXv6/IgH
	 52kSt9Qnb907kJ2y9dHCNmxOXEXZNXRr6j/Hg7xTBTMYxDXcWw/JVQzH2laVZqP/sk6cr
	 V7XiwSdHQwN2cXTXKB+tMyI4watWYiBH5gIHrluYSe5Hf2YQQdVSra4ZptjdQOl3ExX5z
	 BAfHlY4FlUQyV83x2usGXdI5GFpmKPufvIayVRvpH6NspfQyulRACpK7fnlPtjyKbthpj
	 Ksscei6YWCCijJqEB9rCdkTXrlxwmXPfAAjOsH4fTEtl4ytaG4n+P0pWcRDBCcoyCIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797306255;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9x5FEgsGxkAJMGJoQlOIeKvc4Bac/2ftfhmk0Uxyj88=;
	b=BRLUALuYOP+Gg7u1hjbrgGou6OJA+try5AmQs67HxzWvTn/E/pEBR6KUenpA5Z3g/+Mc
	 pVUzcM6vqHNF7KZsrYUAGzoPFGB0mIvISd0L5VrcqLc1nauXbuEuxiJ6lDNoIJyUIJx3C
	 7M0FPweZrIXB34u2SB1RPqXLCft+5vDc2Do7picA/p3yKGsfuYgiwEM5tv/glNtl0NB+/
	 iBmzh7BEAFeRQhBcd5lcdaVuc4S3gE3EUbZBDLSRTP70cCaxmq8N7P6lqOqO+FGjH0Gvq
	 QbbmDNwZzQIoKt/qKlmWjkYl1BfNRVa2QFN5XwqE+woSdccXLV+8UmLsP5Se10gSKLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 176E41F01567;
	Tue, 15 Dec 2026 03:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306255;
	bh=9x5FEgsGxkAJMGJoQlOIeKvc4Bac/2ftfhmk0Uxyj88=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k1+wTzyhD5gahHr05o+lWoufKHsw26brtD61rFiNMnZFE+pM5k72w/M2F0T3rnffp
	 jFCMFmGN6iLfn5uTSauVPVPKHZtyDglXtY2KpjE63CMeme21qV0AXWH1iacrwZg/kf
	 0TbITYNLvI0jNWUC8lvou3AS0RbEsgdKvCpZnxTgmM3SkwnNPfg5zEFMZ22KXOrhSh
	 zGK4JH62i5C/cX6tOTnWQMH70BE/eOmCUrtb+v9Cg6Vq9ckIbFyxnMi3kowpKRO8o1
	 cm6BtOykMjkBAjkDRgI2KRLuAS2sj2O+60KgOgMi7GcBk7KZ5SPusiB9Heh/AnIFhW
	 mGrTmlA03plvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68FAA53F51;
	Tue, 15 Dec 2026 03:44:14 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Mon, 14 Dec 2026 19:44:09 -0800
Subject: [PATCH] arm64: traps: release die_lock before oops_exit()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-die_locks-v1-1-c73dc4f83c0c@tesla.com>
X-B4-Tracking: v=1; b=H4sIAIi3IGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3ZTM1Pic/OTsYt1UI0tLQ0PDlGSDRBMloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loAnlVi6W0AAAA=
X-Change-ID: 20261130-die_locks-e299111dc0a4
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Qiao Zhou <qiaozhou@asrmicro.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 Charlie Jenkins <charjenkins@tesla.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797306254; l=1791;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=bC+w0ogkdz6HQMzuSAk/iDwJgR/VINeo84MBV7RfJe4=;
 b=2YHRIxAgfh8PpBzYoI/QyA3Uk2y7X0X8kgfaQNvH6TBNPOHMXeN8vZDg3Guy3VtJX3cSt/5GO
 sXiJBBIwp75ADugiZoggm02XENBnjpNk4d2k1YbhXP6+izhLAD2RjBO
X-Developer-Key: i=charjenkins@tesla.com; a=ed25519;
 pk=UcHY2MxMlGrG4OWEpbHAPZ2iB7xhVAktL8U7+7y1MhU=
X-Endpoint-Received: by B4 Relay for charjenkins@tesla.com/20261111 with
 auth_id=1484
X-Original-From: Charlie Jenkins <charjenkins@tesla.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: charjenkins@tesla.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Charlie Jenkins <charjenkins@tesla.com>

die_lock serializes oops reporting so that concurrent oopses on
different CPUs do not interleave their __die() output. Commit
6f44a0bacb79 ("arm64: traps: disable irq in die()") extended the locked,
IRQs-off region to cover the panic() calls, which also moved oops_exit()
under die_lock.

oops_exit() runs the kmsg dumpers. If one of them takes a synchronous
exception, die() is re-entered on the same CPU and deadlocks on the
die_lock it already holds, with IRQs disabled. The original oops is
never dumped in this case.

Nothing in oops_exit() needs die_lock.

Drop die_lock after add_taint() and before oops_exit(), but keep IRQs
disabled until the end of die() so that panic() is still called with
IRQs off.

Fixes: 6f44a0bacb79 ("arm64: traps: disable irq in die()")
Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
---
 arch/arm64/kernel/traps.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
index d6391ab20db38..409c99331e9c0 100644
--- a/arch/arm64/kernel/traps.c
+++ b/arch/arm64/kernel/traps.c
@@ -221,6 +221,7 @@ void die(const char *str, struct pt_regs *regs, long err)
 
 	bust_spinlocks(0);
 	add_taint(TAINT_DIE, LOCKDEP_NOW_UNRELIABLE);
+	raw_spin_unlock(&die_lock);
 	oops_exit();
 
 	if (in_interrupt())
@@ -228,7 +229,7 @@ void die(const char *str, struct pt_regs *regs, long err)
 	if (panic_on_oops)
 		panic("%s: Fatal exception", str);
 
-	raw_spin_unlock_irqrestore(&die_lock, flags);
+	local_irq_restore(flags);
 
 	if (ret != NOTIFY_STOP)
 		make_task_dead(SIGSEGV);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-die_locks-e299111dc0a4

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>



