Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D98A606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DsvvGvDb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Nl1DO/lx;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=n154SG4g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mjZ0ILJQDUB7/WbnVlwsuVvez94YmOPiIieAqVG81C8=; b=DsvvGvDbqG6YDZ
	mGdptiyV04WE3lKs+fI3neuj8qTvj3EiMEvEMP2MbNK/SMvspLuKAqNubEPwfwXbwF1aN0IYAEI+O
	Zb5LdbirjbYM+lNCk0+K3k7EOvRUVeTETtDwosynATlQwOS0kvf8o5rmKAx6Sp8k7TsQK9q3uyONy
	T7KHN7fGxbQWl2VGEiunfa+6I+QsDmDssUCtMOMSqr7f7bBlN1iL2mEcTU9J1g8bJCV5JvOunqUN+
	pQEsVNA1Mp4rY5dew280yghX+Qt2ZDHMRXnXT94wsNxlDgilXFd96jKjQuLKkzPs9QSOaA/O2SwyU
	sfsHYnMXSOkw3vcNb1Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0vO-0000000A9Dj-0yqM;
	Tue, 08 Dec 2026 19:32:30 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0v9-0000000A94R-1RPP
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 19:32:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=mjZ0ILJQDUB7/WbnVlwsuVvez94YmOPiIieAqVG81C8=; b=Nl1DO/lxy1DA98XRBVsPJvR/x2
	NEqC13dfC04rd9AzrlyVNOgRtTxIFN4SOuP/fsDNW2LZXbTtpHiTUb1OIoiJ3bP2RySFwnMZZtQfg
	VSFYWaHi1w4KCUrKd6i+Le/GBdK6n172pKCzbCbHRuTJymLpz9fl8POO+6K9OK8xucdtNSgYFKuQM
	hQBMG2XVdT65lSt4i6sqnmJiwD3LwNWmv68bs3alm4a1v4U0tCZwlK2uA2yWGe0RqJux0DAmj3/aM
	yEu7aV+ugbdCgP7t426BnTQoujsRjrDNgy6eqyrvNhQuH60pZVcpbsUq5S+mtWYaBpqzdnPSP1O+Y
	O+7nlqhg==;
Received: from fanzine2.igalia.com ([213.97.179.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0v6-000000007x2-1kWA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:32:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=mjZ0ILJQDUB7/WbnVlwsuVvez94YmOPiIieAqVG81C8=; t=1796758332; x=2112118332; 
	b=n154SG4g5iNGPKrMv4yRRvtQkMCdqHGa1CE61XirfF9PeCkgiJVTxQVe+ENXMTeYbsuOjVcFxYE
	MW2Mj1ZzCwfao+swc4ZxL+U2XGdEaMe0zQgi+UNySAppJonAZHn64nCGhaCaV47C7lj3vE1owcVR0
	5xdtOrRP6INxMU9w2UW86B9dmLOJOtkngy2VjMGckNa4yLGgEGrF0N7Jh3n4olk/JZ4XXZ6+qKMzs
	K+9AqpCXcDl/uny5Kr2k0mfX5h3ktJXtydLk9e4g2VYYvCjNCBYYeKlN+LPfqRQPif/mChnxAwTzz
	ORrlfjQrOwAcfwyJJoapD6m//ZVDfTCKTeZA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0v0-00000003cRA-2Uk7;
	Tue, 08 Dec 2026 20:32:06 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:34 -0300
Subject: [PATCH v11 10/16] alpha: Define entry point for
 set_mempolicy_home_node syscall
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-tonyk-syscall_table-v11-10-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
To: Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmanon <arnd@arndb.de>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 linux-alpha@vger.kernel.org, linux-s390@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 linux-mips@vger.kernel.org, sparclinux@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Magnus Lindholm <linmag7@gmail.com>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_193212_679071_DACCFCBD 
X-CRM114-Status: GOOD (  10.86  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of explicitly defining set_mempolicy_home_node as sys_ni_sycall in
the syscall table, define it as the real syscall entry point,
sys_set_mempolicy_home_node. As per commit fdb7d9b7acd0 ("alpha: remove
DISCONTIGMEM and NUMA"), alpha doesn't have NUMA support, so none of the
mempolicy sycalls will ever be compiled for alpha, resulting in the
COND_SYSCALL() fallback being used to result in the sys_ni_syscall.

There's no function change here, but this step helps to unify the syscall
tables and create a common table to rule them all.

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 arch/alpha/kernel/syscalls/syscall.tbl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/kernel/syscalls/syscall.tbl b/arch/alpha/kernel/syscalls/syscall.tbl
index f804988f90d6..d57c423026c3 100644
--- a/arch/alpha/kernel/syscalls/syscall.tbl
+++ b/arch/alpha/kernel/syscalls/syscall.tbl
@@ -489,7 +489,7 @@
 # 557 reserved for memfd_secret
 558	common	process_mrelease		sys_process_mrelease
 559	common  futex_waitv                     sys_futex_waitv
-560	common	set_mempolicy_home_node		sys_ni_syscall
+560	common	set_mempolicy_home_node		sys_set_mempolicy_home_node
 561	common	cachestat			sys_cachestat
 562	common	fchmodat2			sys_fchmodat2
 563	common	map_shadow_stack		sys_map_shadow_stack

-- 
2.56.1


