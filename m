Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCDA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JIsbvST4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8nTWqGa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=; b=JIsbvST4Mn9e1/XYT8uwbfEGSt
	5vQLRX9QqTl4rz1jZwGvn+zE5K3TFA2wzQ+cDx10kZiW9SnAvP6sdLdA1ZRqPMioQpPtvNIicVhjb
	1N0wlHS+LCF7/LPlsVK41fD1qWmHCRtcEiU/Yb3iXQfUQkyxAXfOL8e6gpkBVT+rYyQReQiNZg9tl
	Bpao0TnBfO7Zp+V9+DXUfBbv4dogBTDDJPQMdyyVV5fC3ytTN4iGJR1T01hfwSXZUr+APmHdcvB3C
	ATa+tmJ57/u6jIhZ+suQD5gB/a0Rq/bvPkYbD+ZLspM9U5ORRXNeC+3/t7n+OPkUvfs/rvVHPRe6g
	UwrrlQQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWQ7-000000004b3-3vAG;
	Sat, 26 Dec 2026 18:23:08 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWQ4-000000004Zw-1q8k
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 18:23:05 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38ab58f2d41so9773098eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 10:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309383; x=1798914183; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=I8nTWqGayu6oLi9xlUo5JbzvySDP++Ac43+FCh3AHnH2NcN1omudv7bGK9WwwAo6s0
         NoZR6mJj/tpFM9BEIJXrVoo7rB3c4YcWH93+7QzW4ysfZ1uN1WMZLIcBBc+Kr8Jaz+gr
         WH/SzJIMc7SwP4KT7N2ZaFE5t+dQ2L88u46VIA7zGRqC9dWWPSsA7cd/PmPgHGTY1ocm
         swELCZgW46aEBnkSeZ/T431f58hudhJjmehl+nAPoc+R8Is83wXLdHt80yd/Q5bepyF7
         uT4Y3fgLtPmeN4TId8J/UnwugMuCiIU+AHuecF3E1AQ9t9It68++eIk+Hr/MgRbJp8Dp
         msGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309383; x=1798914183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/neG4+Qifs9hPf1+keVulFUF7pk3UokQnwwRhmi/ZE=;
        b=g0saPYlF7kVIm0JcdRhAQKI+SHHcQQdQSSBKYdZYPQHK4BVlqJZCzETYdO8D+e72Y2
         YldSZ96KPDyRtDJLMtoXaJ3NAOIAttlQowRqCkiXIPAbi07d3saojHbPRTYQwx1TVlDV
         zZ0bsb/+3EuLg6thiVxE1ahq43agVoKP8YWcf7CEuScZNQEWV+MzsZmgQuGPLIhoxPpA
         hjH0ihngVt9W6owL73h+kNpAk+T/KQi/Cup72WTXnUQ1CQlAwtYVSUD8gwC+9ExI4nPY
         znopQsK49fXGOZ+C70RBppPxtTDSm5MqOLYbO0r8uFU7SxApQhxLBT7mL0EgaQD6N/oc
         oxcw==
X-Forwarded-Encrypted: i=1; AL+hErEYu/1JSB4TwoBEnp1PoV6+Y6wiU8bkTt68Al30SFhfdKIHZUgi6qCAHFnUEQ3VLUAxPxjCApbvy4/Cm7LChHYB@lists.infradead.org
X-Gm-Message-State: AB4q+uGYlrbkn3GS9kMo1buJqOS2FVygDsrJtzhdJCzgJq13L+JP6SHl
	BA4z6uCIFkFWjzCth7UlGfi8ArUfZugiX2bfx8Kl7dZl+nA1gZUSkGg6
X-Gm-Gg: AZFdTZdoWpa4LB+sP5O25ox9kTKlGrZqDpl7njZ5dy46TJGMZCKStF/23Fb9klEy79o
	DyKaMDHCZY6Kl3OkFh2aoql8JEgYC+A/onaMwFfd9NnBlqe1DXlAj+uYEzs44Qneb3SSZAkMiFK
	6kAHOAONC7uKAUrQWgbtfhCbZPjj2bvw4S1D8NxriyBOUziZPVaYAqalkHE29IVcBhszSf+SVsT
	fcR6xtp97xxqx4+Dmo2EBdh9rkDryVxeRbYaDtjI9QGyMXJYSX8Pvzu1meYjLyvuvXTVE68L2J2
	Ebgcwvpz5AdCMGizLDyk091IFq7MaHhikIyq9oS8WubVsk3rbUanZ7wwSOeVlUMQ0Rwo1nBjIiT
	bmSIVR6x//4YSc9AoWCJ/B/q2R3di9jD5P/ie+x4//KVHS9O6CzdUQdGDN9WBjgBSMGGpY0WXec
	WpXcND5jy32Yy2pVIOCJ4LAnMAQXLQxIMTVcsRAdnfDPIVlrdfCJaMa+O/3KJPSSJCfWd2VegBc
	ugvUiXj4h0/QwtTGkPoyZPOmQRuMxfnSBe0+hlZzCTiZjO7nNgNFpB6Bivd+INRnvr209XfDQPq
	LxT87VqVhp9+NfqbZr47+IYjXrJ4yb697BFd+/LB9eFV0w/ruoLxd416iQUw4/hZFioEttABaiA
	InYsI/evOB+/RkekDpFgz4Y/H452jkSESup6aTkfHv5PRszxHFA==
