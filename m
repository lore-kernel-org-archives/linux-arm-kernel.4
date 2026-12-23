Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698A7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tZGZ4X3u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC4eojph
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b0FuwrgJSjHLGmKhe12fZuDB5/sFSlh9L3uckeLkin8=; b=tZGZ4X3ubIS0SJShyfoGqHravk
	iEtctx+/IxweBbefxYhKG0o2X8YFhZlG17k55LtrtSGXD2vQJz1jfB5080x+B3TXIvgMz94XaiuTO
	lWCOUmkjW99B2xWRIYaBMKL154cRZ0FHo5Ww00nhb4VKcXD7wA/D0L2kOk2SNNx2fIq2Pgt/svsH5
	GONdv/vhwAcYmqYIgz+mzJmCKeOcwZRRXa+DKVKbMl5y9q4QWActZ9RXN2e0I6uvgLu6iF/HoPsdi
	tLIWlRDVQn/AxdWoffp4J1DIvOxobofSAqHoW+x2HPAZrbrWZgygSTSxHTX/rU3ExvsokAKVClLX+
	oCHL6nFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgObQ-0000000DkBo-3ngl;
	Wed, 23 Dec 2026 15:50:08 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgObM-0000000DkBL-47K7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:50:06 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso14582615e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 07:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798041001; x=1798645801; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0FuwrgJSjHLGmKhe12fZuDB5/sFSlh9L3uckeLkin8=;
        b=UC4eojphHKtQzXqnOCUdSgQLtMi4HX1lnaWfEpe4eVzqJCNf6RBsr4d8knFNRh4A6n
         q2889hLrJ/lniI7QjtpFDEGNrg0pIrXU/DrETJSjZxFUTlFn9lfEWBeVDyYKkpHLEyqL
         dSoH2ApFVjzvwM1zzV+YdAN/WE5Abv94g9JXbQrG12hnt4ttTbt7mDIzaa3/S+Xk1xLi
         i4fWK9jqCRjJt9OYycRcQjgSaZ+nCriTOpmMQoxkz/0XFngCvPLeDYUtagGuLqui/9tD
         eSkyGsp1WP5GFrjyYIkjx9DpJJjZFdCdNjf8f0HAOFQwnmQPDx2c1Z1rrI1IYREmNQyl
         9ThQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041001; x=1798645801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0FuwrgJSjHLGmKhe12fZuDB5/sFSlh9L3uckeLkin8=;
        b=vKoFoKxNdOuYmVnTpO1Rtjj1AGIXpkTLkKDt0Sy3nOES2JJZbUd3r74TM/aKePOeRT
         SbNczwyJ4VPGcuo+QK9YTaBmsygE+FJq6MDoxrK7fSDOHQKO+j9dfJE5aDJ3lJufpi9r
         ++aMpJP8jqNSm3zyOQ5nlFJwTTMcxNjRsEnMfARnt4FgRYLsb+Bi2ufqrsIzJbqzaClF
         DsL6MjN0gUpfaP0ogYVd5Bnqcnm+Ar+aPuhhDkWM1S6+qxT+Y3uAUV6UVn4SKv+AHMyo
         urieXPMZzMBjrsmdnqFBZw6Qz3vJlOs/eV1FZ9k5bucgDsGFlqut12xYAvnRVMj8Fjqt
         a5eg==
X-Gm-Message-State: AB4q+uFEzuF7U7tdQlr/QXbALY/Uj+/Ovkcg0kQabeEC+0Ald5uZyobQ
	cKIt9ysZpSrujX1R2vjYNXFTD+nz3158AelSPA8kX3T6RhPeF/3/RktF
