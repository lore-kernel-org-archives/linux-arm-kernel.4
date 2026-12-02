Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6909C606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QAX2ideY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeIN5jBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=; b=QAX2ideY0ldJYg
	OH6M8jmn3R6LKugDB0dKYSsNJ5/5DSZK/L1/AlqrVVAeCXIbQYZT4yescKdfmFwesn9ZcPeuCriox
	Qza+4VEzUxAi5zWSCt6JOefT+hheupBoR3lwfqxlq2gKwFIXl1X5g9t+bqkSOYxZI5Bthfx9BHkMM
	OiDXUnu4yi02vzNP0m3h6GwAht7+F/no+MiSK8dW9w3rRz0rNFOUrTa0j6wlnD7j47noimmD0yJoM
	VGAxxlFS9EUxe21kH8ih9YD4vxXfF5BW96Rg0lArvW7kt+mxjHPj+RX5OdurNMGguK8ssTFSSxb7F
	j7NQKju+FK/eijn/OKzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfk4-0000000Af42-3Rge;
	Wed, 02 Dec 2026 08:31:08 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfk1-0000000Af1S-0eX6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:31:07 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so4525667a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 00:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200264; x=1796805064; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=XeIN5jBknNnL8pijUTUTSOWk68MiHj6qXu4wlPi6gbXL9dcWqsIoICzQfIE+KcvVmE
         c1wlbL7R/URgUUFdl2jx6zWk6wDWFiKMyAH05Efrf+mjzpw7lspvq7G/bCGQSxa86kvs
         LucZRkNqmlycOZgHZREXnM4zJbk8qQJ8AXAMXAvSib/kv7Mn9tJxohE0Bmztkt6lYvF2
         G55eEIwUDgd2aynRoFBaOq16gdnz78rXZ2GeHDscZyL4rdYmKJhtAAfj8dlw+0aDc25Q
         OHIyMpuITXQf/2hBYFvo2g8O8V5KiNkBS+3/SMYTZqfAinphSevKf23tH8M5ZHTDg/9q
         Qrxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200264; x=1796805064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=UMU2ZpBIQ8rS7JvknaZxAfdKDiUSkJaj5j1mzyTkko1/OOB50CGlWyaWQxmuX03HNO
         L8EqxW5fVLrIgsu5pEvd7KnvNtJPGT+zw6F9m/2wZ4/i6jBGlUbafaTb6ZY+ab751SGn
         0nk3vY4efXZC089sPS6CNWZCSIyHyPpJbB4lDq063PZthiWnU7Z9hgpw2v4JJotwpo72
         Che4TuLhJpcuLX+e6bfMF8XxnBsne0RTJ1XL4gxB7ecNpyTAMwubrhTfkEtNuNPlSGat
         6CaMsh9AMYe7gcRSaXEE6vfD6OzE87lyR4dIJtKfGTM8lgSeUs2vSeOUFVacDIbJn2d9
         dQHA==
X-Forwarded-Encrypted: i=1; AL+hErGlWA1FC3MGFu5hptQqYvmoKgBQz23Hk2niMgVZirFP7ZDhv0AgZ3UCOblf2foYZTYz0P3Ta2jfyt3/5FUwQ+Ua@lists.infradead.org
X-Gm-Message-State: APuU4Z/tOcbRz0B1/fNGncT1Mn6QzaTOHqivAvIvFa5sQ6l0Gzw9/3Xt
	azIdv6foLVEtDNlxc9s+74TREjGTM2oUQiWChFSY+gQwmlMeoYgWdlSf
X-Gm-Gg: AZFdTZcjz4BLfgiRae0BiwI/gFYVeu/V0gIUYGn0IVp/QZDCQ8lNSEgJQ6S6DKDfUdY
	IeB5cl6RJCDb2QxbcxTAdBhzOLw3ZQL0KgViCSHQE4TfS8jPnAklZ32NM+w54bkLlQWDcxtL3oT
	u8LEM5H6xx4ZND+CijQAzwx5aE6LTHOnQwK3cTukGicmSQoy1a0ENawUOisvQtAwpBDbsiGAH1a
	Uv0umPQgaDFhaXD+7y7bYxMcFn4wcv2f8M3ly2i6JNBESQeNfoJJ2u8F6keeTustYvIv2M6Cb/Z
	2Ach2pRlVDJE70XVlH301BWkBRQ8c4N2ezJwRhcuZmehgQfpoo+CeG05kB687/bRgZRfmPB9zy/
	qLrSrCTNogKEj1ixmf3q0qT6rc/7BRG8GVcBKwFLa6gSs9IGXq1rNOYMjOx2sc1QOy+a1ZORdWi
	Ol7mq8wsUrlTHZ9piN7Hwt6IVqXEKaTSDoFp5ui1SM15wRYeBmviyM62vQkVax/mVMXj+O6Bg3y
	KQS1Y6UAomWgbzV5Z+DGSYmSP5WZCDEhF7vxjfC8YbBFwO0MQzYaojil63vAYRFi7UHymITc7c7
	uGKcQHIxaYDyalCnuSNbvg1l/RW/NGKXzvy1+Q==
X-Received: by 2002:a17:90b:390c:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b41c9beafamr37842998a91.66.1796200264254;
        Wed, 02 Dec 2026 00:31:04 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.31.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 3/3] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Wed,  2 Dec 2026 16:30:46 +0800
Message-ID: <20261202083046.13304-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003105_401863_32ECEA2E 
X-CRM114-Status: GOOD (  10.58  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add PMUv3 device table entries and event mapping initializers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..42f043444c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1613,6 +1616,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "cavium,thunder-pmu",	.data = armv8_cavium_thunder_pmu_init},
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
-- 
2.54.0