X-Received: by 2002:a05:701a:6999:10b0:1c3:8010:ee2e with SMTP id a92af1059eb24-1c9b5de3a9fmr12376820c88.11.1798309383459;
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm79050730c88.11.2026.12.26.10.22.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 10:23:03 -0800 (PST)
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
Subject: [PATCH RFT] arm64: Add Apple M5 Max and M6 CPU IDs for KVM
Date: Sat, 26 Dec 2026 23:52:23 +0530
Message-ID: <20261226182253.20231-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_102304_654034_056A926F 
X-CRM114-Status: GOOD (  15.53  )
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

M5 Max and M6 (T8152, Komodo) are not in the kernel yet, so KVM
cannot apply the workarounds which it needs on Apple CPUs. These are the
PMUv3 traps, the broken SEIS and the TDIR detection.

Add the part numbers and use them in both the lists, same as it is done
for M5. The M5 Max numbers are from cpuid.h of xnu, where it is called
Sotra C, and the M6 numbers are m6 mini.

Link: https://github.com/apple-oss-distributions/xnu/blob/xnu-12377.121.6/osfmk/arm/cpuid.h
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    This is on top of my series "arm64: KVM support for Apple M4 Pro, M4 Max
    and M5" [1], as it is touching the same lines.
    
    In that series I left out M5 Max because its device tree is not there. But
    M5 Pro is already in the lists without a device tree, so I am adding M5 Max
    and M6 also in the same way.
    
    I do not have this hardware, so this is NOT tested and it needs a
    Tested-by.
    
    M6 is having three types of cores, but only two part numbers are known. If
    someone has this machine, please check the MIDR of all the cores.
    
    [1] https://lore.kernel.org/r/cover.1798307360.git.sinha.aryan03@gmail.com

 arch/arm64/include/asm/cputype.h | 10 ++++++++++
 arch/arm64/kernel/cpu_errata.c   |  4 ++++
 arch/arm64/kernel/cpufeature.c   |  4 ++++
 3 files changed, 18 insertions(+)

diff --git a/arch/arm64/include/asm/cputype.h b/arch/arm64/include/asm/cputype.h
index ce5ea439e..2536f8817 100644
--- a/arch/arm64/include/asm/cputype.h
+++ b/arch/arm64/include/asm/cputype.h
@@ -174,6 +174,10 @@
 #define APPLE_CPU_PART_M5_HIDRA_PCORE	0x063
 #define APPLE_CPU_PART_M5_PRO_SOTRA_MCORE	0x064
 #define APPLE_CPU_PART_M5_PRO_SOTRA_PCORE	0x065
+#define APPLE_CPU_PART_M5_MAX_SOTRA_MCORE	0x068
+#define APPLE_CPU_PART_M5_MAX_SOTRA_PCORE	0x069
+#define APPLE_CPU_PART_M6_KOMODO_ECORE	0x072
+#define APPLE_CPU_PART_M6_KOMODO_PCORE	0x073
 
 #define AMPERE_CPU_PART_AMPERE1		0xAC3
 #define AMPERE_CPU_PART_AMPERE1A	0xAC4
@@ -296,6 +300,12 @@
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_MCORE)
 #define MIDR_APPLE_M5_PRO_SOTRA_PCORE \
 	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_PRO_SOTRA_PCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_MCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_MCORE)
+#define MIDR_APPLE_M5_MAX_SOTRA_PCORE \
+	MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M5_MAX_SOTRA_PCORE)
+#define MIDR_APPLE_M6_KOMODO_ECORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_ECORE)
+#define MIDR_APPLE_M6_KOMODO_PCORE MIDR_CPU_MODEL(ARM_CPU_IMP_APPLE, APPLE_CPU_PART_M6_KOMODO_PCORE)
 #define MIDR_AMPERE1 MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1)
 #define MIDR_AMPERE1A MIDR_CPU_MODEL(ARM_CPU_IMP_AMPERE, AMPERE_CPU_PART_AMPERE1A)
 #define MIDR_MICROSOFT_AZURE_COBALT_100 MIDR_CPU_MODEL(ARM_CPU_IMP_MICROSOFT, MICROSOFT_CPU_PART_AZURE_COBALT_100)
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index c1837dc40..924d7b46c 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -335,6 +335,10 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 	{},
 };
 
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index acadf08d8..51a0a4492 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2223,6 +2223,10 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_MCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_MAX_SOTRA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M6_KOMODO_PCORE),
 		{},
 	};
 	struct arm_smccc_res res = {};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
prerequisite-patch-id: 4c540a39077633f4805a7563adbaf00fd8a30048
prerequisite-patch-id: 3abac7e7a5083363dff0e436f3a304c046f16f2a
-- 
2.46.0


