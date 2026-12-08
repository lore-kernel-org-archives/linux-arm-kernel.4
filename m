Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA439606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YG4Vs/0y;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YDIfBBEI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=; b=YG4Vs/0yzv1oW1
	Bk3kyRBWoP8blu8BpxONQcaX5UZzBRfzV8H7EColeslOaEBg1df8PQc/W9fegGGjyq/iTkBRk4wBK
	c0WNoaZo0HUS3SKVekNeFz2d2dRXy5qJLTFYite1Po++3D6zNDCBCC+mlSUF4sM0gkSZe1y5hPApa
	g6nGJam9X0L8an/CD4ZYh9wup4DyoarNCab6RAyxZV9ORinq+1N9B8hhXjRE3ZZIaIQcwdIvGSBgF
	29SvAE0nK6HdEIOiQcDD4mILZOTrz+XDNGcQiMnsL9QV/JFfZ5NXD02HadqF11cm4G2BqCWV2mPvV
	ceV7ooRfQXe/d+1fMWtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapBu-00000008MKv-2IZ5;
	Tue, 08 Dec 2026 07:00:46 +0000
Received: from mail-qt1-x863.google.com ([2607:f8b0:4864:20::863])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapBj-00000008MHz-1h21
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:00:37 +0000
Received: by mail-qt1-x863.google.com with SMTP id d75a77b69052e-5365f9a04c5so55789281cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:00:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713234; x=1797318034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
        b=H4s5WjDTEGhBXTpJ+fzC868mnS+kD3H3fsUMciew1EePdoq6CgeCboZn6feDSyF+2w
         Ux1FmYm03V7v8NzeYUtyt5fP4WDjMaeqkefEYvpnXJoB/uipnXQakGQOksdp1A5fFQNK
         VwCAE6cU7hi5tWqAeXVVca0apO5JbfwUWr77Kt86VQndQSBkv1+Je3AdIsHsReS39wDD
         dYJokXYyiGohuPpxr9BjwM3CvgqaJ2hda27M2mIPTFBtZ52U5Yf3wlu47HkBiB8G782q
         d0N8OJgVNQ+KoTEZqyFDStvtgeuLN2R2XULw55w+nqX/kicqfAgvN3bJLxA55mEPFrvB
         g6cA==
X-Forwarded-Encrypted: i=1; AL+hErFhJ5jNXQakuealjzyX/mPrZqO9nOwzmnS8IwnmAgBWJwtMcN+PD22pj81UwHOnOKr1uazZ3SJmU79lPdvsg6yx@lists.infradead.org
X-Gm-Message-State: APuU4Z9d1xfndB4DxW4DummgKtWHr0jr3U9LxnKe7nRByfEzUOsw48X/
	c2Ya7+EE6rUcvSyxhG3GPAmTPhvA7p3KX0VHxgJ659qOQRasiLj0OWDdyxE1qo39g/L0SGOr5mB
	uP8TnZ2wy7PeNm5uZbTOHo/Dy52KNbIC8cMRA0UvuPS3uCOS742QwSeMqVOAr+DtQgYpMu76uE9
	8dNDebMmgfPeT0UjHg6qJbmy4a6ws5MTN6vX9eJjhEY+FUkmogcyYiuumbhyqujFrXe9ogFstIr
	pz5rJgCqRbuBjDXKzz/LFHJ64EzcyIzWW4vQCE=
X-Gm-Gg: AZFdTZdU4NSHJZc/l4Y9ykSfgFFw58DsShApmWEgE/5dqsYeeFBFQUUoG9rbJpCKX/v
	YMezfaMnWOO1BKg68qfVMEzCD6t371NxvIVWjKQ0PG+lEnjMUjFiRiXvvADHvgYSoDmIrSLytXp
	m96w6APZfb6Zi2waJVjVGXu+oKZ2YQOt3vfwF+m4FblrONpYHfVLbmel0G31JzxMtPEESVFBDSn
	Ek2AtqDDatv5av0w356hmD9mT/xeipZ3vslOXMBzX7y1410f/Amv/pb5EL08iKD9oGH53SoRT9r
	mZJaUJUhVje2pxg0e1yXxXcaSgAv7XeRp849wZYF580XU20xPpwkc025QdKCoPsQK80ZmX+Gh47
	bHeMy9A8DPv2wxgLVgE/ApwOG+GGPzLeavY90QH/dBS/FBYkKStj3WC9Kqtj+zRBDUrVKSS4BIq
	az66uz9HtWqo7VakNgbxuMedg+V8YYFuXxjMsUpR2XSoc8
X-Received: by 2002:a05:622a:c06:b0:55d:2ac6:29ab with SMTP id d75a77b69052e-55e38d7febcmr185279011cf.54.1796713233636;
        Mon, 07 Dec 2026 23:00:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-55e3645e5besm877811cf.7.2026.12.07.23.00.32
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:00:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so970360185a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 23:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796713231; x=1797318031; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYqgK6SZTz+Pe6w4d2zfw/Ox1mrO2pRrt+uveydmrLs=;
        b=YDIfBBEIo/o44kCOA0Uwx9a9tTdTCFOzWe9Ud6xT9LvxPZIpwsXjx64Y/1XDuEDlZw
         15L2c3+BF9QzMRG2opWaq54z6MddH3N5dWBH+Yalq4FLEdj/DfCVgAYs+rQoi40N5YwE
         VljoDz07ROw0gdtSxR9X8P3szwlwwgSSd9Avk=
