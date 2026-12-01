Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181B3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sDfgff1B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5ggIEsJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ple1+2jlr6qLbo0HwQK4waMVGmZf+LCXS2z4D233aOc=; b=sDfgff1BxfYbvg
	Hrz3AZzopNHgcMMyO1NzRncwWU6imGNiRm9RwIf9UAuMAgGqG4PQAPR7WzJsGndQr673qH4OAFl5/
	HZA0KCkfvpnUgGIZwOxXxYgMNWwZut+cuJrFePzVri7IJ5izrDBT24Jp24bXZqbFI+3w359qKF3Al
	thH11GyaDiOtjn+ru2OTFyB/QaT0W13uokUjZ4xGgHaeAC8bNc5His/oGAlo8O6U+snSuY1CDQfny
	UhNkRjLax1rBXCi7ulacXPwEUlyO2VophPCrnse9492IJPi9050LxHI1WPtPCRrBtmPkK7rmjoE+C
	jujNLJBYpT3/0NMy3Xdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4L-00000006EUp-48uJ;
	Tue, 01 Dec 2026 01:54:09 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3m-00000006Ds9-1J8w
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:39 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so101946825e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090012; x=1796694812; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ple1+2jlr6qLbo0HwQK4waMVGmZf+LCXS2z4D233aOc=;
        b=c5ggIEsJuG9PognSWTIK40r1DhOelDDZOcQnlEbfHZVpeTzbCwILi+v3Pwkw714nwx
         92Ngu01YiNMJWp2cOn1MxQ1tHsjMJKnbUNzPvVsvhw1qpFdOKn/T+krU8Ilkn8DJ6t9M
         7Y7hGy7weyDcLC2uUIEDNMiFA0dQNPPmL+Bd6JpT67tgMRTOldiIaJwm6ij/F1Ner4Hw
         1WerMJPAXVVqd1NN0FStevuu4oupjxqSMpk0vp9tPQWIUK+ZLJUwFWe8toG9EVF7kBJk
         C9JpmCeR1rNAtqOV4P0n11rK2XYZNvDV/fEI4fVIJs1n0pi/D+hI+029WXIOIlnsS+xS
         py1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090012; x=1796694812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ple1+2jlr6qLbo0HwQK4waMVGmZf+LCXS2z4D233aOc=;
        b=cjkXCJd0ZlRgtpGSS+heBn1FRj3q7ODuCmCimbL055OWmqy05UM6bJ2uIU3MBPo6FW
         xw85hNL0ILO2GwHPJ+agHzsydkfIlcdoDgbvT4KXBSbRO0V5RPX4DuxGjG1AD62d+3Aj
         vc9DjRwBhh3U5Bmlm+3hComE2ui0HCgMhKBpNF7y1X5B647t3vgRAU1hImTm2cUA1KW3
         LNwA6HuCPYw/pHiZ9B6n352d8n47S6pLpbctvsYqHxfLMLMczbbZ0nVzR0qaXjtX99aW
         5qTgJra6+dCsR8z5UFNaeaf6fhpDiRGxtFeBOu0qyz2DBk978NAft+9Y3hrYDRYGIGsi
         7VVA==
X-Gm-Message-State: APuU4Z+ryMr2+2/7fXcdmQBvVZTxiMg7faqgFseiXCHOrJFNptkt9TSq
	yHiD6/44DfpvDRX3m+L1GwBW0g59y+1sebFeEwViq4pCO5JOSn6gYgEgsenrtVUXk7ugM6oO
X-Gm-Gg: AZFdTZdTfIC1owCves1q33vwvUCLCqTmht7+e3ymgptgnTCKkEjbxDcrT6rL96Y6R5z
	RhVUYATGpipLJQSYn9Kiwr5LQNEuydZbiF7y5I+PJRfyvT6MYFBuTrdUZAf0NBMjVNf9dxZ0G6T
	INo42sCUDZVdiPEMAgQuKSJxUoZfV8Bw5Yl9u5OYCPZhzsSs0TjkmldRzyOHeIVc2R5U/SHWcMs
	XAiPYytI7JW7u+gGdbVT6WUh0Yn4A+x/zxcYPOX0fmDa19ux8HNnc39Io9nvzfpoHCHCW+Vc9hE
	plrz3TRRefUKdl4alvtkFxiPDU76s99JxTBFfNs3hx0BZGIlRSkE5inJxZ5fxVBlt79DfVDegzU
	pxeUoQneXDvUIkydCIUmKrWFkJAUuNcJmdHIAqFmejRDDxS0ZMo5LbHPdxw1oPplrJksT5Rn3Vc
	bai1lH2SIT58Wk3mYSDf+hyBQNGvz2y21XMVCe/tGGhVXmDnSPfNHyIVgjt9WHhcGY9cUdbQ/zb
	1zy9lThll0asvdPAGHHYzGfraYRDPtKga4aavqRRKtq+JopVwtDVM68p2uNSl+MJ51ibXOqvncb
	2JyjfaXqfJJdhv/KU3e+Ve8caaNZjdtjebYEpQ==
