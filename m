Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EED1606A6B4
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FaCYXdvX;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AD4QQCUQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zU8YfehPg/cfhuSjEk8gMSP68qDRthnbnbnhmF37vl4=; b=FaCYXdvXwC44I6
	3cQmpQAmfRYx8kL06ubdJKyil3LphAHs2iTT7GHXwXU6U6/XuhMCvH/pPQg/BWyakKjEn2/Ld3whH
	uQGDRvPFEGnxX3D6AN9O62Uz1dpCOsw/2tGBUgmZ1aXJRqo15EMu5VsvL4vI3tLdUJ9Jk041sXPz8
	Z6FPSlQDlRd9b6Ypzf9Bg6P8JjZMm3N+9yoDlAbAxDi3eUEPnVDecG/57McaHshJA8FrEIVQ6Guc1
	/94U4DBQwUvUCzuJkJs5nE66k57rdnD7bXlpypaHXRh4An+hTBLpCvqhsIXmxUAKiWFZDGiP6JBYr
	El5Gn4xnKRn9grrxdIeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbciC-0000000Eqw5-0xQl;
	Thu, 10 Dec 2026 11:53:24 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbci0-0000000Eqne-3ybQ;
	Thu, 10 Dec 2026 11:53:14 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7075796f9;
	Thu, 10 Dec 2026 19:53:08 +0800 (GMT+08:00)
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
Subject: [PATCH 2/3] dmaengine: pxa: Fix potential stale OF controller on unbind
Date: Thu, 10 Dec 2026 19:52:55 +0800
Message-Id: <20261210115256.122293-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
References: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fccd43303a2kunm06f844f580610
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUxCVktOT0lITUkaTU1IT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=AD4QQCUQgABGSyxvdAcsQDIX7Wl/MLfxXIldJOonog3XPmyaPONcqPKSZHW6ahKUl1z66uhX0KqdrH/Rno0OslqSkfGKCEf1HLUgvOs3QilrzwUSTkQqQUyHHFerISL57BhipyiI9z8hv+a+6WkioDcvBg0Tdu25zBKSz1nOzMQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=zU8YfehPg/cfhuSjEk8gMSP68qDRthnbnbnhmF37vl4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035313_249078_225420D4 
X-CRM114-Status: UNSURE (   7.85  )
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pxad_remove() releases the channels but leaves the OF DMA controller
registered with the device as its callback data. Unregister the OF
controller before tearing down the channels.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: a57e16cf0333 ("dmaengine: pxa: add pxa dmaengine driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/pxa_dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/pxa_dma.c b/drivers/dma/pxa_dma.c
index bf03009bb966..1bfe4973cb1e 100644
--- a/drivers/dma/pxa_dma.c
+++ b/drivers/dma/pxa_dma.c
@@ -1224,6 +1224,9 @@ static void pxad_remove(struct platform_device *op)
 {
 	struct pxad_device *pdev = platform_get_drvdata(op);
 
+	if (op->dev.of_node)
+		of_dma_controller_free(op->dev.of_node);
+
 	pxad_cleanup_debugfs(pdev);
 	pxad_free_channels(&pdev->slave);
 }

