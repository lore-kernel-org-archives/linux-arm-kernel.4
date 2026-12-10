Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8587606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ZoA4Atd;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UoH9sOvS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wUZWsKN2OVI72bANE5Vf9bMn5dUMvFonKuoePQazXzs=; b=3ZoA4Atdf6ZcFd
	buWGMdV5oWTIVehHjmEVzi5Nve5WXRSICED7C4y6UpUXzcFi54k2XvCZBNBIy6Cs7UOg7Y+fXMIUG
	s2oFx86D1AqaqvrvbmC59Y1FatJpMMRM8SvwwL+ZNbm4Q6NVCOElnCrVl1mclDm2vbRhUnKNzJupm
	GeP6+ObFSnlpeEweKRPIGmnZVt8WcUqZePsCrSrAXrJxkOWpf9EFNtEmp+oMETbmhB6onNOu5hVoe
	/3v451QX2LXChgDnuPcM6lPzO2wX0PsYJx6T1hb5YDvxhQNFcn2O47tY13z/Ot9DQzaE7ReC1JiKH
	MDbvOF+pPa4vo1gdUh0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdtc-0000000FBcQ-2Y29;
	Thu, 10 Dec 2026 13:09:16 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdtW-0000000FBUZ-1QOK;
	Thu, 10 Dec 2026 13:09:11 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707726461;
	Thu, 10 Dec 2026 21:09:06 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	florian.fainelli@broadcom.com,
	rjui@broadcom.com,
	sbranden@broadcom.com,
	mturquette@baylibre.com,
	eric@anholt.net,
	swarren@wwwdotorg.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 2/2] clk: bcm2835: Disable manual unbind of the CPRMAN driver
Date: Thu, 10 Dec 2026 21:09:01 +0800
Message-ID: <20261210130901.211298-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa260125f2e03a1kunmfeb2d5729482b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSUNNVhhPGRhNHklPH0kZGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=UoH9sOvS9hEeID4a07UOc5XWYl/F0WWOSlqvyguAo5Eepam/kTinucofjeEwYwduSGLdl++xQTuBHwvEYitkC8+5qSkRajdLhexHcs1bc70+mKY+8lBOvUYwHojt7m4lyo3awBKERhV70++UB301bRXFQWbakVTDaRYG+fYJoQ0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=wUZWsKN2OVI72bANE5Vf9bMn5dUMvFonKuoePQazXzs=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050910_602255_855103D3 
X-CRM114-Status: UNSURE (   9.56  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CPRMAN driver leaves the OF clock provider and gate clocks
registered on unbind. The provider then refers to freed onecell data
and the gates lose their register mapping.

Keep this built-in driver bound by suppressing the sysfs bind and
unbind attributes.

Fixes: 41691b8862e2 ("clk: bcm2835: Add support for programming the audio domain clocks")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/bcm/clk-bcm2835.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/bcm/clk-bcm2835.c b/drivers/clk/bcm/clk-bcm2835.c
index ec30ca626cd4..76b0b59d5a4a 100644
--- a/drivers/clk/bcm/clk-bcm2835.c
+++ b/drivers/clk/bcm/clk-bcm2835.c
@@ -2361,6 +2361,7 @@ static struct platform_driver bcm2835_clk_driver = {
 	.driver = {
 		.name = "bcm2835-clk",
 		.of_match_table = bcm2835_clk_of_match,
+		.suppress_bind_attrs = true,
 	},
 	.probe          = bcm2835_clk_probe,
 };

