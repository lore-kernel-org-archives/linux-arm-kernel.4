Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2D3606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 17:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nJSS5ylw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lx8E/+Yw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=; b=nJSS5ylw/r5QCr
	m1ljPN42Cq+rwITgDkbVxMu6hjdj1An5GtjHaKetL+uwG3pd89iyICSTRIIQmZVpeiculcrbKTgUM
	vxgLzB8tqDd2hyGcrjvFIjcJBu6GHiZ4fWi6E5OcYd0ATNdhk086c2jmTyEJKNwQ60GNvOW2LHyeo
	g/HurlCkbAX2IJz26pGsoVfQeHsFK+F+Mza2Hui5SSp8N+tP2zZk5Bhq2Ok7LDzItVTlQcY2zi2Xz
	L+iolmCfPzDzT98fvjInqWdHGC9PB4IpFFMk+Hn1eRvNuvV9aWqtH30GrVz1wfLNEeiTXQsusnkXT
	Mre31cUNZkKj7RlLnDaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVyb-000000003ZR-3v7p;
	Sat, 26 Dec 2026 17:54:42 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVyV-000000003Xf-1boM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 17:54:36 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38abd922fc3so6376651eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 09:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307674; x=1798912474; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=lx8E/+YwHPzl2T66DLgH8ktswTHoR8aczrcmy8hETFtPd2/UYiK5iKcDIOGZZq30qI
         41ds97mD7I9SagbMqFKWMl/9FLH4sB+83D7QYdi2hTuUne46aWyaWAOlGRv/qt2gNdfu
         p92JDTx4HiEhKTck+J2ciYlPHbwZHZG7H4SJ1tFDFo8e2dHUHllHbVqqwQ54TjKIMz7t
         4vpieEfU8ycuFVooikEZ6ikizvYNnwGxhoHuD8a2zd3fqa1UKlXoVWTha9m+C11ME1Wy
         JiOmiPRwbtrea8ry/z53WC5B6Dh+aUseBtHv4GXTWXlVcrl8hA3DeLuRB7noEyb8mSFT
         TQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307674; x=1798912474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MKG5Q1qvw0/fCLBeiM3OtsKLfyKUBmG1mEQBxJI5eh0=;
        b=Q6zdAw+c2n74JuD+IBRCORjILaCfYsAYf91ViGM5CL6T09bqoQa0cKRMzSrIdfIbV7
         OIF5/AY1r4Tc99blCUsw4UbEz1GSbKW6vNwzgcj62a0kZ9YVMYnso0FPsM9VxPVFMUu2
         xehii/X/XHrb4+2H+PlqTJJ0UbjzPc9bw48ka0u4XAiD3YzO86CK3U0jdEO6RQRPDfMU
         bJtpITX2jNVBk77zZsHeiMk0RlG9Bhm77WxagJQOtpA0k23cgGG2TV6lgXOmy40hIYeu
         t2r7JFTrEL0kO+Gg+oyXLsFAxMtWhf1ht3gE4QNs9Dv93Dr546y7l1ohOnUuU1XLv38v
         HZ7g==
X-Forwarded-Encrypted: i=1; AL+hErGbc8wOu+RGFLr+SgAJE8wKZVVFuaAFESCZkwk2j33uu/b5O136rRxF1Z1C2EJjszDvnrudELKtqSGcQ3CX5N0f@lists.infradead.org
X-Gm-Message-State: AB4q+uFTvjFCw8/wBwYgKq0dppRK4Lsw0+f5qASEdkC94ZPLfMttHxXx
	Xh+Obl7KuWNm/awTNmE7iQRGVQfAu2nxXI866eMjsXvZM1PEwrCicDkT
