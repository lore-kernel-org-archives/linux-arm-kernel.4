Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887F8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TzrEdQxC;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=G7RVYIaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+tpL1Wdo13nOuX3lvl4sn6gsffxn6a+f/kgKuham5bE=; b=TzrEdQxC17DYSfcoO9x9+TOE+j
	tJxCT/Xrmk7lXpUE79zdxsysCybLDe3zDd9tWOyhyimFT+Zdpxi9NVOwBiiVgeaHOM91y6AeykSlt
	bta4NGchJo3vehS8qHy0BrNasr18LbdQhsF7ksG7B09fX8z4qltsgPIZh5slb8P0kU1iTpjb/IAai
	eNTl3skGjA48QDRH5XmENJMBmVuP0oZ75TvIS3VYJe0PftCA1g/HFozrQvE1vHsWnytfTGrcQZijq
	O6CHtxN67IhZF8oqWRI8INj34KNPvBQwwh+WwgdK8NFcGLw8vzS9Q84QkqGwIHqAqcTNgxg6nfMqK
	scQ1pggA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsy-0000000FAzr-1wga;
	Thu, 10 Dec 2026 13:08:36 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsp-0000000FAqe-0An1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:31 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7077226a0;
	Thu, 10 Dec 2026 21:08:21 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 0/2] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Thu, 10 Dec 2026 21:08:18 +0800
Message-ID: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26011ade103a1kunm81d65da99476e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTR1IVk1CHk9CH0NLTE5IQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=G7RVYIaj9hm8pjuiNxLhKCdHS0509MDS5/xCBy9068KRteFqRI4YZmJhDse18ow9l0kLcABW24pckRjUi/YGwHC6iDS2yMYud3WrepVmJdSNBxncseF09k4J2aaTiUYZTJJwLyQn/JWVU+IGn1lD0PfoVwjoU0S+AGHR3Ju2F9o=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=+tpL1Wdo13nOuX3lvl4sn6gsffxn6a+f/kgKuham5bE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050827_625353_3F80DB7A 
X-CRM114-Status: UNSURE (   5.63  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a managed table divider helper that accepts a parent clk_hw, then
use it alongside managed gate registration in the AST2700 driver.

Changes in v2:
  - Split the new helper out of the driver patch (Brian Masney).
  - Align the macro arguments and continuation backslashes.
  - Link to v1: https://lore.kernel.org/r/20261130-7242f82796-u04-0@mail.sdu.edu.cn

Guangshuo Li (2):
  clk: Add devm_clk_hw_register_divider_table_parent_hw()
  clk: aspeed: Manage AST2700 gate and divider clocks

 drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
 include/linux/clk-provider.h     | 22 ++++++++++++++++++++++
 2 files changed, 35 insertions(+), 17 deletions(-)


base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c

