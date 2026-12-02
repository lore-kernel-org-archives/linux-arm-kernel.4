Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB876606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i4zAe/Z8;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bhqdxAqz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=; b=i4zAe/Z8anql+D
	jxmf7Ed9aOOzZQJsV9Nu/6N7NmI2BU+BSVXAHXojyrtMc0FQiHn1tTf3NmtW3v7ph6pQ8nJRBiLF7
	NL6v5Y+k8WHxfy+9dCj4wLEUvctK6F8QqPlzrdI2JC4w/sYJ81eNfaN5JUXSsD0JaBty2FWomU+K5
	i43iLFBowPgHpxRJbvYMcMH4pYL73wUSrImv3QGpHxAXQ7yJEl2MobFolc2hQPsU1GOJadNp7hgrt
	Q4WVFreVqjAetOoi2T1a+3cLR+39HTqbE3IqddzAfKIOwhcDjy6tV+L7heMCDlCejj/HRfpGQ9N1h
	cpwhLEA2qin4/NijHswg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs25-0000000Cqkw-0Qrh;
	Wed, 02 Dec 2026 21:38:33 +0000
Received: from mail-dl1-x1262.google.com ([2607:f8b0:4864:20::1262])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs21-0000000Cqj6-2r65
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:38:32 +0000
Received: by mail-dl1-x1262.google.com with SMTP id a92af1059eb24-14394530ec6so9556697c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:38:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247509; x=1796852309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
        b=thJrYzzEfgXqgy2ZIjt/z32PEbtgJ+LtVwVOkCrBM06sSP1P1sul+b+Z9Agr2Y9WGk
         EEp1B7ZaKJBBgU/A6QIjNi0FpsgdV+x+HbkPU/9cqN5qqjdLLpLwGuOmwKv+CMSi2VoX
         F4JKOYx2F0uXDCr1K6OhD5KQxlmD48IjZtWZ/PcJHTR8JXC2tR2owr8aT6SFg+wt2UBU
         hRYSQ917YAXb9hsis0xFDv2I9/zb5vxUSqBXY8SXilY8QFwdyO9EIDYKvt6gxwuxD0X8
         3Pj8tDOWjmWQH26A00Q/ldS/IcXgb5RDNw/uHztWP+D6VC839ucX5T4DqkoQ/yMxQ/lJ
         Tlfw==
X-Forwarded-Encrypted: i=1; AL+hErFgI3+UvFjykEHpHxqVO0wZEikZ3rthfw0dxPVKIx3V6bzzHb2YdGbnKL/7HK1ei2K3ouUofbPCtpUxqGtWfPgT@lists.infradead.org
X-Gm-Message-State: APuU4Z/vW3ZQBMcnvuIVEqnQGACq/NRTe+rO8xkSI2XR6jQUAlKJjc3a
	a9yZIA3GZiwjagyr46aj0ZBlLrQeqJ57OLSVJGpHGtEk0tcjmU8MQyY0bMQLWNCzK9psTXLEgzT
	FWbFp6HwSyQhxeBK2R0IgJX0lqjpqn6NQmBWpvvrah6i5uWzjsEjjLWZH4fBShCnFgrF4p/2E6M
	GRigAUmnDcWobGJBMNWAJSuAOc+WV4HRQkPN5uLJwh6B/PqdLx0zrUmgJTgQIPDk+6XDN4bsl+A
	aRIA3psxzkxhftPtZb8iLfWRWdDcmUV7smDYU4=
