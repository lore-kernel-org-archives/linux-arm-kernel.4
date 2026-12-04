Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B88606A337
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QzRG+LqP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BE++XMqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=; b=QzRG+LqPPWpOAk
	o/qhyqpycKYToAvXbnFRxV2FnDbGGit3YU4LVNiV7y+yYBZ3ZZIupS1q6PqNMTRNbQ464hUgmwGAf
	jukNz5yY8b/dLv7dE11fnUg7jPsqmn8kr04UQpPFmNnN+PH+8criQeQMmzt+wgTGBKclzRqTsgJaG
	8hs2w+qxfy2EpHOGYrbl6uVb+4+sdNM6FuGz03wLU+uUzT/Bhm/6Gc8RWFQJhUJeNv7QFbBbprzmQ
	wSPLfPjqPBI5IjC/tLkiZ+gTOhs3L/aZ82qzviMPl6pxhsu8VZXcjEN7R8ahzXIw5kU7KPtPJZol5
	utx/hRhQn8+fVPsMsGTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUxO-00000000iLn-1Mar;
	Fri, 04 Dec 2026 15:12:18 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwB-00000000hzG-1M9B
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:11:24 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c525b413cceso181539866b.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397061; x=1797001861; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
        b=BE++XMqRQCKuo3eSf8DtOinkN947DSt5kF5BSHBgDWyvFjMAr7MBg/INUmkR0B0xlx
         7IeGrkPTr2fyi37ru43RBE1PSP7zEmw7OYQMgyNwi8WLFiU46prfcDZHgzUsbpVYrzhq
         H48HDn4nmgkx3mlRRGxcVu6z+pe7EeBDYjXsUmCdxDbqtJRIXtop+r5MMsqhH5QYbtML
         A2SLJCNV65VO0GLuUuSmCKLgOWEA2C3IUt5FLemLO4vfsFDff19fGp3dZHaCqLm34NKk
         21Vl+kfkNHBnU4MSKAFaeoAAoe2Yb2UzAqrs9d6RrgnGkbE31oGOx4CmlsGr0BRIGWPH
         gWAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397061; x=1797001861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HKIR1++fRLrJZHqFTPZoiBJ4/l87mN22/zh+wSycaQ=;
        b=iaanH9FLyesykfOlx5G9FA5tPVmyqpwqFKUqXcxlhxX2GgGH6fYxAy9+oKQ4Xzjasw
         gRgy0bMUV45lbN1Rro9HK2Xn7MDNM3k6Orop/jCF/0BEsyoLGZhUQSEtbEwjHm59aMIs
         A++a3sASzy2Al5lng69DFuWE0RJ9w83FTrvRT9tpEevzxop3G2THgDafq0VZX8IjRqzm
         xsKjxyNVKgXn8ba1IhBzW/YSzNR+lJC3bHlFnB/iDoc0VDZ3boezRboo3it6jPx9yFRc
         +mH7Z+QB4/3hVfZKDlrk8HF2YKBFLhaNm1JF+GzrYNyHnKHfHyhJsPENi87pHYB7mKVV
         ChWw==
X-Gm-Message-State: APuU4Z/POY+akO9WcngvIuzoAaidhud+fA2WWjOk1DjB/qlzayjoQHKR
	JUrpq9y+McDg3pdYcUh32E5byj/sGc0kpQ37n5DaktuCPVW9jJCbQl+jRTPYhUUL
X-Gm-Gg: AZFdTZcMUi4l4bvmQ2wQIJbfyeteDVzoKwNsctX8JhiA+8Ht42QGCGOea51wEFrllTl
	RT1rsrUlNtoeCTV5pkXofMN/OoZZGMesxUXSQ+537saaIGi+WPq6/Tgv8KPigCQiZALhOGOKnGg
	oIjWtqOYoB9bhK/j/YmcWKV8MKLk0dd/mB6JcdPEGex9O5MezrQTn1Wb09by3XDiUtMMuNeBQqa
	Q7htBiKlaERYYkPdXUHaKm5l9U/k4esy8NK2Ta83/oKTAFAdmtG1tH60zr704MpGxxBwTMFWji9
	dZSLa716NMPcDj/HgAA/n76yYkgkOQ9YUE807VD32j+p7MOLw8Zt2hSnDZVN99NOaNTffdJ9j+d
	J1RZbSA2FUBWpg7WqGaZoG9NckCheIDmaMoafLGWQOFV6F9nM5j3pwtQPJAHGlgQ3fB3cI5mAvX
	LxsLF5UsXMXRLcOo9IfQt+Udfze24WeFz5X/7E/fgV1qqwgT72v2PO5nts+utvtR6VeSiuEfEDh
	EpaaNpeuXyti8gacpYGBPnxMa0jtp38+6dUo5zHIpbXYULmpTuCeogKkc6PAHPguvhsKF7EyIoF
	znXzAJoc9nxda8ioE++S4eLWRXL6
