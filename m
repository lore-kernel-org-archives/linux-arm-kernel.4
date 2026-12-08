Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36369606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W2/N/QsK;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m+iLWOhI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uXsvoAcY4yldEfIHpOfdEXXAjKbPeOsBpouwhMIZMKk=; b=W2/N/QsKmPbm5zVwTR55Q8KM/4
	7WG378jrebTvprGUS42FgdfdQrwjFeaF6ThP0pNr/pT7cuFpU0fhrpe58iWmgvxQEmGX/+JCN1Exr
	hVCev9Ih2wPMNQ7XGx4HrgoMpAnR8/ll+Wvs0zqV8Qx2WE65U6J/3f5fyPyiqNU6+tvzuAfCu+AoB
	lpTvoNH/FpUX4IMyBwqdTJvWyJqrU7frwR1MxhXo9hh1xs6k/CMk2UP+ZZr9Cjwx1FticTTLEZKyH
	n34GG4kxcFubiLUMzaUDQW2fP6LRuo3kb86u7m+WnHl4knP9JTlUPTR2PQnP9AAgis+fVcJb6FTCI
	0Q75vakw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz2K-00000009pPy-2k1u;
	Tue, 08 Dec 2026 17:31:32 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz2E-00000009pM5-17Nq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:31:29 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8dfe501002eso49777b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796751084; x=1797355884; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXsvoAcY4yldEfIHpOfdEXXAjKbPeOsBpouwhMIZMKk=;
        b=m+iLWOhIjX4Hk2AZqh7YyaReL7Als7Gu0m+2JabvNbYhSRUufRmX5hs1JtX86wIWJo
         j9n39UrfXofHKLY+/0ZSZvIg6a8dW2euw/7xogsOo6uw9Ry2azqRfc9VKniztXtsIyRS
         5U5HEJ8+9FooRIk17NBzXF0G34UT0hatYohJYUGvvUNIxyC55jQlO53bF3HF2ZEhi0TC
         V4wMix7fAfoj5Q6ePNjkDl0fVfQKwaQrALZKCwYpdtXaQl9ABeyq6NY9PLkT0G8EHg9/
         TRUhQdQHvT8ei/7Ejw1Is+qTxZz2tAx3aAAev9pIkbvZ0czMFmkXKKIc+fYYBae5zshF
         74tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751084; x=1797355884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXsvoAcY4yldEfIHpOfdEXXAjKbPeOsBpouwhMIZMKk=;
        b=0HYa/0ucqX4vpjIvxMx/AdTUgWEIRcCGkn3M3ANevbKxI+5T8G1s3xub8KubSrGi5S
         HOO1dXKnx7kVsmbxbKb/3VJBs4EbxVnLh/hIVkS/wq8jE2bFrVr5LE04e3GbmRdikSBg
         7puNms02YX8QOZz1a4L79ihJoVH8V27ebBiHDsZMUzHbIixt60jL2mLmix119hnCfxox
         J3tJaReUmOGWYYNxINgRSDyy7WbsI67Mgp0Rh0YVaOJ2Halps0/p+5kYBApGNnaRkzJe
         xrZ9ag/+pHR5XFAsLhfS50Ca/NjX+YjVGhmJn+pKEUbS0/odC9ysNUOSzw9HC3iwzbup
         y8ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFDDsd67o/Bbx1ZrGm6fxBUhbNNKLQg7NoowZ/uj+WdDo/vWyFj2ObFRou0duAgZgQv01UukPXEGDo7rbgm4tsO@lists.infradead.org
X-Gm-Message-State: AB4q+uEZMeQGSqINHsz6jt6aZqc+gdCUDqkSW9SLWZ+Qo4mvZP0PYC1/
	/HIbMZOtZVwqu5uGm6b6iuVFPPU9umaZrXJiT3hkC6g1prZefrLTSIh7G6PrGSB0rnw=
