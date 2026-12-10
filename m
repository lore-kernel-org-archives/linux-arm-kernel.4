Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0888F606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2x0R793J;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dBtj2adM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=12NsDW/4LOAZsfenk6ZnC4TVSDJyJpNRKzs1uEfhB0s=; b=2x0R793JTs2RNxfr9CYXrbXmk/
	wmUZFJyZV0MJA8rMrQO9uG4AsUVFrhhv3IFYk5JMH1XScOvOo/HgQlY9JbUXVozRjRMoy3O2+6fOc
	slFxSOvcelUnW9HF+a8qn01rOrbQwJzyQuWSAOr+mUaoOKMipCsQ6gmv0NHveYQiGi1oyaioWPOkL
	AE7krrh4fvvUmgdr9Ma3G5qhRNpBOc1fRn3abyDXfFuPX2mqUxj8vLMTEoPrbTLalce3be7xfbSOY
	7U8U9PU/0NgCL61ChHogOZm1Nl+ezV1b93UrTRge3fJj7xHLSkKfbZ84QO3a6HavAMhiVEj5I9SeN
	DfFlwUKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbci3-0000000Eqqo-3F8J;
	Thu, 10 Dec 2026 11:53:15 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbchy-0000000Eqm4-1QUv;
	Thu, 10 Dec 2026 11:53:11 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707578d22;
	Thu, 10 Dec 2026 19:52:59 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	daniel@zonque.org,
	haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr,
	amelie.delaunay@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 0/3] dmaengine: Unregister OF DMA controllers on teardown
Date: Thu, 10 Dec 2026 19:52:53 +0800
Message-Id: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fccb09d03a2kunm06f844f5805f7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSEpMVk4eGUkYH01MSh0YSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=dBtj2adMQrmeS0Hlv0XnBNLhJI88v1o1JJw5kzr/IvZ5lEY/8p+kW2fNUUJztRpJ8LqY6/UzYKjyEvOPMtmFcg/LECzYqjfGWckyiLJ7iPpslGsCk25woTogUr2bAxIXwDG4N6ea13mqhHZ40QOnvuVD74iuzgZcO54HyyVhRLQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=12NsDW/4LOAZsfenk6ZnC4TVSDJyJpNRKzs1uEfhB0s=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035310_903787_1A213B86 
X-CRM114-Status: UNSURE (   4.55  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Withdraw the BCM2835, PXA and STM32 DMA3 OF controllers before releasing
the channel data used by their callbacks.

Guangshuo Li (3):
  dmaengine: bcm2835: Unregister the OF DMA controller on teardown
  dmaengine: pxa: Fix potential stale OF controller on unbind
  dmaengine: stm32-dma3: Unregister the OF DMA controller on removal

 drivers/dma/bcm2835-dma.c      | 5 ++++-
 drivers/dma/pxa_dma.c          | 3 +++
 drivers/dma/stm32/stm32-dma3.c | 1 +
 3 files changed, 8 insertions(+), 1 deletion(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