X-Received: by 2002:a17:907:60c9:b0:c50:62ca:6f7 with SMTP id a640c23a62f3a-c5262571017mr151997466b.25.1796397060927;
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa20cfsm961640a12.13.2026.12.04.07.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
Date: Fri,  4 Dec 2026 16:10:48 +0100
Message-ID: <20261204151052.393800-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_071118_370396_CAC49FD9 
X-CRM114-Status: GOOD (  20.18  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CFE without secure firmware does not provide PSCI. It keeps the
secondary cores in WFI and on wakeup they jump to the address in the
GPIO GeneralPurpose register (0xff800568).

All cores wake up together, so use a holding pen like mach-versatile.

Tested on BCM6755 (ASUS RT-AX56U).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/mach-bcm/Makefile         |  1 +
 arch/arm/mach-bcm/headsmp-bcmbca.S | 36 ++++++++++++++
 arch/arm/mach-bcm/platsmp-bcmbca.c | 79 ++++++++++++++++++++++++++++++
 3 files changed, 116 insertions(+)
 create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
 create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c

diff --git a/arch/arm/mach-bcm/Makefile b/arch/arm/mach-bcm/Makefile
index 6baedf4c6..d13011a8d 100644
--- a/arch/arm/mach-bcm/Makefile
+++ b/arch/arm/mach-bcm/Makefile
@@ -60,4 +60,5 @@ endif
 ifeq ($(CONFIG_ARCH_BCMBCA),y)
 obj-$(CONFIG_DEBUG_BCMBCA)	+= board_bcmbca.o
 obj-$(CONFIG_SMP)		+= bcm63xx_smp.o bcm63xx_pmb.o
+obj-$(CONFIG_ARCH_BCMBCA_CORTEXA7)	+= platsmp-bcmbca.o headsmp-bcmbca.o
 endif
diff --git a/arch/arm/mach-bcm/headsmp-bcmbca.S b/arch/arm/mach-bcm/headsmp-bcmbca.S
new file mode 100644
index 000000000..9e7d462e8
--- /dev/null
+++ b/arch/arm/mach-bcm/headsmp-bcmbca.S
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ *  Copyright (c) 2003 ARM Limited (holding pen from mach-versatile)
+ *  All Rights Reserved
+ */
+#include <linux/linkage.h>
+#include <linux/init.h>
+#include <asm/assembler.h>
+
+/*
+ * Entry point for secondary CPUs on BCMBCA (CFE, no PSCI).
+ * This provides a "holding pen" into which all secondary cores are held
+ * until we're ready for them to initialise.
+ */
+ENTRY(bca_secondary_startup)
+ ARM_BE8(setend	be)
+	mrc	p15, 0, r0, c0, c0, 5
+	bic	r0, #0xff000000
+	adr	r4, 1f
+	ldmia	r4, {r5, r6}
+	sub	r4, r4, r5
+	add	r6, r6, r4
+pen:	ldr	r7, [r6]
+	cmp	r7, r0
+	bne	pen
+
+	/*
+	 * we've been released from the holding pen: secondary_stack
+	 * should now contain the SVC stack for this core
+	 */
+	b	secondary_startup
+
+	.align
+1:	.long	.
+	.long	bca_cpu_release
+ENDPROC(bca_secondary_startup)
diff --git a/arch/arm/mach-bcm/platsmp-bcmbca.c b/arch/arm/mach-bcm/platsmp-bcmbca.c
new file mode 100644
index 000000000..e888a2a37
--- /dev/null
+++ b/arch/arm/mach-bcm/platsmp-bcmbca.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SMP for BCMBCA Cortex-A7 SoCs booted by CFE without PSCI.
+ *
+ * CFE keeps the secondary cores in WFI. On wakeup all of them jump to the
+ * address in GPIO GeneralPurpose register, so we hold them in a pen.
+ */
+
+#include <linux/cacheflush.h>
+#include <linux/delay.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/jiffies.h>
+#include <linux/smp.h>
+
+#include <asm/smp_plat.h>
+
+#define BCA_SMP_BOOT_ADDR	0xff800568	/* GPIO->GeneralPurpose */
+
+asmlinkage void bca_secondary_startup(void);
+int bca_cpu_release = -1;
+static DEFINE_RAW_SPINLOCK(bca_lock);
+
+/* pen runs with caches off */
+static void bca_write_cpu_release(int val)
+{
+	WRITE_ONCE(bca_cpu_release, val);
+	smp_wmb();	/* before cache clean */
+	sync_cache_w(&bca_cpu_release);
+}
+
+static void bca_secondary_init(unsigned int cpu)
+{
+	bca_write_cpu_release(-1);
+
+	raw_spin_lock(&bca_lock);
+	raw_spin_unlock(&bca_lock);
+}
+
+static int bca_boot_secondary(unsigned int cpu, struct task_struct *idle)
+{
+	unsigned long timeout;
+	int released;
+
+	raw_spin_lock(&bca_lock);
+
+	bca_write_cpu_release(cpu_logical_map(cpu));
+	arch_send_wakeup_ipi_mask(cpumask_of(cpu));
+
+	timeout = jiffies + HZ;
+	do {
+		smp_rmb();	/* pairs with bca_write_cpu_release() */
+		released = READ_ONCE(bca_cpu_release) == -1;
+		if (released)
+			break;
+		udelay(10);
+	} while (time_before(jiffies, timeout));
+
+	raw_spin_unlock(&bca_lock);
+
+	return released ? 0 : -ETIMEDOUT;
+}
+
+static void __init bca_smp_prepare_cpus(unsigned int max_cpus)
+{
+	void __iomem *reg = ioremap(BCA_SMP_BOOT_ADDR, 4);
+
+	if (WARN_ON(!reg))
+		return;
+	writel(__pa_symbol(bca_secondary_startup), reg);
+	iounmap(reg);
+}
+
+static const struct smp_operations bca_smp_ops __initconst = {
+	.smp_prepare_cpus	= bca_smp_prepare_cpus,
+	.smp_secondary_init	= bca_secondary_init,
+	.smp_boot_secondary	= bca_boot_secondary,
+};
+CPU_METHOD_OF_DECLARE(bca_smp, "brcm,bca-smp", &bca_smp_ops);
-- 
2.56.1