X-Gm-Gg: AZFdTZeNs5cReXUBUOFvqFC6t0w0rl3baDnba5SM91LdxOXfyUlLtsAsHYFb2nWD/Cx
	gaasfPR6zwqosrz4S2RR1r3gmGpGullWhLnSQ8gTVJoAVH4eYh6T8CpGTI7MQkQhibdovhyC/ws
	0dl1Yp7maS7KIWuckQfanHHk7aEnjaM1IzqqysR0hGr/pVymlcED7oUg2hvXMyN6zgdBrsVzTwC
	y/tBE6WtnzX1VHdwVBoTMslx3XoK1AvsJTpmEwPiXoP8Wf5RtxZmYnNN6Rv2T1rzf3wCkyO4OC4
	wORXT6AklmBvxAYTNhJY6JN9EWwbOPEt2GlE7cOWLIgtDKJqloBr0O8QICZAPt17EucQp6Hsih0
	C+qUyq3RYGij7N1av56ZufScc0aIlJEo7sLoqh7N5+Ovuj2Vq7evPeRGoWhZwrqeaDNlAYoWkub
	n9js1ncwo8EGL6GVy6kHqekaeY8k62HoBzb1yN4OCRew5pS4I=
X-Received: by 2002:a05:7301:6908:b0:382:f0d4:1e77 with SMTP id 5a478bee46e88-38571219f03mr40980994eec.36.1796247508269;
        Wed, 02 Dec 2026 13:38:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386b1965be3sm5574458eec.2.2026.12.02.13.38.27
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 13:38:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b59be340dbso4988070c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796247506; x=1796852306; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+hpVL9n1/kG+HvxvRvygUsCuM1vwevwXeSVBFuV0rro=;
        b=bhqdxAqzicM4hIayDiRZHHDEDttBOy+xHC5xlYAub/Ahvun5ZGY7MoB2ouZCBMyEyp
         DwCc5bYF2bYiIv8Xj9Uw32yQ04ENBPaysBkNpRzeqiHIgea8Y339DTsnE/EJ0lTCBmlG
         kN7t02tiLobzlTIxiB0dq1ntR6S3UDLTCgp9s=
X-Forwarded-Encrypted: i=1; AL+hErGCl64qpSQkWbNC1xWGDbQWxu+JBvv2oWfWxLVN6gR/YGx51IKV1Gt5JyoSiOS5QqyEHUwkIGjBr7Y4G9p/92Q0@lists.infradead.org
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id a92af1059eb24-1b562a82cffmr35077252c88.2.1796247506257;
        Wed, 02 Dec 2026 13:38:26 -0800 (PST)
X-Received: by 2002:a05:701b:4506:10b0:18d:9eec:e0be with SMTP id a92af1059eb24-1b562a82cffmr35077203c88.2.1796247505459;
        Wed, 02 Dec 2026 13:38:25 -0800 (PST)
Received: from vmware ([192.19.50.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm113416487c88.6.2026.12.02.13.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:38:25 -0800 (PST)
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
To: gregkh@linuxfoundation.org,
	arnd@arndb.de
Cc: Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 1/2] arm64: Add VMware virtual I/O port definitions
Date: Wed,  2 Dec 2026 21:38:20 +0000
Message-ID: <20261202213821.22333-2-jerrin.shaji-george@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
References: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_133829_730228_3AD59DC7 
X-CRM114-Status: GOOD (  16.73  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VMware's hypervisor lets arm64 guests use x86 I/O port interfaces by
executing HVC #0x86. The guest places the x86 registers AX through BP
in x0-x6 and describes the instruction to emulate in w7.

Add arch/arm64/include/asm/vmware.h with the definitions needed to
build the w7 value. This will be used by the VMware balloon driver.
Based on the VMware Photon OS arm64 patches by Cyprien Laplace and
Keerthana K.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0004-arm64-kmsg-dumper-for-VMware-hypervisor.patch
Co-developed-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Keerthana K <keerthana.kalyanasundaram@broadcom.com>
Signed-off-by: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
---
 MAINTAINERS                     |  1 +
 arch/arm64/include/asm/vmware.h | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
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
index 000000000000..2b92a8f87011
--- /dev/null
+++ b/arch/arm64/include/asm/vmware.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2021, VMware, Inc.
+ */
+#ifndef _ASM_ARM64_VMWARE_H
+#define _ASM_ARM64_VMWARE_H
+
+#include <linux/bits.h>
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
+#endif /* _ASM_ARM64_VMWARE_H */
-- 
2.52.0