X-Gm-Gg: AZFdTZfZk9L/VVzbmzRq5ME6j/ERS/iPJEriqe8oshr2z8fhJYnxD2edZPjn8GbP5aH
	y11dg7jIhx+6goftqSwpkUakCyer/+J1pMSAf8oIWcExp4HvZZG/Uv/BesKvud/V99h+MuukYsI
	IHERWqhqqY7n2Qv6em0B/4DvhcJbbCZMDfyR5QZN5Uovd60QBoj/aw/XY1r4tyEgriF9zXGy5xw
	GpRazvJlKtrYCCF7R6hUMznbcKiNEmzBJZVOVAbFEXY+utovcH3/qHw/8CtQ+Q1RoFnDUHIu62d
	xBGxWui2GTcw40ItD0/DNiLKpZ/8snTpjNVGrZ/yql9A3/2qB+8GmY4510YHLbuOfKsu9i8fMf/
	J96NvSgyW0IVw9WL4lFd2hAXHXzCdPjivBWpWAgCcU4ydDeWNecr3/EjgS/GNuGB+2v9yK8wVPV
	y3mgnKGSo9UQt3Zr3lB0XCFdVNZLMBP6MTDaYYxvx+ZQrO4M9+KyndUtcypZwH71W3CgdjNwqWg
	H07XAGauHI1naofiZNQPEXGXs4b03b134jiZax8lvf4YkGoH8mjJfJ9RZI8dXvSGy864v/DWyqi
	llTftZu0y75ed7dgjjl6dhLNVB2BTKUteBBAn8NHw7UD2GgQQBMTtZmShMME5aD0j736PjmX+t1
	Ki1Yf0l2sbeMi6fIb7wzbF291Q6+H7MbLW9Q4YHn2x0xbKdfUtKv4A9BHo53yHwRESL3WtoJO03
	sfiltIi5EKAL/eWOOdNMwCYH0uGjEqvuj0TLDbYJMfYzmvxFCrcwAblg/vnxBJHmTK0naK0810P
	5c=
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id 5b1f17b1804b1-4bdcf8a0abbmr108052925e9.13.1798041001297;
        Wed, 23 Dec 2026 07:50:01 -0800 (PST)
Received: from leon-mainpc.tail82c8c6.ts.net (91.141.43.221.wireless.dyn.drei.com. [91.141.43.221])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm27102307f8f.38.2026.12.23.07.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:50:00 -0800 (PST)
From: Leon Pelzmann <brunonick1801@gmail.com>
To: linux@armlinux.org.uk
Cc: linux-arm-kernel@lists.infradead.org,
	Leon Pelzmann <brunonick1801@gmail.com>
