Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F973606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SPnSHaLm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKl8g0NB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=; b=SPnSHaLmaljaNC+bcJvTDZHA7X
	lDoxvYyBYHCy+bgAFbyq4QfPxiKBR4EdhNKB+af8n/Wp4x03W58lqr4qRRIzVFAHbno1A6TlCDjC5
	FgsxXgbEXaJpA5LFhCioRKuO+gZBv3IAtm19gv7psm0LmMyJZuEmVrRCjTyT2JTAjliuQiuDpRJyO
	AO6Frt9jlbYZcNWBsLvuEhAtBPlAKFm6O973W+Y7QTolWks1I4h2MgkovW6bSkXhb8DDGK1P9IfhO
	WomXsINS9YHcB6pmp59DUWGgZJHk5uLm6xMbLkqkaOuNGC8oI0sqWKKwDlbvV49k0vNA3NAIH6I0o
	Wg2C4CgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0cn-0000000A6UK-2wPH;
	Tue, 08 Dec 2026 19:13:18 +0000
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0ch-0000000A6SU-2USv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:13:16 +0000
Received: by mail-yx1-xb130.google.com with SMTP id 956f58d0204a3-677d35fd1d2so207649d50.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757190; x=1797361990; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
        b=bKl8g0NBONcO9NpqxIIYONrprSzldoFZrYzYaI/E9JElBtl19Ec+/IxCfMujPgeOmn
         Yfz419LAdhC9cQuqSDusvyi+e/LYZPs1zswPaGKz527hvwhQJ5UL5wj1CtmQ8YLrrjsC
         7z964X6+MHyAtl1Vz4/Zgok6uFDpl4u7V4vhN3MH6Q8VA+EXLefcO0AWHWPq5h3+Oogd
         jDOyc3PCOqLmvfH5XIs4hrU9fwyFLMDVMOYWiHhjMSmyBSbd55EzKBnJ7lowwAq1L+Dm
         8ZotuMJW88H5yG89hCiSXjnzhPtHm4r1XHc1eukZY7jLacwcV1qGuXKZLevN1AeflMZQ
         7K0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757190; x=1797361990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
        b=H7y6YCmkvJRtBVCI7MJsBzqGFVWwkM+yAw7YxYdALdNJXKFffM+gqE4vkxTEVNIBw8
         WnntH+MDVkzQcTGDiQp8KAXB28zz8O9TxLgVVBdyycinPCDZ7BS0QO1A8YxxVCCT7sG0
         4Rog8jjQu/NiJE7Gjwy61temxpSPXdSCguxAw3O0jtC+Vtx8bmHzElRRSNd9ajUKO+yE
         MOyA6lvlVsH4rGsDKemwFaPpwsmK1Y80svsBW9LDZxta+nn+7pbZOoumRMnftbWL8F8b
         L56BdRhnat4UhqSwzi1xFHkLVvMpYZtUaYWTPGyG9sJ/BV1hxXy8NVjB53aOj+PccJTi
         RRAw==
X-Forwarded-Encrypted: i=1; AL+hErFIlLTnvMLuyyqO35K2TxCwK6Fmp3qCBVdTiARMiUEgYRQx3rQmQhz7Iuvy5iBeEGjuXRkFa9YCaCloe5ZK8vWz@lists.infradead.org
X-Gm-Message-State: AB4q+uH3U/IiX1W5bIOhlcoH/NAWQKZiF0adknba7yXXYWcm7d+66URL
	fYqugwtOYfBId537cszR/ywhMWfyBGlVqVk8/nNOUilR1eWYdjqRtogy
X-Gm-Gg: AZFdTZeUX0CE7x6CNuAdxqYWaMC96zanMr3u42wkuVDt+gMR+ellmTEAwBJqkWbZgMZ
	3ERPe/H5+snkIftv/BQPH0wd3rJTNIYALK5Gve6e1AydVJHC3aJicV+xc+7+GIGGun8qY3GaiMD
	+cJ+7ggGj/JIvFGE4LoXXu+XvTUA4b9GouDL7KkupRtpeLJz+G+xQc1CR5tw6bvbwoiF7UNBmjH
	0gf3hokS8joDkxrpQhTzYIPxeSoGmgs0Xqem/HvP4ApmdXndSSHoYN0yFtEg4qDsYu7Bb10ZAzE
	DFBugNVlrOJBmGxz69SE91Wan2jmvqotJgM9FcU/aBTsPtkqNFodczzDuxs88cYCmY8/i/YarqN
	gYhGu/b+1yBIezj0H9H+BEp1RHgwbE9zmjzPEbZtyk9GYMsiHNB3BqzjIw1eHKWsudocDuE+A7t
	sXD5GCfAOS+kxJoz3OcSjMyAlCYvdc8EeFzc1FRtug6MmPZxcsytybXvDwr7kd01Er0Nlk26CZ1
	gCXwtPR5B5unA5wuaHuPZJwJNsKC1oFnLtrYpV1VFPsC610+8up+KdOmz6//sB8vdKtwcW+l32y
	1wMqElOyZHpi
X-Received: by 2002:a05:690e:118b:b0:67d:a224:6c0c with SMTP id 956f58d0204a3-6802d94573dmr30529d50.12.1796757189953;
        Tue, 08 Dec 2026 11:13:09 -0800 (PST)
Received: from localhost ([2600:1700:9630:9b0::47])
        by smtp.gmail.com with UTF8SMTPSA id 956f58d0204a3-6802cac6b3asm225742d50.8.2026.12.08.11.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:13:09 -0800 (PST)
From: Amy Yau <ilovecashyau@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-kselftest@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: devices: probe: Add Raspberry Pi CM4 board file
Date: Tue,  8 Dec 2026 14:12:24 -0500
Message-ID: <20261208191224.1499-1-ilovecashyau@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_111311_634384_35F4F96D 
X-CRM114-Status: GOOD (  11.07  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a board topology file for Raspberry Pi Compute Module 4 (BCM2711)
to test PCIe controller and NVMe device discovery in devices/probe.

Signed-off-by: Amy Yau <ilovecashyau@gmail.com>
---
 .../devices/probe/boards/raspberrypi,4-compute-module.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml

diff --git a/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml b/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml
new file mode 100644
index 000000000000..5cf01503502e
--- /dev/null
+++ b/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0
+- type: pci-controller
+  dt-mmio: 7d500000
+  devices:
+    - path: "00.0/00.0"
+      name: nvme
-- 
2.47.3


