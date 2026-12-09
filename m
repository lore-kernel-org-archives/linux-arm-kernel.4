Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A811A606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jEOKG0NY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjPfLMDE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dUCcxtTnVrHfJzgvyKTBUOQ6V8tIBlbDVhCqwR/96+U=; b=jEOKG0NYOP2hdKz7fHLdtcLyoX
	0zLyBxgy70T/NgnkQUIV6BcnVgRdzJehNv8EY2frtwPIcpavqds81k7SwkFK7cCE7lyt34P9ggRhY
	xrG3bfvEwMaP2h43kyvL6QHkEMo0aPyYSfxJdMA+Ct73ISNcNOUYQfw/bUrwL2n3dH2ROdD8aw77y
	BZiriy+4t8m32Nhrb1wYQog7uXL4gTIFSYganciToZaigUfYPa0B+BDO+cTLoam3+ThP4QRUpwpyA
	kxibWnSl1kEGN4drdwPqHz9e5nDhnAYOLyO41tGbxuayMePUlN+Ai6ffrb0VC7XBD0ISe08kqvenD
	E2oOUr8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBd-0000000D3d1-2yy2;
	Wed, 09 Dec 2026 19:18:45 +0000
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBa-0000000D3aJ-17Rg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:43 +0000
Received: by mail-lf1-x135.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso1394100e87.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843920; x=1797448720; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUCcxtTnVrHfJzgvyKTBUOQ6V8tIBlbDVhCqwR/96+U=;
        b=IjPfLMDEcAdfrEXQlLMOctb8EAeb087CTgnvL/2TqTXWSPfSWFwljWRLYTm36mI7+B
         3JgBMTCWcLa23jFByW4u7xYvEtd6htvkCzV1Mn6uuuf/L8Hv1FAk0N4bpBOYjPNwQDEa
         xkp2HqpTd2+rrAlB14dESmMDJBDjG32SyxR+qm79yNkeQRYfgVEj4YzKKxzN3jblg+oV
         l+kdoQvQNSfP+EG5JsVWRM/tw0en5wLoxbTdAd/enwr9uebVIu/KF5bFrsGcoWmrPXQx
         rykWCTcRZTZB/PtU+pIQYSjqN0uOa9G/lJE2DsJJmkOBRsBAt78AcuoAYs79LaFIf+3E
         UlQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843920; x=1797448720;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUCcxtTnVrHfJzgvyKTBUOQ6V8tIBlbDVhCqwR/96+U=;
        b=ohGLtDb1Sk3TokByiH8Fxr1eBVp83SM5Z0DhqYj+IVXTrK35Yb3hGlbrNBwsgYzDxk
         ibdO1f40E68I7whY6ew7D6kECO+m5mvoYOGrqEVh42vBtNm3n+xopHTTq98kTH0q1oUn
         e2IOOiMlsfNU7kzG06beHUAzSeRqbTICiVb3aamqrkKjxBRQgHh1cWR95ntjSFPJopGd
         ASzkqMCOxNuD4CTFres9xVHdrwwow+cn2yqHDR02KW7vX3X/rcwiDpisdU5IEn2SK6gv
         oJNjEssFG00oX6HtwZIY05UJgwd0fFkvCf29rziZ0SVFsC6GLR/2lD14VKJJRHJ1iWIX
         mdYg==
X-Forwarded-Encrypted: i=1; AL+hErHmP+o2ZkuDUK5dRTCWXR6nHzbbbF3FGknNydkxKxBQyBi9OSUvIIC9QGhUfKoE/f0ykmPIqYVlm/0yf75OYeaM@lists.infradead.org
X-Gm-Message-State: AB4q+uEKJOJsELKWgNPWXx/5RnNyB/K9KVZxVEDPwuJqjSTUPyvr4F37
	BmpzEAT38QZxgX1kp9KJ4c+YGzjLRB8fK+rzuDEuzGArJIAb7YYt37H5
