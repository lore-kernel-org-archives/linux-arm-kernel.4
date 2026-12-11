Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDE5606A684
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C//4jV8d;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DFXxLYWD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ACBbWjRs090rRLs0mJy4TatQ11PM5ZCv/Gq7hck7rgs=; b=C//4jV8dUQb0dCQ8bJu0DYUNIT
	/5FlheRnVhUJo91jNuo/u0QwH0Zj7eDh1QL47D9B5E3LfH2c2larIM8OFLv3DWOky61l+fCOC0ZNr
	WNZASeec/sBKoXphd4uoVCwsqx39Ouh46zBNrNP5T88SK86ZHRZ8DkOlQjTfVKk6G/kHxAQ9y/16v
	L+z8l9LeAyKOb3RA6sN4RMrbTLA2C7u5o7jIc6E3wrKinSPi+FJPSruhJJiSFcaYBdacUjtA5j8Nl
	ryKtjUywWLcCMjJSXqQH2CJGSMiIXG2uwLx3fLmJ2fd85xejnEqx+hOwZfTAqbmB0x6TWCpCRBESt
	UvwtJOdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwS8-000000007xR-1LLV;
	Fri, 11 Dec 2026 08:58:08 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwS5-000000007x6-1WTv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:58:06 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709551f9a;
	Fri, 11 Dec 2026 16:58:01 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: mxs-dcp - initialize queues before requesting IRQs
Date: Fri, 11 Dec 2026 16:57:58 +0800
Message-ID: <20261211085759.495219-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26452da8003a1kunmda9654f8ce24b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSxhMVkNLT08eTE9MQkIaSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=DFXxLYWDbcjniu2w6upjmFvr/clx2UuFzQyhEkLopOW3+ArJ2jEcBdsuIlRHSPLXiL+VIpT4fuYI4mqBSvQ8qZOPvzooQT3D2I3L92SYrMt2qmypyWFinHw5Xw0CH4riOUVmRIWGWYSSZztdJuzvN+RqbAEBi5rt2VuP3r9INps=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ACBbWjRs090rRLs0mJy4TatQ11PM5ZCv/Gq7hck7rgs=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_005805_846901_9D408B7E 
X-CRM114-Status: GOOD (  13.58  )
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

mxs_dcp_probe() calls devm_request_irq() for both interrupt lines before
the per-channel spinlocks and completions are initialized. The lines are
started by request_irq() and mxs_dcp_irq() completes
sdcp->completion[chan] whenever the matching MXS_DCP_STAT bit is set, so
an interrupt pending at probe time runs complete() on a zero-initialized
completion and dereferences a bogus wait list in hardirq context.

The pending status can be left by the bootloader, by kexec, or by a
previous user of the block: the driver resets the block and clears
MXS_DCP_STAT only after it has requested the interrupts.

Initialize the per-channel state before the interrupts are published.

Fixes: 15b59e7c3733f90ff1f7dd66ad77ae1c90bcdff5 ("crypto: mxs - Add Freescale MXS DCP driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/crypto/mxs-dcp.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
out-of-tree (its Kconfig symbol depends on ARCH_MXS/ARCH_MXC), bound to a
virtual platform device with two IRQs, and one interrupt was injected in
the window after the first devm_request_irq(). Before the patch the guest
reports "BUG: KASAN: out-of-bounds in complete+0x5f/0xe0" with
mxs_dcp_irq() on the stack (3/3 runs); after the patch the same run
produces no splat and the probe completes. Builds with W=1 and default
options are warning-free.


diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 479fdaba8337..db14d7817c0a 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1085,6 +1085,11 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (IS_ERR(sdcp->base))
 		return PTR_ERR(sdcp->base);
 
+	for (i = 0; i < DCP_MAX_CHANS; i++) {
+		spin_lock_init(&sdcp->lock[i]);
+		init_completion(&sdcp->completion[i]);
+		crypto_init_queue(&sdcp->queue[i], 50);
+	}
 
 	ret = devm_request_irq(dev, dcp_vmi_irq, mxs_dcp_irq, 0,
 			       "dcp-vmi-irq", sdcp);
@@ -1142,12 +1147,6 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, sdcp);
 
-	for (i = 0; i < DCP_MAX_CHANS; i++) {
-		spin_lock_init(&sdcp->lock[i]);
-		init_completion(&sdcp->completion[i]);
-		crypto_init_queue(&sdcp->queue[i], 50);
-	}
-
 	/* Create the SHA and AES handler threads. */
 	sdcp->thread[DCP_CHAN_HASH_SHA] = kthread_run(dcp_chan_thread_sha,
 						      NULL, "mxs_dcp_chan/sha");
-- 
2.43.0


