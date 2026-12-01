Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAAC606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=etJgC7En;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A76L3Wsc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=g2fw+3wmNUUXeadil8qQ0GAB/Xa9tkUhsJN/Nx7oIyc=; b=etJgC7EnmqBGXbHqSH3IstqCbx
	kIdzKqa/pwa/tbmpYovVh4U9m+AkYnan5Sve6eWpwiN8UObvDjIZ1S68qzk03MrIVYSFH7C6rvoie
	JxoYypFy2+eEhWxf9/l+93+HaAm1HS8YZZy+Lh8HPNNisXye2Hn0C/2GBsk0/+HO3RgDxasfA+/8p
	JeWYKTUEKb8iSH68k83nX/DH5G/xRRmhJq33YjHZin8MkSpS/O+ojAWtvAs62anaPGtvyUkglONL0
	WnrlIrPsTmtpMJs3XV1oA2ag3x+3XKHLpSSHWep8y2rfqXJxLaIiQ0SSaOmX2iqhCwAMujaaabT36
	DuDHS3ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNp9-00000008FAw-0dRD;
	Tue, 01 Dec 2026 13:23:12 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNp5-00000008F92-1zFq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:23:10 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56afd82bc;
	Tue, 1 Dec 2026 21:22:58 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vireshk@kernel.org,
	linusw@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe failure
Date: Tue,  1 Dec 2026 21:22:43 +0800
Message-Id: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa231c5d52e03a2kunm1e48029248613e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh5PVkxIQ0kdQx8aTU8fHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=A76L3WscXPaB/m/hj/Rjd+jLzymumpVKW6ydSPoIGhwysUEeVAZWWMSb8vNJp11bcf/9m7sdOqSWZChx/CzvNuCKPHLdlf0I9uQiZiQx+n54mbgOwYx+GhR+HhRazfMnmgxj/9lx2L1GMf5Hm83iCMK5/Ynftpo+L0Y+BaLedeM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=g2fw+3wmNUUXeadil8qQ0GAB/Xa9tkUhsJN/Nx7oIyc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_052309_048261_0D749E89 
X-CRM114-Status: UNSURE (   9.68  )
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

plgpio_probe() prepares the clock before allocating the parent IRQ
array. If the allocation fails, probe returns -ENOMEM without undoing
a successful clk_prepare().

Set ret to -ENOMEM and use the existing unprepare_clk path so that
the clock preparation is balanced and the allocation error is
returned.

Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
An AI coding assistant helped trace the probe error path and draft the
cleanup and commit message.

 drivers/pinctrl/spear/pinctrl-plgpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
index b5fc76e..fa33fec 100644
--- a/drivers/pinctrl/spear/pinctrl-plgpio.c
+++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
@@ -602,8 +602,10 @@ static int plgpio_probe(struct platform_device *pdev)
 		girq->parent_handler = plgpio_irq_handler;
 		girq->num_parents = 1;
 		girq->parents = devm_kzalloc_objs(&pdev->dev, *girq->parents, 1);
-		if (!girq->parents)
-			return -ENOMEM;
+		if (!girq->parents) {
+			ret = -ENOMEM;
+			goto unprepare_clk;
+		}
 		girq->parents[0] = irq;
 		girq->default_type = IRQ_TYPE_NONE;
 		girq->handler = handle_simple_irq;

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d

