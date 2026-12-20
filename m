Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B53606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LX8cO65I;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=MxcsYKVP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iYBlLWfseWt8CiZ8nt9Txn/rX5iXymbtUqMm/yNoOMg=; b=LX8cO65IeEPnV8NR+uQzFAcIro
	/Tz+WWE0mkEnOiVe+hggI1JBlaVpkvXJLvQc7kPo6cpzIIreADVZ9bu2aP+a6lXvoki3ix4wlImKX
	OmLjuOY1dywmSKUKRs6JwfDJUaB0xN7FeNDXE95NSOX9pMH5qNCGzu6iuZZmYlU0A60el/iL/Th9e
	5ndZynvb1JDOVALyp429lDv9VeiB5wZ68xM8FbBvX9xwEmjhDSbwmvWo2jNCts45h5sYClJ/iLHeD
	dZcy+XnpcrZiRpJp3g6W7i1siwF2TY2qQeh1Iq0EhmJtffU34WZIrCuUosVEy3ihMLvBER/A/nPCp
	fckUoxHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE7H-000000063Je-1Fpl;
	Sun, 20 Dec 2026 10:26:11 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfE7D-000000063JJ-2reZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:26:09 +0000
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190e988c;
	Sun, 20 Dec 2026 18:25:57 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Russell King <linux@armlinux.org.uk>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: sunxi: mc_smp: Use readl_poll_timeout_atomic() under boot_lock
Date: Sun, 20 Dec 2026 19:25:56 +0900
Message-Id: <20261220102556.4082589-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa292fc97fb03a1kunm9c35f055abaeb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkJNVkgZSksZSEMeGRoeSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=MxcsYKVPmsA0z0d6xySbc4jRlh9DPG33CmOCWJr3Dz61FBZ2WCBH9RuOcaANTJ+Wl/14q71ouqoBmmcO9umpZzm+Wb8FO8CQGoXbCidKlsyjl/0A8LoUlwm31lscX+O9PJX4v+ENOrHLI6Ua2lPYbcYTm6RpQgqT28Phqln09J0=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=iYBlLWfseWt8CiZ8nt9Txn/rX5iXymbtUqMm/yNoOMg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_022608_038422_C367E2FB 
X-CRM114-Status: UNSURE (   8.89  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sunxi_mc_smp_cpu_kill() acquires boot_lock with spin_lock_irq() and then
calls readl_poll_timeout() with a non-zero sleep interval (POLL_USEC =
100 us) while waiting for cluster L2 WFI. Because readl_poll_timeout()
sleeps via usleep_range(), calling it while holding a spinlock with
interrupts disabled triggers a sleeping-in-atomic bug.

Use readl_poll_timeout_atomic() instead, since boot_lock must remain
held to serialize cluster power-down against concurrent secondary CPU
bring-up.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=arm sunxi_defconfig W=1 build of
arch/arm/mach-sunxi/mc_smp.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 7cbea6327e76 ("ARM: sun9i: smp: Support CPU/cluster power down and hotplugging for cpu1~7")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 arch/arm/mach-sunxi/mc_smp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mach-sunxi/mc_smp.c b/arch/arm/mach-sunxi/mc_smp.c
index 277f6aa8e6c25..084551aa08ae0 100644
--- a/arch/arm/mach-sunxi/mc_smp.c
+++ b/arch/arm/mach-sunxi/mc_smp.c
@@ -581,9 +581,9 @@ static int sunxi_mc_smp_cpu_kill(unsigned int l_cpu)
 		goto out;
 
 	/* wait for cluster L2 WFI */
-	ret = readl_poll_timeout(cpucfg_base + CPUCFG_CX_STATUS(cluster), reg,
-				 reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
-				 POLL_USEC, TIMEOUT_USEC);
+	ret = readl_poll_timeout_atomic(cpucfg_base + CPUCFG_CX_STATUS(cluster),
+					reg, reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
+					POLL_USEC, TIMEOUT_USEC);
 	if (ret) {
 		/*
 		 * Ignore timeout on the cluster. Leaving the cluster on
-- 
2.34.1