X-Gm-Gg: AZFdTZeDR+oriBT4eboKtkngjPf6xrfyaIjRPCQWlknhiM54KncKKasRe7rJhZDQ6pt
	L1VMoacbJcC8uP9YvAgaItfkN8k4k7G0jMRnq+g7BuSfrtcHH+ZPcfCX6c8qxpqKgsm21JAU8T4
	5DMIA1hi0v4jHxe4vkXPypyHTOJXTWwk5P3uvQpuWAHHbNl6V6qyF8R5rXwagyDNuFUtw5ENWVk
	+1+LoNi9XSLW9uUjn53SXrFIAqNXpMA2WYGOLCS0TmegyRTSvEEMnEnDnAPMtJQgBuGtocev1Ry
	+bmai90KntMXSGAYrnq2MKA7ezC4b0j0lAz5pLdD2GoCp3VXe92qUNDFcWYDLkgehoyXSjt3cqE
	ZD7L+DBfRIp7X2JAYQizlckQOLWsitwlOR7w/wPp+3YG/CTkEAtdEKdTCEt5ZFmVTiN+lB5xmTL
	evPs6Gy5h8xwpUtHSCIPy72fSnSyo4mL2Dmi0/bGIREbWsKCOr/QjeoPIQD9gjgy4Infg4xb1E2
	PM3rI0ahF/ZoN3ntCdBo9yLgILDz4h4r425ASoQsvL2JxE/LO9klUirxS3aVi+fNjn58y4TiGuO
	bH34mDMHby2myb6TZ/J+pX/TG/28IPxOiryyYhmAICGVwwHD4RKPxOo=
X-Received: by 2002:a05:6512:3a86:b0:5c0:bcb:bcf9 with SMTP id 2adb3069b0e04-5c3b4bf9650mr854274e87.50.1796843920023;
        Wed, 09 Dec 2026 11:18:40 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e4esm736164e87.6.2026.12.09.11.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:39 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 04/10] ARM: goldengate: Add support for the CS75xx SoC family