Subject: [RFC PATCH] ARM: mm: add runtime W+X check via debugfs
Date: Wed, 23 Dec 2026 16:49:47 +0100
Message-ID: <20261223154947.449448-1-brunonick1801@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_075005_100785_6A7E9AFE 
X-CRM114-Status: GOOD (  22.80  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARM supports checking for writable and executable kernel mappings
at boot, but lacks the check_wx_pages debugfs interface available
on other architectures.

Expose the existing W+X checker through debugfs and return its
result independently of CONFIG_ARM_CHECK_WX.

Follow the locking order of the generic ptdump implementation.
Restrict the runtime check to SMP or LPAE configurations.

Tested using QEMU Cortex-A15 with all four SMP/LPAE combinations,
including concurrent reads with lockdep enabled.

The FAILED result has not been tested. Feedback on the runtime
page-table synchronization would be appreciated.

ChatGPT generated the initial implementation and assisted with
source review, test commands and commit message preparation.
The prompts focused on exposing the existing W+X checker,
synchronization and configuration compatibility.
Runtime tests were performed locally by the submitter.

Link: https://github.com/KSPP/linux/issues/35
Signed-off-by: Leon Pelzmann <brunonick1801@gmail.com>
---
 arch/arm/Kconfig.debug        |  5 +++++
 arch/arm/include/asm/ptdump.h |  2 +-
 arch/arm/mm/dump.c            |  4 +++-
 arch/arm/mm/ptdump_debugfs.c  | 35 +++++++++++++++++++++++++++++++++++
 4 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/arch/arm/Kconfig.debug b/arch/arm/Kconfig.debug
index 6929fe571e44..cfd6f4400e4e 100644
--- a/arch/arm/Kconfig.debug
+++ b/arch/arm/Kconfig.debug
@@ -13,6 +13,11 @@ config ARM_PTDUMP_DEBUGFS
 	  Say Y here if you want to show the kernel pagetable layout in a
 	  debugfs file. This information is only useful for kernel developers
 	  who are working in architecture specific areas of the kernel.
+
+	  On SMP or LPAE kernels, reading check_wx_pages in debugfs also
+	  checks for writable and executable kernel mappings at runtime.
+	  This check is independent of ARM_CHECK_WX.
+	  The runtime check is not available on non-LPAE UP kernels.
 	  It is probably not a good idea to enable this feature in a production
 	  kernel.
 	  If in doubt, say "N"
diff --git a/arch/arm/include/asm/ptdump.h b/arch/arm/include/asm/ptdump.h
index 3c5245220ecf..02f65e768763 100644
--- a/arch/arm/include/asm/ptdump.h
+++ b/arch/arm/include/asm/ptdump.h
@@ -28,7 +28,7 @@ static inline void ptdump_debugfs_register(struct ptdump_info *info,
 					   const char *name) { }
 #endif /* CONFIG_ARM_PTDUMP_DEBUGFS */
 
-void ptdump_check_wx(void);
+bool ptdump_check_wx(void);
 
 #endif /* CONFIG_ARM_PTDUMP_CORE */
 
diff --git a/arch/arm/mm/dump.c b/arch/arm/mm/dump.c
index cd032522d902..7739e060442a 100644
--- a/arch/arm/mm/dump.c
+++ b/arch/arm/mm/dump.c
@@ -450,7 +450,7 @@ static struct ptdump_info kernel_ptdump_info = {
 	.base_addr = 0,
 };
 
-void ptdump_check_wx(void)
+bool ptdump_check_wx(void)
 {
 	struct pg_state st = {
 		.seq = NULL,
@@ -468,6 +468,8 @@ void ptdump_check_wx(void)
 			st.wx_pages);
 	else
 		pr_info("Checked W+X mappings: passed, no W+X pages found\n");
+
+	return st.wx_pages == 0;
 }
 
 static int __init ptdump_init(void)
diff --git a/arch/arm/mm/ptdump_debugfs.c b/arch/arm/mm/ptdump_debugfs.c
index 318de969ae0f..d8ba07b3fd54 100644
--- a/arch/arm/mm/ptdump_debugfs.c
+++ b/arch/arm/mm/ptdump_debugfs.c
@@ -1,5 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/debugfs.h>
+#include <linux/init.h>
+#include <linux/memory_hotplug.h>
+#include <linux/mm.h>
+#include <linux/mmap_lock.h>
 #include <linux/seq_file.h>
 
 #include <asm/ptdump.h>
@@ -17,3 +21,34 @@ void __init ptdump_debugfs_register(struct ptdump_info *info, const char *name)
 {
 	debugfs_create_file(name, 0400, NULL, info, &ptdump_fops);
 }
+
+static int check_wx_show(struct seq_file *m, void *v)
+{
+	bool passed;
+
+	/* Use the lock ordering of the generic ptdump runtime walker. */
+	get_online_mems();
+	mmap_write_lock(&init_mm);
+	passed = ptdump_check_wx();
+	mmap_write_unlock(&init_mm);
+	put_online_mems();
+
+	seq_puts(m, passed ? "SUCCESS\n" : "FAILED\n");
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(check_wx);
+
+static int __init ptdump_check_wx_debugfs_init(void)
+{
+	/*
+	 * On non-LPAE UP kernels, section-based ioremap can free page
+	 * tables without taking the init_mm mmap lock. Do not expose
+	 * the runtime check on those configurations yet.
+	 */
+	if (IS_ENABLED(CONFIG_SMP) || IS_ENABLED(CONFIG_ARM_LPAE))
+		debugfs_create_file("check_wx_pages", 0400, NULL, NULL,
+				    &check_wx_fops);
+
+	return 0;
+}
+device_initcall(ptdump_check_wx_debugfs_init);
-- 
2.56.1


