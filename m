Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D854E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CPH/S3rK;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SDK2+ia2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MWVgV2+zkyHbdSBdwS4jKF3ZhM+qx/cngbAHnk1l3qE=; b=CPH/S3rKRg0QQBEQOER/grDBYd
	UV285NaTGEd5/gHnNmPLuufT1ROHdWuwUKQEfoxa78dkUJmDDSWLiYrgRZpE1k19oLkfToA/ukda5
	dfnKDQzYS05fmRAPzU67xgKyDVn1ckMUlYMBidLbH+AOzEDSIvF7l+pokhsmo5FvKL27NmnXTRUAh
	HWkftt2qY8xsrfMW1TQk9tCHzsrB6mMTEoz/aOyi32LHP3Jp4pJBcXaKvZwvANgGYCwWX3YDFVAJv
	M3J8ap9M+FERfPGmWMQDy7APqPR5P8s/Jc+LH0tRi4HhL3r3VXDG6GbG6ZuvvbCGEfakjF07t3gbr
	YbM5vgzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnU-00000000Cck-1gvq;
	Fri, 11 Dec 2026 09:20:12 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwnQ-00000000Cb2-1UYv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:20:10 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965a76e;
	Fri, 11 Dec 2026 17:20:04 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH 0/2] pmdomain: sunxi: Unregister power domains on removal
Date: Fri, 11 Dec 2026 17:20:01 +0800
Message-Id: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa264670a5e03a2kunm21f51c61b61c4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGRhLVksZQkIaQk0ZHRhLHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=SDK2+ia2I6H6fcPnbnghGJSZxARc2xRum96GSA9yVRRrk+15fLYwHCrXwSuoIsPR9Jy+ZH7XwMqmp3B+iCMwMIVim8AXBWxrgFSgknRGcWwDeCXtbxW4dg84nEPkMmmuu0hPQg+MBHjqHj5KHHwF1CW6ezsT2nYTSQ110etr1kM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=MWVgV2+zkyHbdSBdwS4jKF3ZhM+qx/cngbAHnk1l3qE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012009_264710_318B0373 
X-CRM114-Status: UNSURE (   2.91  )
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

Remove the H6 and PCK-600 providers and their power domains before
releasing the controllers.

Guangshuo Li (2):
  pmdomain: sunxi: Unregister H6 PPU domains on driver removal
  pmdomain: sunxi: Unregister PCK-600 domains on driver removal

 drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
 drivers/pmdomain/sunxi/sun55i-pck600.c      | 12 ++++++++++++
 2 files changed, 23 insertions(+)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