X-Received: by 2002:a05:600d:18:b0:4bb:abe2:bbce with SMTP id 5b1f17b1804b1-4bbabe2bcc5mr252481845e9.29.1796090012140;
        Mon, 30 Nov 2026 17:53:32 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:31 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 28/43] arm64: cpufeature: Add capabilities for the page size in use
Date: Tue,  1 Dec 2026 01:52:00 +0000
Message-ID: <20261201015240.1017259-29-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175334_532840_F47C9C3F 
X-CRM114-Status: GOOD (  13.14  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

Add one boot CPU capability per page size, ARM64_USE_PAGE_SIZE_4K,
ARM64_USE_PAGE_SIZE_16K and ARM64_USE_PAGE_SIZE_64K. Exactly one of them
is set, according to PAGE_SIZE, by the new use_page_size() match
function. This lets the alternatives framework patch code, such as
assembly that needs the page shift as an immediate, according to the
page size selected at boot.

The capability descriptions also make the page size in use visible in
the kernel log during boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit fc11b748a3ad8b591f1ae32c8b6f9f607865d06c)
---
 arch/arm64/kernel/cpufeature.c | 25 +++++++++++++++++++++++++
 arch/arm64/tools/cpucaps       |  3 +++
 2 files changed, 28 insertions(+)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 0090ec390cf8..553d30eb1e1a 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -1780,6 +1780,13 @@ static bool has_nv1(const struct arm64_cpu_capabilities *entry, int scope)
 		  is_midr_in_range_list(nv1_ni_list)));
 }
 
+static bool use_page_size(const struct arm64_cpu_capabilities *entry, int scope)
+{
+	return (entry->capability == ARM64_USE_PAGE_SIZE_4K && PAGE_SIZE == SZ_4K) ||
+	       (entry->capability == ARM64_USE_PAGE_SIZE_16K && PAGE_SIZE == SZ_16K) ||
+	       (entry->capability == ARM64_USE_PAGE_SIZE_64K && PAGE_SIZE == SZ_64K);
+}
+
 static bool has_lpa2_at_stage1(u64 mmfr0)
 {
 	unsigned int tgran;
@@ -3112,6 +3119,24 @@ static const struct arm64_cpu_capabilities arm64_features[] = {
 		ARM64_CPUID_FIELDS(ID_AA64ISAR3_EL1, LSUI, IMP)
 	},
 #endif
+	{
+		.desc = "4K page size",
+		.capability = ARM64_USE_PAGE_SIZE_4K,
+		.type = ARM64_CPUCAP_BOOT_CPU_FEATURE,
+		.matches = use_page_size,
+	},
+	{
+		.desc = "16K page size",
+		.capability = ARM64_USE_PAGE_SIZE_16K,
+		.type = ARM64_CPUCAP_BOOT_CPU_FEATURE,
+		.matches = use_page_size,
+	},
+	{
+		.desc = "64K page size",
+		.capability = ARM64_USE_PAGE_SIZE_64K,
+		.type = ARM64_CPUCAP_BOOT_CPU_FEATURE,
+		.matches = use_page_size,
+	},
 	{},
 };
 
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..a3a9f297ae75 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -93,6 +93,9 @@ SPECTRE_BHB
 SSBS
 SVE
 UNMAP_KERNEL_AT_EL0
+USE_PAGE_SIZE_4K
+USE_PAGE_SIZE_16K
+USE_PAGE_SIZE_64K
 WORKAROUND_834220
 WORKAROUND_843419
 WORKAROUND_845719