Message-ID: <20261209-cs75xx-platform-v10-4-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111842_353380_775919C5 
X-CRM114-Status: GOOD (  24.41  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Cortina Systems CS75xx ("Goldengate G2") are network processors
with two Cortex-A9 cores, an SCU, GIC, the Cortex-A9 global and private
timers and a PL310 L2 cache controller. The family includes at least
the CS7522 and the CS7542; the CS7542 is used, among others, in the
Securifi Almond+ router.

Apart from the vendor this has little in common with the Cortina
Systems Gemini (SL3516/CS3516) supported by mach-gemini: Gemini is a
single ARMv4 FA526 with Faraday peripherals (FTINTC010, FTTMR010,
FTGPIO010, a 16550 UART) built for ARCH_MULTI_V4, while the CS75xx is
an ARMv7 MPCore whose UART, GPIO, interrupt controller and NAND
controller are different blocks. It therefore gets its own directory,
named after the Goldengate codename like in the vendor kernel. The
Kconfig symbol, ARCH_CORTINA_ACCESS, covers the whole family and is
named after Cortina Access, which last sold these chips and also makes
the newer 64-bit parts.

The generic DT machine is sufficient for the platform, so only the SMP
bring-up needs code: the bootloader parks the secondary core in a WFI
loop that polls a global software register, so boot it by writing the
physical address of secondary_startup to the register named by the
cpu-release-addr property and sending it a wakeup IPI.

The CPU is a Cortex-A9 r2p1, so select the errata workarounds that apply
to that revision and can be enabled on a multiplatform kernel. The PL310
is r3p1-50rel0 (CACHE_ID 0x410000c7), select the workaround for its
erratum 769419 as well.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/Kconfig                   |  2 +
 arch/arm/Makefile                  |  1 +
 arch/arm/mach-goldengate/Kconfig   | 19 ++++++++
 arch/arm/mach-goldengate/Makefile  |  2 +
 arch/arm/mach-goldengate/platsmp.c | 72 ++++++++++++++++++++++++++++++
 5 files changed, 96 insertions(+)
 create mode 100644 arch/arm/mach-goldengate/Kconfig
 create mode 100644 arch/arm/mach-goldengate/Makefile
 create mode 100644 arch/arm/mach-goldengate/platsmp.c

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a7184a..87ff65256481 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -391,6 +391,8 @@ source "arch/arm/mach-footbridge/Kconfig"
 
 source "arch/arm/mach-gemini/Kconfig"
 
+source "arch/arm/mach-goldengate/Kconfig"
+
 source "arch/arm/mach-highbank/Kconfig"
 
 source "arch/arm/mach-hisi/Kconfig"
diff --git a/arch/arm/Makefile b/arch/arm/Makefile
index 573813ef5e77..21d7a443cf7a 100644
--- a/arch/arm/Makefile
+++ b/arch/arm/Makefile
@@ -187,6 +187,7 @@ machine-$(CONFIG_ARCH_DOVE)		+= dove
 machine-$(CONFIG_ARCH_EXYNOS)		+= exynos
 machine-$(CONFIG_ARCH_FOOTBRIDGE)	+= footbridge
 machine-$(CONFIG_ARCH_GEMINI)		+= gemini
+machine-$(CONFIG_ARCH_CORTINA_ACCESS)	+= goldengate
 machine-$(CONFIG_ARCH_HIGHBANK)		+= highbank
 machine-$(CONFIG_ARCH_HISI)		+= hisi
 machine-$(CONFIG_ARCH_IXP4XX)		+= ixp4xx
diff --git a/arch/arm/mach-goldengate/Kconfig b/arch/arm/mach-goldengate/Kconfig
new file mode 100644
index 000000000000..302e248419f6
--- /dev/null
+++ b/arch/arm/mach-goldengate/Kconfig
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config ARCH_CORTINA_ACCESS
+	bool "Cortina Systems CS75xx (Goldengate G2)"
+	depends on ARCH_MULTI_V7
+	select ARM_ERRATA_754322
+	select ARM_ERRATA_764369 if SMP
+	select ARM_GIC
+	select ARM_GLOBAL_TIMER
+	select CACHE_L2X0
+	select CLKSRC_ARM_GLOBAL_TIMER_SCHED_CLOCK
+	select HAVE_ARM_SCU if SMP
+	select HAVE_ARM_TWD if SMP
+	select PL310_ERRATA_769419
+	help
+	  Support for the Cortina Systems CS75xx (Goldengate G2) family of
+	  network processors, such as the CS7542 used in the Securifi
+	  Almond+ router. These SoCs have two Cortex-A9 cores with a PL310
+	  L2 cache controller, a packet processing engine, PCIe, NAND and
+	  the usual low speed peripherals.
diff --git a/arch/arm/mach-goldengate/Makefile b/arch/arm/mach-goldengate/Makefile
new file mode 100644
index 000000000000..b839201c9802
--- /dev/null
+++ b/arch/arm/mach-goldengate/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_SMP)	+= platsmp.o
diff --git a/arch/arm/mach-goldengate/platsmp.c b/arch/arm/mach-goldengate/platsmp.c
new file mode 100644
index 000000000000..d9285297bf67
--- /dev/null
+++ b/arch/arm/mach-goldengate/platsmp.c
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SMP support for the Cortina Systems CS75xx SoCs
+ *
+ * The bootloader parks the secondary core in a WFI loop that polls a
+ * global software register and jumps to the address found there once it
+ * becomes non-zero. The register is described by the cpu-release-addr
+ * property of the secondary CPU node.
+ */
+
+#include <linux/io.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/smp.h>
+#include <asm/smp_plat.h>
+#include <asm/smp_scu.h>
+
+static int cs75xx_boot_secondary(unsigned int cpu, struct task_struct *idle)
+{
+	struct device_node *np;
+	void __iomem *release;
+	u64 addr;
+	int ret;
+
+	np = of_get_cpu_node(cpu, NULL);
+	if (!np)
+		return -ENODEV;
+
+	ret = of_property_read_u64(np, "cpu-release-addr", &addr);
+	of_node_put(np);
+	if (ret) {
+		pr_err("CPU%u: missing cpu-release-addr\n", cpu);
+		return ret;
+	}
+
+	release = ioremap(addr, sizeof(u32));
+	if (!release)
+		return -ENOMEM;
+
+	writel(__pa_symbol(secondary_startup), release);
+	iounmap(release);
+
+	/* The secondary core waits in WFI, wake it up */
+	dsb_sev();
+	arch_send_wakeup_ipi_mask(cpumask_of(cpu));
+
+	return 0;
+}
+
+static void __init cs75xx_smp_prepare_cpus(unsigned int max_cpus)
+{
+	struct device_node *np;
+	void __iomem *scu_base;
+
+	np = of_find_compatible_node(NULL, NULL, "arm,cortex-a9-scu");
+	scu_base = of_iomap(np, 0);
+	of_node_put(np);
+	if (!scu_base) {
+		pr_err("failed to map SCU\n");
+		return;
+	}
+
+	scu_enable(scu_base);
+	iounmap(scu_base);
+}
+
+static const struct smp_operations cs75xx_smp_ops __initconst = {
+	.smp_prepare_cpus	= cs75xx_smp_prepare_cpus,
+	.smp_boot_secondary	= cs75xx_boot_secondary,
+};
+
+CPU_METHOD_OF_DECLARE(cs7542_smp, "cortina,cs7542-smp", &cs75xx_smp_ops);

