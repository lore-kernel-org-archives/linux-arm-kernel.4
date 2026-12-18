Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C485606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ERtp9rQ4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dnw3h2V6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qbITOtYUxJJCDBG4JjtcvIEFVW3y7G1Olqwqk5n0is0=; b=ERtp9rQ4Ql/eVykxextEMXcYI5
	lWeMahNexHcNjfhZAPtfolDOA7pMBzpyzsCdQkErnlul57vi+acux0yr72s7qQqbPigSaEQuJb9a8
	hQyWHI2vPlclaDykAgvt+/fLqh04bEHeuMFeIoPNdWJzSzVL7t13vYa02OYr+Cc28qAyYcGAFVCeW
	JEzP6UbB5ITDQZL2UmKmFZwpl5ME9bmsURH2zlsxObc0v5rij7GrysyM3vSdsn4JTjg+lc+69d5ZH
	ec3pl2eIwTlbQAgvf8gqd6nX+BX/URagcBuayIkn/LG3Asb29A+A2M6Ix+hJM1148neqK5IlzPOCR
	3k6FMj+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNtu-0000000131q-2aaN;
	Fri, 18 Dec 2026 02:40:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNtt-0000000131k-3BW0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 02:40:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6017743391;
	Fri, 18 Dec 2026 02:40:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD601F000D9;
	Fri, 18 Dec 2026 02:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561653;
	bh=qbITOtYUxJJCDBG4JjtcvIEFVW3y7G1Olqwqk5n0is0=;
	h=From:To:Cc:Subject:Date;
	b=Dnw3h2V6F/SnlptotxyEvW6rdqz0Sm8JSEWYt585U0dnBqCMhHhf5LpOYchZMGsfh
	 xPpjVd4QgX+POd+3qxhGyuOvHZVw4CM1we3CS2XhE7XWx3llR0yfjEIGOeVMJ3y8o+
	 O3Sn1eLZqsaIfcRjH7kSrda5rTVgNvm/F/7pKOlxhDyi+mQlGYIoEnMSFeEpZfI/N5
	 sMwYRXlD6Dc4K317kfLIclITX7+FRqT4z4VChAq5BlyGif9L+qlhIa3AMP35fRQDMj
	 ngQsUmmMITnGUo+z4tXXtTxaYA0KZZANCWeHbHBC+3wnQfnYo7qa6Q131agG6E7oX1
	 FoWfjGBiPv2mA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>,
	soc@kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
Date: Fri, 18 Dec 2026 10:20:26 +0800
Message-ID: <20261218022026.22943-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend ARCH_BERLIN to cover Synaptics arm64 SoCs.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
Hi Arnd,

This patch is the only one patch for berlin SoC series this window, so
I sent it to you directly rather than via. the Pull Requst, could you
please merge it.

Thanks in advance,
Jisheng

 arch/arm64/Kconfig.platforms | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..b830161fe68b 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -108,13 +108,13 @@ config ARCH_BRCMSTB
 endif
 
 config ARCH_BERLIN
-	bool "Marvell Berlin SoC Family"
+	bool "Synaptics/Marvell Berlin SoC Family"
 	select DW_APB_ICTL
 	select DW_APB_TIMER_OF
 	select GPIOLIB
 	select PINCTRL
 	help
-	  This enables support for Marvell Berlin SoC Family
+	  This enables support for Synaptics SoCs or Marvell Berlin SoC Family
 
 config ARCH_BITMAIN
 	bool "Bitmain SoC Platforms"
-- 
2.55.0