X-Gm-Gg: AZFdTZdeD2EF23DM+mEytcQvU9SdAcAPcEgQqYtn0rDweoQHtl/kuOL9V3j4VOdcSMc
	ZX+oa/WugqxDoJFyNo/qSJCuDkwXyAJGbJITRIf8GbSRbOGfLGdue1DaGayeHv1+IfW4VA/+eKh
	RJtEsg8F+XXjnX6sXkJUmphpnXlCGA+MGh6KOCxk2BIPk058TlshkX8bYCI6CnDOnUGuio4P8D5
	3kFh3YEDBweyQvVyvzNC48xBoBxtf6TNxdYadks1GIy3GjC17+LeH+7RcPBxa9CpwrP/+m6rWOX
	ELd/00UTROptCwvtWZK4/sDqRrJ6GsA0MI1JGb2qbE7ARPQX1/gTNjZK3cnKkyjkg9TzrVx6ETa
	z4/uulfmonU8aRHFmYAHXfvBdWBeyhrpqhLx7owxDCqx+N07Sh7SyPSlwKryt9CpNjnaCWdJBFR
	lP6HV2dZuyehF13pB+qymvy9rHIHvOet4Y/ANrbXbKPZc8KzRAUaOg3hxDPcb4swa/mfO7+bxPf
	ELSdD6IMZni6Noony4nEApUfJrwkKJ+NhmKEyEa0jRayz76j02r9aYYPyCzM1RH9kagMo7MwyZT
	QYv7jZcrLNKeuAgLnCu+C0MoIgPRUWvQRqmee+Q/pLBUvqv5mni2g/PPAA61mHAiQCpmb7Epyyu
	hpWs9Vqs/wa1e9OZsr12vd2SsdPXlfcHx2uxxD29TcZcR7AOh
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr22689040eec.18.1798307674388;
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:34 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	maz@kernel.org,
	oupton@kernel.org
Cc: fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	michael.reeves077@gmail.com,
	myrialsarvay@gmail.com,
	yureka@cyberchaos.dev,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH RFT 1/2] arm64: Add CPU part numbers for Apple M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:58 +0530
Message-ID: <d565eddfca839e4859a4af9fa8042a920ba2a2eb.1798307360.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798307360.git.sinha.aryan03@gmail.com>
References: <cover.1798307360.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_095435_523106_F63D3CD7 
X-CRM114-Status: UNSURE (   9.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the part numbers and MIDR definitions of these CPUs, so that the CPU
workarounds can identify them.

The numbers are from cpuid.h of xnu, where M4 Pro is called Brava S, M4
Max is Brava C and M5 is Hidra. m1n1 is also having the same numbers.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/include/asm/cputype.h | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index 0cfa7b640..ce5ea439e 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -164,8 +164,14 @@
 #define APPLE_CPU_PART_M3_EVEREST_MAX	0x049
 #define APPLE_CPU_PART_M4_DONAN_ECORE	0x052
 #define APPLE_CPU_PART_M4_DONAN_PCORE	0x053
+#define APPLE_CPU_PART_M4_PRO_BRAVA_ECORE	0x054
+#define APPLE_CPU_PART_M4_PRO_BRAVA_PCORE	0x055
+#define APPLE_CPU_PART_M4_MAX_BRAVA_ECORE	0x058
+#define APPLE_CPU_PART_M4_MAX_BRAVA_PCORE	0x059
 #define APPLE_CPU_PART_A18_PRO_TAHITI_ECORE	0x060
 #define APPLE_CPU_PART_A18_PRO_TAHITI_PCORE	0x061
+#define APPLE_CPU_PART_M5_HIDRA_ECORE	0x062
+#define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
 
@@ -272,10 +278,20 @@
 #define MIDR_APPLE_M3_EVEREST_MAX MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M3_EVEREST_MAX)
 #define MIDR_APPLE_M4_DONAN_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_ECORE)
 #define MIDR_APPLE_M4_DONAN_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_DONAN_PCORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_ECORE)
+#define MIDR_APPLE_M4_PRO_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_PRO_BRAVA_PCORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_ECORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_ECORE)
+#define MIDR_APPLE_M4_MAX_BRAVA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M4_MAX_BRAVA_PCORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_ECORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_ECORE)
 #define MIDR_APPLE_A18_PRO_TAHITI_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_A18_PRO_TAHITI_PCORE)
+#define MIDR_APPLE_M5_HIDRA_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_ECORE)
+#define MIDR_APPLE_M5_HIDRA_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_HIDRA_PCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_MCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
-- 
2.46.0


