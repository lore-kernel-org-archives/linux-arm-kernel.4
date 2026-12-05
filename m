Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4660606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 15:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jwfyOkpv;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kx+nokcO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B3KIc32cplVEhMGPZHVyBVJ+CAs1F9y/f4M0t2mXyIw=; b=jwfyOkpvIpju+tVX1eDetW6D+R
	+3Gyq1I9vvSugcBkR9yTq34cBYXoOAMTjP/hQ9G2e44WArO0PtDbo1XNe2B+SeYCxSBrbsDq4DQdb
	G4nQDFbo2xDqRh0Kjf9gVspgRJY511bxj9jCBeXgIboy9IcvSFwtZy3xmmTOgOCs5rLpCFHJpzyPQ
	pQiXqM7VJ02g01Zl0wYn6MfGkOj8UJc/TFT1W27X4JuiR+XzM/d/vI1nN2e1Ssp2FyxdaEcRCXTGj
	frhvFA+ZaBaQYchvmKak1NCTdx0JiBdPWYNOVFulkQnYTx92HTqbfRSAoWHUqYYSP3wCZ5Glx7KCP
	U/m+0Sqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrsM-00000002bsk-04TK;
	Sat, 05 Dec 2026 15:40:38 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrsE-00000002bmL-20yv
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 15:40:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=B3KIc32cplVEhMG
	PZHVyBVJ+CAs1F9y/f4M0t2mXyIw=; b=Kx+nokcOkPLF0hIklY6YiA554/91FPb
	WN8D7mTIl4864G2Ul+Fkq3pwHaGuxJMOdzF3lc7giS8yS8+DHi8qMv72Ap2hSxQd
	t8IP/1MfqBSqfGhcYO7fKXe3BlkCsB+rjWQ4tckjw6z9gQpCvw3pvjHT/1LJ7Sbh
	eQc6OX1zT0cc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZzlXMBRrYH4nMw--.1996S2;
	Sat, 05 Dec 2026 23:40:07 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] Add AiLian MR-DHV3 board (Allwinner V3s) with SPI NAND
Date: Sat,  5 Dec 2026 23:40:00 +0800
Message-Id: <20261205154002.13537-1-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
X-CM-TRANSID: _____wB3ZzlXMBRrYH4nMw--.1996S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU7EfODUUUU
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BcBnGsUMFffAQAA3k
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_074031_013063_57C21B46 
X-CRM114-Status: UNSURE (   5.84  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Add DT support for the AiLian MR-DHV3 V1.0 (Allwinner V3s) board with onboard W25N01G SPI NAND

Changes in v2: 
- Include board hardware details in the commit messages
  (PCB silkscreen, SoC, SPI NAND, UART0) as requested by Chen-Yu.

Patch 1 adds the ailian vendor prefix and board compatible binding. 
Patch 2 adds the board device tree.

Tested on MR-DHV3 hardware.




