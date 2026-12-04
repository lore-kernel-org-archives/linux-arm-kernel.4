Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE68606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uutMl2FU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYCuNJFP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=; b=uutMl2FUFlpbAs
	DFvGNKN6Ej0KcnJJzCaCb56Ld1sgs4Z4hVrMqt7VLJzBSbg3FHCCRjGHTOujhKtdZQ6Sk9ocvGI43
	yQG+D0iIeBLH9amlmd5FiQRbGLqAU7XkU5Czu9lXHqWJKJVVS5FNG5Q190gpbH2V0N0Pl0hVBGa5o
	y8932/Cc7qbHwTtuks1xeiaSvvyHOK4pcPhAbkDxVCAz7bS+K53Af45/pDvpniSoCvrOWyeig0Qj7
	lxpncPajwCxViVYvU0ik1KN41Efnoey7zCE6b7IYVAbf+bXb21shBg/UZLAgUYJSDaxxy/NJUAMS4
	RG2GGwa56T5KztSnydBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHew-0000000GIVZ-3x97;
	Fri, 04 Dec 2026 01:00:22 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHer-0000000GIRS-20sO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 01:00:21 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f1a4443407so2930155ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 17:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346016; x=1796950816; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=TYCuNJFPSQmDdZRHduZpFueTRIV1C7EJsg47oiAtX7c3b7cgGIAw8LxoprVbF9hnl/
         lNaiBzqQpH0csm1FV2SbYghX7prGLQGYsOQX5tJzmfOYPo5dC0Nd12F6R0gNt/TSttae
         /qaninTxeHekzGqaGc86X5nokjsGL7BMt36BnZAsPOVLL4Un6+A4sfgdaHNC9XpuKd7A
         GmRg4n+qj2yWL63m6mvpnrkcz+BUbqtq1Pbe0phC0d3pccCo/gDx1d5YqZe9RUQvvJhI
         4PzcDhTm1EIapYy5o6+4wca+6hVkV+ei3xCUat1g/IN4UwdjJCJ2gRQl5J5zTmgnzNFA
         7piA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346016; x=1796950816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=qMAxgw7yJrY0jdgryDbgmS1kDz8KvaL6fq2phi+nGCeZpH5n8M2KiLhQPYOpcOG3MF
         uvGNN+5KId6qnu71pzKQBzrG38NBSVL4yHBh6jVE+hTSxkIUfkCdABLDqp97nLCBTyLd
         0qtUWwTW4F7+1Vz+x/v86tX8z4fjhVatPJcdtM+55uXWgYmXcJduyBf411RZg02rRtsf
         PIArP4AaCmHJxSHLv6B8xmwg08LRU5EEatfzO6PVbJIXRl8rkJmEgjBLo2/JL26AfNPH
         QhXEDsstKzs0Doxwfn/xPqwHndNmc4OVGD84hxT3QGOn71ADPGfZ5KX5mv9EYeCgq28i
         nAvw==
X-Forwarded-Encrypted: i=1; AL+hErGKUeYngei6X15bJQErW6vU9/BF2NrMKdectaku1ufAVyCvDw7wGX0vKMWC6OhhVh8FWfRH0f+13MzrxFhtyZTr@lists.infradead.org
X-Gm-Message-State: APuU4Z9TiOhakfLUvAtvUOqM1imNtntoiGOxuFJL973+xFn2K7zCrQoE
	4vcojPZeC5AivXAkpGey+xPAEemZdqj2Xgh6xw+l+z5puL2+beq1WQ3S
X-Gm-Gg: AZFdTZfifDAyeVhSM8iHJ75IU9GnNuE2nzonGNZQL9K8exOAML7POazqsPY5PvS8FOp
	QWhCeLNjBrB5ILC6xbEN3Vjlobm/lWogJKg/LpLbgXS6EIw4rTrjsxpTLl7CL4lG7w2aAJgrNQG
	WYwyObqvy1oO6z8m1qoIT1MqhOyeUwLBCqmNKAbHttUDJhjdsScwz5nPs8QzymNfAWPbQ1p793E
	CHQ8Jbkm5Az0qQ1sNAPQoZylVoURMnlo4rh+FxH61RaGvlGWqwdWqCCXESF0pAEPY9LYEUv3iYT
	lOr0uLvvqaG/CeRhFk6GIOhrE5DLQKPEJkvQonRgQD0f45/07KYgGH2czFRJZEPjMfa+BWZZl7J
	fFb5YJE4Ga5NMMBqxpMJIVs5tPFTTGfJZSuAEZftvn74de07rRg7vi/F486SuaANxfTIYEFssDz
	7XeGgBM9GJ+kxL/1KFy1ClJ8VcF7nfyK61RNpmyw9ODuTDtfczfMIn5Ktt7jSwJNTl3PLMPPj41
	PUSDZs5iN0V89UvNrnu1n7mnXvlIH224gd+G8LBE9bO2kpyHAdwDOfZsGknDHcUsG29JDLjMX+d
	FLrbQRPHkK+fwhaW3XxOxdKoPxT3GGXKKhMbzhrEJMHgbtr1/FwgUJ+QkJ4=
X-Received: by 2002:a17:903:234f:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f1ba142861mr3146165ad.10.1796346016311;
        Thu, 03 Dec 2026 17:00:16 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:15 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Fri,  4 Dec 2026 08:59:04 +0800
Message-ID: <20261204005905.29740-9-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_170017_526577_C3BA809D 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b..704713ad96 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.47.3