X-Gm-Gg: AZFdTZcHCkqhmpmI44EOqI0fSpFvKx5QoXdVANF4CMXbODi5V2ISSdkHGkrNydhETOO
	1pVDNCFRZBBnhJGAimSWXGkAdT/iuOgCFiuUN95QLA3/dx0lUfuZcNkiizh3dVZ8QoD8iFwe7Un
	twUR8hzKqIb9Iwc/vJ82DZR2hXlkL12o3buGdOsk4aJY4i+yQOsVmkn5vYlfERuOXnlJBpBqa0w
	KLgOR1uihcuwcdHWYWiUV8WvS2SvDVWsYCH08+IRlgwWBOQyhh8aWvairov65Kc9XHZxYL2cvZd
	nRMmypRj9p0+zYXiNKijW3kU5rRH1MT9ea460CqqXfBaUOVa3Ugke9tjqWZSWEL1rQ4uw517gKe
	OR4E3XNpOC4gln0pnCm//ghq3DiGkC7MmHsjEJ9LiuEQkoaM8g0nyytdSJAWeBBVpEzgtjSyY1l
	hoNJI3HlUXQwrmp3thL9sv6MczWOAtagfuKVFXddwPv0iExZxSz9kl9pUrpbIN7syWu49YTCFM6
	+4PEnhaOUnFUg6i8odsAp8W02NKlgVouaddEl9x7QdZiqQJtVDu6aW9PMCSdK78mPkn41QR6X6E
	zawcbNyOtcwrpW9MXXUoCIye3JgYO9BJAfM7a0d9npCyVGGd8h0t4oysAibzq/4Jm1uIbJDnjHd
	MmSL3am87zXkJfg==
X-Received: by 2002:a17:90b:4fc5:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b86f17bb27mr406411a91.3.1796751083879;
        Tue, 08 Dec 2026 09:31:23 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbd4009sm5530546a91.0.2026.12.08.09.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:31:23 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] ARM: npcm: Add CPU hotplug callbacks for kexec support
