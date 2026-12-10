Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F43606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FgOaLEJC;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CbGdT/za
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Qm//gGINMqb/Gg5DoEd4VEv3Ef10VbLT6R6dHTHTP7M=; b=FgOaLEJCmpKJ1/7/JzhLZ8Bl0d
	DdYhHavW3c+gNuaaJkss/SvmxGuF+cRHkoSUYpHmTdKNDD4/x98wM/4v4ygACrhmJZZLCwZzqORZB
	KvrkDuFyPi0Nbp3WXPLz4gtljqJ4qAoA0g1+G6hWfF/BCCsddAAyXbYOnu7/H8Zh9VCMjI09UJa11
	MDEhh0bFHTMQiey3+rVYVx4qfpE5H1ahxoWW8wUsLOLMmayRtUF4t3WBxkLSLcGBNE1Gk6COwMZPf
	QI03rtSNHtsojZVE+b2MbkuZL7AxaIqmJGp8NnrIh1kMEl/6HEo8YYVcFh9RkTjMgYAGZUAdqi5tl
	jHR/RLpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdtW-0000000FBW8-10g6;
	Thu, 10 Dec 2026 13:09:10 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdtT-0000000FBSi-0APF;
	Thu, 10 Dec 2026 13:09:08 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707725941;
	Thu, 10 Dec 2026 21:09:02 +0800 (GMT+08:00)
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
Subject: [PATCH v2 0/2] clk: bcm2835: Prevent manual unbind of the clock drivers
Date: Thu, 10 Dec 2026 21:08:59 +0800
Message-ID: <20261210130901.211298-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa260124ffa03a1kunmfeb2d5729480e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH04YVkpNTRpDTU0ZSxkdGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CbGdT/zaW9BA5LEtpnIzifaM2NDa5EVM72Kx7id7+w7su9Fw7p5Rl8qZyxYhfhA79nYe1XubJE4UFkBQdzVjJgvVhIKvSv3LSQwNeV2sycyJQ9EMAqd+nudWZy7cBL99jPgK7k+B9pGkop7oOPDlniJqeET3IK3nt6mGAC2z608=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Qm//gGINMqb/Gg5DoEd4VEv3Ef10VbLT6R6dHTHTP7M=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050907_762594_9B7E30BE 
X-CRM114-Status: UNSURE (   4.62  )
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both built-in BCM2835 clock drivers leave clocks registered on unbind.
Disable manual unbind for both so the clocks retain their register
mappings and provider data.

Changes in v2:
  - Suppress manual unbind in both drivers as suggested by Brian.
    Managing the OF providers alone would still leave gates registered.
  - Link to v1: https://lore.kernel.org/linux-clk/20261128-f81b700d6c-u05-0@mail.sdu.edu.cn/

Guangshuo Li (2):
  clk: bcm2835: aux: Disable manual unbind
  clk: bcm2835: Disable manual unbind of the CPRMAN driver

 drivers/clk/bcm/clk-bcm2835-aux.c | 1 +
 drivers/clk/bcm/clk-bcm2835.c     | 1 +
 2 files changed, 2 insertions(+)


base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c

