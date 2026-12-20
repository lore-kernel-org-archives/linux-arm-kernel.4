Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050C4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V4Lr4aSn;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=LGOrdEkb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F0ILyYA6M3yuXM2tS9zuMnsThuPr3tA3bQVbhOjbsC4=; b=V4Lr4aSnfqfLcu2nOzjcugvQkJ
	RpdkL1VwdOnOajSox0pBUQJn7S0WOpuFy0tlETgxFgEGR8SRBTqZlw+40wl+fHfD02bEi+8wpFgkz
	yerLJK9dxJ6PFo2QNa6e6RA2WtaTRSu4v1wjiCwCh4DqmXvqDsAumBNyfjo1L8kMZEBkx7+8Mt5XY
	cDMj45LN4eEe5memAPCW+za63kX7TxAKkDLI3okyaCAY9AqUfIRmoeNa4jgweXTp6zbj0EDAwPT1s
	+LNjNYedpYrmo8OlbGkLCaEmFnX7vfDyBjGX3xZCPvzBnT4PPTqY+w5MBmTvSPGoSXAfxgJQ8SuiT
	Ojqj2ryg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGrc-00000006DwS-25LS;
	Sun, 20 Dec 2026 13:22:12 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGrY-00000006DvZ-1PyP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 13:22:11 +0000
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192359da;
	Sun, 20 Dec 2026 21:22:00 +0800 (GMT+08:00)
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
Subject: [PATCH v2] ARM: sunxi: mc_smp: Drop boot_lock while polling for cluster L2 WFI
Date: Sun, 20 Dec 2026 22:21:58 +0900
Message-Id: <20261220132158.4162926-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2939dc5a503a1kunm6a2c3a03b3f34
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUhNVh5DSU9MGUoYGkwYSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=LGOrdEkbH+HTSrXlJg2SiWMrBLoftwntn0nAyYsjIjselUD49htgbTSIxuOF18pXCmlIXLwjAQeGnaC5EM+FwwYk4EERd3w/l6Lm9lKE14MsiVw5yltHWquSmwyZGfTJiSN+wLO4M7jZYR2LbxNP0xMQwtjUU4AJY8xjEbnZneY=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=F0ILyYA6M3yuXM2tS9zuMnsThuPr3tA3bQVbhOjbsC4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_052209_125904_85F743CB 
X-CRM114-Status: GOOD (  15.94  )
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

Using readl_poll_timeout_atomic() under boot_lock would avoid sleeping
in atomic context, but could spin with interrupts disabled for up to
TIMEOUT_USEC (100 ms) if L2 WFI times out. Instead, follow the same
polling pattern used for CPU WFI right above in sunxi_mc_smp_cpu_kill():
check CPUCFG_CX_STATUS_STANDBYWFIL2 under boot_lock, drop boot_lock
around usleep_range(POLL_USEC / 2, POLL_USEC) when L2 is not yet idle,
and recheck sunxi_mc_smp_cluster_is_down(cluster) and
CPUCFG_CX_STATUS_STANDBYWFIL2 after reacquiring boot_lock before calling
sunxi_cluster_powerdown(). Remove the now-unused <linux/iopoll.h>
include.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=arm sunxi_defconfig W=1 build of
arch/arm/mach-sunxi/mc_smp.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 7cbea6327e76 ("ARM: sun9i: smp: Support CPU/cluster power down and hotplugging for cpu1~7")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v2:
- Drop boot_lock around usleep_range() while polling for cluster L2 WFI
  instead of busy-waiting up to 100 ms with interrupts disabled via
  readl_poll_timeout_atomic(), and recheck cluster state under boot_lock
  before calling sunxi_cluster_powerdown().
- Remove the now-unused <linux/iopoll.h> include.
- Link to v1: https://lore.kernel.org/all/20261220102556.4082589-1-runyu.xiao@seu.edu.cn/

 arch/arm/mach-sunxi/mc_smp.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-sunxi/mc_smp.c b/arch/arm/mach-sunxi/mc_smp.c
index 277f6aa8e6c25..7f4e2e5424f9f 100644
--- a/arch/arm/mach-sunxi/mc_smp.c
+++ b/arch/arm/mach-sunxi/mc_smp.c
@@ -15,7 +15,6 @@
 #include <linux/cpu_pm.h>
 #include <linux/delay.h>
 #include <linux/io.h>
-#include <linux/iopoll.h>
 #include <linux/irqchip/arm-gic.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
@@ -581,17 +580,26 @@ static int sunxi_mc_smp_cpu_kill(unsigned int l_cpu)
 		goto out;
 
 	/* wait for cluster L2 WFI */
-	ret = readl_poll_timeout(cpucfg_base + CPUCFG_CX_STATUS(cluster), reg,
-				 reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
-				 POLL_USEC, TIMEOUT_USEC);
-	if (ret) {
+	for (tries = 0; tries < count; tries++) {
+		reg = readl(cpucfg_base + CPUCFG_CX_STATUS(cluster));
+		if (reg & CPUCFG_CX_STATUS_STANDBYWFIL2)
+			break;
+
+		spin_unlock_irq(&boot_lock);
+		usleep_range(POLL_USEC / 2, POLL_USEC);
+		spin_lock_irq(&boot_lock);
+
+		if (!sunxi_mc_smp_cluster_is_down(cluster))
+			goto out;
+	}
+
+	if (tries >= count) {
 		/*
 		 * Ignore timeout on the cluster. Leaving the cluster on
 		 * will not affect system execution, just use a bit more
 		 * power. But returning an error here will only confuse
 		 * the user as the CPU has already been shutdown.
 		 */
-		ret = 0;
 		goto out;
 	}
 
-- 
2.34.1


