Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5A5606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vOZP3ZAh;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GShiCS0b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Qjwgvz8luZDQDoBwRehCGl2TtIG1D2hcgKIDamkqMbI=; b=vOZP3ZAhO1K11ZyRZJrhdVi9fd
	NkDqTFOs08jDOHxnB43y4vraQVBotAS6w3t1L+lofl0iajML3FFKPYLE6QFpe8wd1oOfZsuMrxO34
	aGPy2+YlOrjJHfM6ZcxP9VMHxHwiulGyssdpwh60t9YvX2k1tjaxC2k6A8WzrZzu8FPO2a+fDkzfC
	TEihkE24w3VhG99Jl03IB2Yv6+qd/iQD4iKLyp3uao+MVyFvodLCSM7QnuKtSITmq7Jkwr3MfgWps
	pX8IJvJMqZy3RdFWFttQWXAHOLHw6j+nZSoHGwRCUYyb/WVZPQr0By3EZuIKG6EO8jNTPSQEKPO0E
	qgolTGfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbciO-0000000Er7m-41j7;
	Thu, 10 Dec 2026 11:53:36 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbciK-0000000Er1c-3Woj;
	Thu, 10 Dec 2026 11:53:34 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70757bc51;
	Thu, 10 Dec 2026 19:53:29 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	duje@dujemihanovic.xyz,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org
Subject: [PATCH 0/3] pmdomain: Remove OF providers before tearing down domains
Date: Thu, 10 Dec 2026 19:53:14 +0800
Message-Id: <20261210115317.122486-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fcd247503a2kunmb2d49cbf8063d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGEJNVk5KTE0YHxpKGEkYS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=GShiCS0bJaQ74JrCCW0KJ5vQNRfjmzwK2GB3FVWdnybz8+pfmfX/JbEh56Di4yOros81hfTHorPvo3UXIRqHVQD4bUnly8/JIgpL0MArkC9LLxKzFPszzELT9KAgNsq6rVGjI7+S3P3pm67oWX7Msii/QX0tcdUdZ3+A4p7DqCU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Qjwgvz8luZDQDoBwRehCGl2TtIG1D2hcgKIDamkqMbI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035333_133133_818EA210 
X-CRM114-Status: UNSURE (   2.83  )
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

Remove the OF providers for Apple PMGR, BCM2835 and PXA1908 while
their domain data is still valid.

Guangshuo Li (3):
  pmdomain: apple: Unregister the PMGR power domain on unbind
  pmdomain: bcm: Unregister BCM2835 power domains on removal
  pmdomain: marvell: Unregister the PXA1908 provider on removal

 drivers/pmdomain/apple/pmgr-pwrstate.c        | 27 ++++++++++--------
 drivers/pmdomain/bcm/bcm2835-power.c          | 28 ++++++++++++++-----
 .../marvell/pxa1908-power-controller.c        | 16 +++++++++--
 3 files changed, 50 insertions(+), 21 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

