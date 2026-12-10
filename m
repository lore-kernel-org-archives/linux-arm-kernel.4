Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FED5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c7SsEIII;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yx9cvhGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=; b=c7SsEIIIhGP1Wr
	ZJ2kyTc+OPxYskixbRN8efL55nkNomzAA0P/yqnCUdwqULiuoa9D1aUAyU8j9BKzv0v1RzojEHeo1
	bsGHbjpG/a3iFIbnFKFp/00xYKPUeaZHs/20F9K94BbWdUKpLy4DTKCrpgSO9Qrj03PuOkNoPEqfZ
	7JakMlNS1ZOBaymodYqSoeeNUUig27TIyWjtMXFe5zYQFfOAONQXG6EaBWKH+qWy6fhT4RzbQPVI0
	Nx3hcrdwjoCiw+oU/Qoy2IrK8G2BQWC14ktlNRU7IKgHfxmL3nP+bgK6D9NNh1hyQr9RpSTJWJy0S
	Q4gD/bENRNdUhPG9XiEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4B-0000000FjJr-2G32;
	Thu, 10 Dec 2026 15:28:19 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg48-0000000FjHd-3MZz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:18 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f0621eec70so19847935ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916496; x=1797521296; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=Yx9cvhGci9pBYWG7eQA/TMogpBTdR3ZGHqT4U0/b1h0mTAE13gMKuvb9F9TbRVMR8S
         3pG/2NNYfzlLkqmHOHpJ64zXBmKaQi/IbKcIbgBqQaL/wr1B/oYSoCX382PUb8Pk+yio
         af6we0yx8zVavdmGBpwW8Z7Cr2QLIUxC4ezn5IrOZuyismEI1foKIMHweaAKlnmFvfAk
         P3Lgqv/+DjsjA2YbSkoRyreeuFDthA7GDAIqUdsxS9Fj/6Qk3JbFmiqNlmVv2TANh14m
         kibK4o7pgSeuwUxPGKkWfZqG3mQsstqpt+dxjFRzmKnG+uGawkPpELGSkhReqSYT/dJ1
         6wGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916496; x=1797521296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=wQkv9GD+a0uBh6GfvfODRzYQeCZmKxmf0HNMCR/Rbm6G8ZGyNyePCNE6NtJYfID3kB
         k3q8RehAYd2/DknxJbHEVHE4n9mNpwfMolBfWCXEXyM2zWlKPCZrOpxtb3xC6CuTUWRs
         ocRPxUpz3lfiEq9jcp5sEpP7AurkA/6TGjIG58Yo+9u01BXeMSbwKOKy0n4gvyZuR03U
         rfeTWj8nOLcMHRCoFXpYa18lbYSXSgI4jBHN7eCnF8ABg/OZJZVHyWIy54SvLSLEyHxo
         MkPemp+b1CyOMVif9t6hCCIxPdFckrNqIcuGsgyLctiUMG0g+nRpy+ggT8NjKvdVk6lD
         ZsXQ==
X-Forwarded-Encrypted: i=1; AL+hErGkhI2MqzkDs1+m+8FQlARofvlQJU0Oa0/Yq5T1214bOxc6rlPgXXxZPRVnyv/w1Sh81HlJ+PC9Hwash2hvh7qM@lists.infradead.org
X-Gm-Message-State: AB4q+uGXYEbDCpm1cSbNtxOC/cvHvOUny0ab/OJxlQCUGu3sIPSOZVWF
	OCDh4YPmVrQTmU4sUhG1xX+vyZ/OzvVYDwOOe79Gzn4FasAGC1CoKpND
X-Gm-Gg: AZFdTZdSbSdVxD7d4VC9SFUs9Fl6IRg7yUcjfJe4x2WlAeJRKasM/NKEmphQDSrf0Tc
	uKhcSJlJnEVntdx8QYZvGO5G4NBmzoVEK/3MMB/zK5zoSUGamKyWD1gJ6Hlfti9dOOANUOWGwTV
	y3xcLgWVLdu+qOPWWq28K7vN55dHLqbd6vrVbls0dEGCUz0BgGyhlyzi0WT3vTACTXGuvt7CgLM
	9/VEwlpyO/0OPYxuk3kX85EtmUSdnGs3e8TlxFWip51zda8BLmWUboPmsmbiHS1TN78fUIOR2fY
	QGOjokdGPujjYJpuosgGr4C/RUSaSEC4x2+WkAsGjykdzewcIdRl/vlfabnoWvi8FyzG3AyIaIZ
	nsslpEHwox2pK6HwwpHbDh7AO7Ss1xl+FuwaxEAt2c8vDPMz61Kl/SY5BZ8BtqFvfBC1bzf/2FQ
	l15vbVcAMbmR7PU8h341aLGK1PVZnodEh/fY13/NfW5HEP3kxpBa6GzT2TxyWki33GigwdMdpE/
	D1KNVw+5CMY5RFHoDgpOAd/nvC9KGxfgInvlnzsDiwZw1n91fhBbvoF7E0JKYOeEnHgglyII6jp
	GhE9V5J7ld1cum4+Mgk6SQw=
X-Received: by 2002:a17:903:350c:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f42c54e7dbmr74670515ad.31.1796916495951;
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Thu, 10 Dec 2026 23:27:27 +0800
Message-ID: <20261210152731.95070-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072816_850624_FD420694 
X-CRM114-Status: UNSURE (   9.01  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82cef..bea5ebb5ac874 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -331,6 +331,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.47.3


