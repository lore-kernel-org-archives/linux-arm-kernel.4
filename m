Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63425606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yeJQFQWL;
	dkim=pass (2048-bit key) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=KK9e2x/q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qvyYTtolG2QTcr8zzig2l5WSdGV83vYXY63yheHQfT4=; b=yeJQFQWLKQQGU9Ek9QwV9L1lIU
	s2hxGzGtNW7LK+WLL5Gr6i6CZXy4oYPkDShrVBa5xxtyvYrZrr4KUfHFY5vpGm7IDYgKh5NSsxhQI
	mk2G7esrkIVyuzStJ/SfEl3Z4xuokof7gYBoDayrEO15rM1NVsaOqy8R8tOy/4Z/3yegIsNTbqUrs
	FytodDsnm4DMaRCbusCT1HlTKpqqs0pm/Na5el0pGKUPhupsL5ds74WR08QdtrVxqvDlj1twZ36hY
	CzmknbutnHuWl3aUZQIfT+9bkwdhnBTxW7Agl7MSTe7V2fjEa12mPJBoLLQNTuZa4D6MWByAhkeMq
	wOXqNUMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCSd-0000000H3uI-0M4W;
	Thu, 17 Dec 2026 14:27:59 +0000
Received: from zulu.geekplace.eu ([5.45.100.158])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCSY-0000000H3sF-3bNZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:27:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1797517665;
	bh=qvyYTtolG2QTcr8zzig2l5WSdGV83vYXY63yheHQfT4=;
	h=From:Date:Subject:To:Cc:From;
	b=KK9e2x/qe3fp1QG/Iyc5J+FFaygdXkZtYaRVEYaP2+X3Tk3/R6Vc6I9+UBG8QgW1s
	 RdfCseq1sYQmZ6TiLpgU8f2RY849c3zN4p4RNdyw+tAYxCXBucQkJwreW8gHYt4SbA
	 0r1al06QkdT8mcs/wZbk9L7SQdBx3loSlnQCS3hzVwUtDKEZsfzIhPViCp32f3Rom+
	 Lzv3oC5EjvEkTqtqohrH06+kF0E6ufHKaZSq1vZIU9RIVZKRqJ2js7/xY8FsosNIkC
	 nQfP/k9ukN07LHbuvQwGbVTG3dFwiHI+1UU/Ftpfgkz8afa78m/gsV0VBd1jXTmP3U
	 HV3jiMSgzS4NQ==
Received: from neo-pc.sch (unknown [IPv6:2001:4090:a245:86a3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id A4FEB4A002E;
	Thu, 17 Dec 2026 15:27:45 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 17 Dec 2026 15:27:34 +0100
Subject: [PATCH] ARM: module: Use generic cmp_int() instead of custom
 cmp_3way()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm-cmp-int-v1-1-866d3d138019@geekplace.eu>
X-B4-Tracking: v=1; b=H4sIAFbxI2sC/yXMTQ5AMBBA4avIrE1iKvF3FbGoGoxESYtIxN0Vy
 2/x3gWenbCHKrrA8SFeFhtAcQRm1HZglC4YVKIyUpSjdjOaeUWxG5ZlmikqWs6ph1Csjns5v1v
 d/PZ7O7HZ3gXc9wMCXF0KbwAAAA==
X-Change-ID: 20261217-arm-cmp-int-9936218be71f
To: Russell King <linux@armlinux.org.uk>
Cc: Paul Walmsley <pjw@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1868; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=hD+Ifng+JncaUtU1HAsfdAXuIExH8QGCdZN4JyUxFbM=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNnKHxMlREIzdNTFV1o0VH3nmvOhT3FmcfeR/8kqP/RWR
 vGuFbnSybiehYGRi2GmmCLL9FLW+VaKdx5mP/m9DmYQKxPIFGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUks
 szc1NDUwt3YwdjQxdnF0NzZxcTdycHF2NjIwtHc1dLdxMLUyNDEyNGLg4BWCuebWI/X/2z4Z7ZQ
 ezuwym/JytcclgQ9qkFce7XM/H3kmse/2MZffW8iMBCT/k5s1+x7brIH/9O/fVSVMlrr5j1y3Yc
 C8r3S7v7He9WTMt0pYG3WppehihFRP0tP8yz+nsx1c+/q7c4nqbl4VdWt/GNrTGt+naqw0Lv0nu
 +8Z+tWW/lrDXnr9xR2fubLyz5Ywv85Hdh9Z6cV5zllh1zG99vJqlSOc+6/1HFbwOCxYHb+GfKVR
 f6Jj2KdxdY80Ng7KuunOd/ecYd9cWR4v2cuWeadjZMdtIQed2S0Rvkfeq6apX7X8Lpx77z8iucu
 LaxK0XQo9t/qN16s3i+QGvp+vLmNpF6O2413/lXapbZjXTi2veTx0B
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062755_367313_1548262A 
X-CRM114-Status: GOOD (  10.18  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The module-plts.c file defines a custom cmp_3way() macro to perform
3-way comparisons during relocation sorting.

Instead of maintaining our own implementation, use the generic
cmp_int() macro provided by the already included <linux/sort.h>. This
removes redundant code and relies on standard kernel interfaces.

This is similar to commit 3e17a4b443bb ("riscv: module: Use generic
cmp_int() instead of custom cmp_3way()").

Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
This follows up on Paul's request when applying the equivalent riscv
change [1]. LoongArch was already converted in commit 4b5b0b79d1f8
("LoongArch: Use generic cmp_int() instead of custom cmp_3way()").

[1] https://lore.kernel.org/all/f0796b8a-ffc5-234e-bb9e-79e8deedf908@kernel.org/
---
 arch/arm/kernel/module-plts.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm/kernel/module-plts.c b/arch/arm/kernel/module-plts.c
index b5338fe59706..b15b29a5db42 100644
--- a/arch/arm/kernel/module-plts.c
+++ b/arch/arm/kernel/module-plts.c
@@ -94,17 +94,15 @@ u32 get_module_plt(struct module *mod, unsigned long loc, Elf32_Addr val)
 	return (u32)&plt->ldr[idx];
 }
 
-#define cmp_3way(a,b)	((a) < (b) ? -1 : (a) > (b))
-
 static int cmp_rel(const void *a, const void *b)
 {
 	const Elf32_Rel *x = a, *y = b;
 	int i;
 
 	/* sort by type and symbol index */
-	i = cmp_3way(ELF32_R_TYPE(x->r_info), ELF32_R_TYPE(y->r_info));
+	i = cmp_int(ELF32_R_TYPE(x->r_info), ELF32_R_TYPE(y->r_info));
 	if (i == 0)
-		i = cmp_3way(ELF32_R_SYM(x->r_info), ELF32_R_SYM(y->r_info));
+		i = cmp_int(ELF32_R_SYM(x->r_info), ELF32_R_SYM(y->r_info));
 	return i;
 }
 

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-arm-cmp-int-9936218be71f

Best regards,
--  
Florian Schmaus <flo@geekplace.eu>