X-Forwarded-Encrypted: i=1; AL+hErGTooQAsEAmvV87+G4Bz7GFBPp/LxXcOp0iwqEIHS7zdY9hf3VeXDSQIw71AsuFIQwvk2I0uFD5krSMNdtnzvGb@lists.infradead.org
X-Received: by 2002:a05:620a:2610:b0:949:402b:f1b3 with SMTP id af79cd13be357-94a82f18f2amr1827188785a.70.1796713231370;
        Mon, 07 Dec 2026 23:00:31 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:402b:f1b3 with SMTP id af79cd13be357-94a82f18f2amr1827182385a.70.1796713230734;
        Mon, 07 Dec 2026 23:00:30 -0800 (PST)
Received: from vmware (c-73-71-201-56.hsd1.ca.comcast.net. [73.71.201.56])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm108428446d6.6.2026.12.07.23.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:00:29 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/2] arm64: Add VMware hypervisor detection and I/O port helpers
Date: Tue,  8 Dec 2026 07:00:12 +0000
Message-ID: <20261208070013.24933-2-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230035_706772_005F1E36 
X-CRM114-Status: GOOD (  20.51  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-24.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VMware's hypervisor lets arm64 guests use x86 I/O port interfaces by
executing HVC #0x86. The guest places the x86 registers AX through BP
in x0-x6 and describes the instruction to emulate in w7. This is not
an SMCCC call: SMCCC uses HVC #0, and the hypervisor handles the two
separately.

Add arch/arm64/include/asm/vmware.h with:

 - the definitions needed to build the w7 value,
 - vmware_x86_inl(), which asks the hypervisor to emulate a 32-bit IN
   with the port number in DX,
 - vmware_hypervisor_detected(), which checks the ACPI FADT Hypervisor
   Vendor Identity field (ACPI 6.0+). VMware's arm64 firmware sets it
   to "VMware", the same way arm64 Hyper-V identifies itself.

These will be used by the VMware balloon driver.

Based on the VMware Photon OS arm64 patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0004-arm64-kmsg-dumper-for-VMware-hypervisor.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 82 +++++++++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 arch/arm64/include/asm/vmware.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..055ac1a3229d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29966,6 +29966,7 @@ L:	virtualization@lists.linux.dev
 L:	x86@kernel.org
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/vmware
+F:	arch/arm64/include/asm/vmware.h
 F:	arch/x86/include/asm/vmware.h
 F:	arch/x86/kernel/cpu/vmware.c
 
diff --git a/arch/arm64/include/asm/vmware.h b/arch/arm64/include/asm/vmware.h
new file mode 100644
index 000000000000..202f822c1b4a
--- /dev/null
+++ b/arch/arm64/include/asm/vmware.h
@@ -0,0 +1,82 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2021, VMware, Inc.
+ */
+#ifndef _ASM_ARM64_VMWARE_H
+#define _ASM_ARM64_VMWARE_H
+
+#include <linux/acpi.h>
+#include <linux/bits.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+/*
+ * VMware virtualizes x86 I/O port instructions on arm64 using HVC #0x86.
+ * Registers x0 through x6 correspond to x86 AX, BX, CX, DX, SI, DI and BP.
+ * Register w7 describes the I/O instruction to emulate.
+ */
+#define X86_IO_MAGIC		0x86
+
+/* Transfer size in w7[1:0]: 0 = byte, 1 = word, 2 = doubleword. */
+#define X86_IO_W7_SIZE_SHIFT	0
+
+/* Read from the port (IN), rather than write to it (OUT). */
+#define X86_IO_W7_DIR		BIT(2)
+
+/* Use the port number in DX (w3), rather than an immediate port number. */
+#define X86_IO_W7_WITH		BIT(3)
+
+/* x86 general purpose registers passed to and returned by the hypervisor. */
+struct vmware_x86_regs {
+	u64 ax, bx, cx, dx, si, di, bp;
+};
+
+/*
+ * Ask the hypervisor to emulate "inl (%dx), %eax". The port number is in
+ * regs->dx. All registers are passed in and updated with the values
+ * returned by the hypervisor.
+ */
+static inline void vmware_x86_inl(struct vmware_x86_regs *regs)
+{
+	register u64 x0 asm("x0") = regs->ax;
+	register u64 x1 asm("x1") = regs->bx;
+	register u64 x2 asm("x2") = regs->cx;
+	register u64 x3 asm("x3") = regs->dx;
+	register u64 x4 asm("x4") = regs->si;
+	register u64 x5 asm("x5") = regs->di;
+	register u64 x6 asm("x6") = regs->bp;
+	register u32 w7 asm("w7") = X86_IO_W7_WITH | X86_IO_W7_DIR |
+				  (2 << X86_IO_W7_SIZE_SHIFT);
+
+	asm volatile ("hvc %[magic]"
+		: "+r" (x0), "+r" (x1), "+r" (x2), "+r" (x3),
+		  "+r" (x4), "+r" (x5), "+r" (x6)
+		: "r" (w7), [magic] "i" (X86_IO_MAGIC)
+		: "cc", "memory");
+
+	regs->ax = x0;
+	regs->bx = x1;
+	regs->cx = x2;
+	regs->dx = x3;
+	regs->si = x4;
+	regs->di = x5;
+	regs->bp = x6;
+}
+
+/*
+ * VMware's arm64 firmware identifies the hypervisor in the ACPI FADT
+ * Hypervisor Vendor Identity field (ACPI 6.0+) as "VMware".
+ */
+static inline bool vmware_hypervisor_detected(void)
+{
+#ifdef CONFIG_ACPI
+	if (acpi_disabled || acpi_gbl_FADT.header.revision < 6)
+		return false;
+
+	return !strncmp((char *)&acpi_gbl_FADT.hypervisor_id, "VMware", 8);
+#else
+	return false;
+#endif
+}
+
+#endif /* _ASM_ARM64_VMWARE_H */
-- 
2.52.0