Date: Tue,  8 Dec 2026 17:31:21 +0000
Message-ID: <20261208173121.3432396-1-william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_093126_545043_2A2ECBBF 
X-CRM114-Status: GOOD (  30.87  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kexec_load() fails with -EINVAL on NPCM7xx because the platform does not
provide the CPU hotplug callbacks that machine_kexec_prepare() requires
on SMP systems. Even crash dumps (kexec -p for kdump) go through
machine_kexec_prepare(), and a normal reboot loses the crashed kernel's
memory state instead of letting a crash kernel save a vmcore. Add the
CPU hotplug callbacks so kdump and kexec work on NPCM7xx.

The NPCM7xx cannot reset or power down a single core, so hand an offlined
core back to the boot ROM instead of leaving it in a WFI loop in kernel
text. The dying core switches to a static stack, takes the identity
mapping, disables caches and branch prediction, flushes L1, leaves
coherency, turns the MMU off and jumps to the reset vector in the ROM.
The ROM then parks it as it does after a real reset, overwriting SCRPAD
and waiting in WFE for npcm7xx_smp_boot_secondary(). The core can
therefore be brought back online, and it no longer executes from RAM that
a kexec'd kernel is free to overwrite.

cpu_kill() waits for the ROM to overwrite the kernel entry point left in
SCRPAD before reporting the core dead.

Map the GCR once in smp_prepare_cpus() since it is now also needed after
init.

Tested on an NPCM730 board running Linux 7.3.6:
- CPU1 offline/online: 20 cycles before kexec and 50 cycles after kexec
  with 0 failures (SCRPAD transitioned to the boot ROM parking address
  0xffff0218 on each offline).
- SMP kexec: kexec -l / kexec -e into the same 7.3.6 kernel booted with
  both CPUs online and passed 50 subsequent CPU1 offline/online cycles.
- kdump: kexec -p followed by a sysrq panic booted the crash kernel and
  captured a vmcore cleanly.

Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v4:
- Document the kdump motivation and NPCM730 test results in the commit message.
- Pick up Tomer's Reviewed-by.
- Link to v3: https://lore.kernel.org/r/20261128095254.358131-1-william@wkennington.com

Changes in v3:
- Park offlined secondary cores back in the boot ROM reset vector instead of a
  WFI loop in kernel text so cores can be re-onlined and do not execute from
  RAM across kexec.
- Poll GCR SCRPAD in cpu_kill() until the ROM overwrites the kernel entry
  point, and map GCR once in smp_prepare_cpus().
- Drop Tomer's Reviewed-by due to the implementation rewrite.
- Link to v2: https://lore.kernel.org/r/20231102101009.15104-1-william@wkennington.com

Changes in v2:
- Fix NPCM7xx/NPCN8xx typo in the commit message.

 arch/arm/mach-npcm/headsmp.S |  38 ++++++++++++
 arch/arm/mach-npcm/platsmp.c | 109 ++++++++++++++++++++++++++++-------
 2 files changed, 127 insertions(+), 20 deletions(-)

diff --git a/arch/arm/mach-npcm/headsmp.S b/arch/arm/mach-npcm/headsmp.S
index 84d2b6daaf0b7..1718b70b7e1d2 100644
--- a/arch/arm/mach-npcm/headsmp.S
+++ b/arch/arm/mach-npcm/headsmp.S
@@ -5,6 +5,7 @@
 #include <linux/linkage.h>
 #include <linux/init.h>
 #include <asm/assembler.h>
+#include <asm/cp15.h>
 
 .arch armv7-a
 
@@ -17,3 +18,40 @@ ENTRY(npcm7xx_secondary_startup)
 
 	b	secondary_startup
 ENDPROC(npcm7xx_secondary_startup)
+
+#ifdef CONFIG_HOTPLUG_CPU
+/*
+ * void npcm7xx_cpu_park(unsigned long phys_reset, unsigned long rom_addr)
+ *
+ * Exit cache coherency and jump back to the boot ROM reset vector via
+ * cpu_reset() in the identity mapping.  Must be called after
+ * setup_mm_for_reboot() with IRQs and FIQs disabled, and must not access
+ * memory or the stack once SCTLR.C is cleared.
+ */
+ENTRY(npcm7xx_cpu_park)
+	mov	r7, r0
+	mov	r8, r1
+
+	mrc	p15, 0, r0, c1, c0, 0
+	bic	r0, r0, #(CR_I | CR_Z)
+	bic	r0, r0, #(CR_C | CR_A)
+	mcr	p15, 0, r0, c1, c0, 0
+	isb
+
+	bl	v7_flush_dcache_louis
+
+	mrc	p15, 0, r0, c1, c0, 1
+	bic	r0, r0, #(1 << 6)		@ clear ACTLR.SMP
+	mcr	p15, 0, r0, c1, c0, 1
+
+	mov	r0, #0
+	mcr	p15, 0, r0, c7, c5, 0		@ ICIALLU
+	mcr	p15, 0, r0, c7, c5, 6		@ BPIALL
+	dsb
+	isb
+
+	mov	r0, r8
+	mov	r1, #0
+	bx	r7
+ENDPROC(npcm7xx_cpu_park)
+#endif
diff --git a/arch/arm/mach-npcm/platsmp.c b/arch/arm/mach-npcm/platsmp.c
index 4c1fc9983746c..6055d44075acd 100644
--- a/arch/arm/mach-npcm/platsmp.c
+++ b/arch/arm/mach-npcm/platsmp.c
@@ -7,37 +7,35 @@
 #include <linux/delay.h>
 #include <linux/smp.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <asm/cacheflush.h>
+#include <asm/idmap.h>
+#include <asm/irqflags.h>
+#include <asm/proc-fns.h>
 #include <asm/smp.h>
 #include <asm/smp_plat.h>
 #include <asm/smp_scu.h>
 
 #define NPCM7XX_SCRPAD_REG 0x13c
 
+/* The boot ROM is mapped at the high vectors and holds the reset vector. */
+#define NPCM7XX_ROM_RESET_VECTOR 0xffff0000
+
 extern void npcm7xx_secondary_startup(void);
+#ifdef CONFIG_HOTPLUG_CPU
+extern void __noreturn npcm7xx_cpu_park(unsigned long phys_reset,
+					unsigned long rom_addr);
+#endif
+
+static void __iomem *gcr_base;
 
 static int npcm7xx_smp_boot_secondary(unsigned int cpu,
 				      struct task_struct *idle)
 {
-	struct device_node *gcr_np;
-	void __iomem *gcr_base;
-	int ret = 0;
-
-	gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
-	if (!gcr_np) {
-		pr_err("no gcr device node\n");
-		ret = -ENODEV;
-		goto out;
-	}
-	gcr_base = of_iomap(gcr_np, 0);
-	of_node_put(gcr_np);
-	if (!gcr_base) {
-		pr_err("could not iomap gcr");
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!gcr_base)
+		return -ENODEV;
 
 	/* give boot ROM kernel start address. */
 	iowrite32(__pa_symbol(npcm7xx_secondary_startup), gcr_base +
@@ -45,13 +43,12 @@ static int npcm7xx_smp_boot_secondary(unsigned int cpu,
 	/* make sure the previous write is seen by all observers. */
 	dsb_sev();
 
-	iounmap(gcr_base);
-out:
-	return ret;
+	return 0;
 }
 
 static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
 {
+	struct device_node *gcr_np;
 	struct device_node *scu_np;
 	void __iomem *scu_base;
 
@@ -70,11 +67,83 @@ static void __init npcm7xx_smp_prepare_cpus(unsigned int max_cpus)
 	scu_enable(scu_base);
 
 	iounmap(scu_base);
+
+	gcr_np = of_find_compatible_node(NULL, NULL, "nuvoton,npcm750-gcr");
+	if (!gcr_np) {
+		pr_err("no gcr device node\n");
+		return;
+	}
+	gcr_base = of_iomap(gcr_np, 0);
+	of_node_put(gcr_np);
+	if (!gcr_base)
+		pr_err("could not iomap gcr\n");
+}
+
+#ifdef CONFIG_HOTPLUG_CPU
+/*
+ * The dying CPU moves to this stack before it takes the identity mapping,
+ * because its vmapped idle stack is not guaranteed to be mapped there. One
+ * stack is enough: CPU hotplug is serialised and npcm7xx_cpu_kill() waits
+ * for the CPU to leave the kernel.
+ */
+static u64 npcm7xx_cpu_die_stack[64];
+
+/*
+ * The SoC cannot reset or power down a single core, so hand the core back
+ * to the boot ROM instead. Entered through the reset vector with the MMU
+ * and caches off, the ROM parks a secondary core the same way it does
+ * after a real reset: it overwrites SCRPAD and waits in WFE for
+ * npcm7xx_smp_boot_secondary(). The core no longer executes from RAM.
+ */
+static void __noreturn npcm7xx_cpu_reset(void)
+{
+	unsigned long phys_reset = virt_to_idmap(cpu_reset);
+
+	setup_mm_for_reboot();
+	npcm7xx_cpu_park(phys_reset, NPCM7XX_ROM_RESET_VECTOR);
+}
+
+static void npcm7xx_cpu_die(unsigned int cpu)
+{
+	u64 *stack = npcm7xx_cpu_die_stack +
+		     ARRAY_SIZE(npcm7xx_cpu_die_stack);
+
+	local_fiq_disable();
+
+	asm volatile("mov\tsp, %0\n\t"
+		     "mov\tfp, #0\n\t"
+		     "bx\t%1"
+		     :
+		     : "r" (stack), "r" (npcm7xx_cpu_reset)
+		     : "memory");
+
+	unreachable();
+}
+
+static int npcm7xx_cpu_kill(unsigned int cpu)
+{
+	u32 val;
+
+	if (!gcr_base)
+		return 0;
+
+	/*
+	 * The boot ROM overwrites the kernel entry point left in SCRPAD once
+	 * the core is parked, so wait for that before declaring it dead.
+	 */
+	return !readl_poll_timeout(gcr_base + NPCM7XX_SCRPAD_REG, val,
+				   val != __pa_symbol(npcm7xx_secondary_startup),
+				   100, 100 * USEC_PER_MSEC);
 }
+#endif
 
 static struct smp_operations npcm7xx_smp_ops __initdata = {
 	.smp_prepare_cpus = npcm7xx_smp_prepare_cpus,
 	.smp_boot_secondary = npcm7xx_smp_boot_secondary,
+#ifdef CONFIG_HOTPLUG_CPU
+	.cpu_die = npcm7xx_cpu_die,
+	.cpu_kill = npcm7xx_cpu_kill,
+#endif
 };
 
 CPU_METHOD_OF_DECLARE(npcm7xx_smp, "nuvoton,npcm750-smp", &npcm7xx_smp_ops);

