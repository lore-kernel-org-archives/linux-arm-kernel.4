Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA363606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pKZ/iMvv;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CFjAfo6p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=znjWvrXwBgG8dobiV4W8AVpFeJaR7/H9ENoO9Lv6Frw=; b=pKZ/iMvvi3EFYFCeUYJmd6Tx8k
	Kysp9/XB8GoHKBFrlODrN6fp42uDv1s71wDdZRtyAjxOtmW55SghvyACAcg7GYd0L6SHLSFWQCRox
	MVgsrzyplTjzBabTVlmlOGkHPmSvhDcMPWBJUS3tQOeVLnmCR+SItooIURxCHZLLqlcjX+cFqBMZn
	tdWt2qwACj2mhZKCnH1yF5YzMy8LDlee/W5mVqvDGoudh3Ul/rVobW5r7EtTZskza8KAfISPJqBHC
	OK4esyRr3+T1yCqwVt8RhvRItei4vnB2sR3TxXQChr7iAC0r0xMa0j5NEWokasAzHHKVNmN38bBo8
	gH/DMs9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjf0-0000000FGYo-3uzx;
	Thu, 24 Dec 2026 14:19:14 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjei-0000000FGR6-43J8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:19:00 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7224640c5;
	Thu, 24 Dec 2026 22:18:42 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org
Cc: radu@rendec.net,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 0/3] irqchip: Fix IRQ domain lifetime on driver unbind
Date: Thu, 24 Dec 2026 22:18:38 +0800
Message-ID: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b1f7f03a1kunmf4c5a2541d69af
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQxkfVk5MGB9NGB1PTU5OTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CFjAfo6p2CqTDgJxXBgq+WQDKVkgsy0cYGYI+zaQ5x13SrI4qDzr571wxV664Qpya5hghNYKoiq17XcbVpQFzczJ5o0enrpWhf3jescy791RklXQz8W3oAoWV5qHrCh0gslcQwYViitgzQ0J/dUdHo/yb+LL6kH+MficgceirXk=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=znjWvrXwBgG8dobiV4W8AVpFeJaR7/H9ENoO9Lv6Frw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061859_151097_14651C4A 
X-CRM114-Status: UNSURE (   5.79  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LS external interrupt, UniPhier AIDET, and TI SCI Interrupt Router
drivers register hierarchical IRQ domains backed by device-managed state
without tearing those domains down or preventing unbind.

Following Radu Rendec's review, suppress sysfs bind/unbind attributes on
the built-in ls-extirq and uniphier-aidet platform drivers, and add a
remove callback for the modular ti-sci-intr driver that disposes of
active virtual IRQ mappings before removing the IRQ domain.

Changes in v2:
- Set .suppress_bind_attrs = true for the built-in ls-extirq and
  uniphier-aidet drivers instead of calling irq_domain_remove() without
  disposing of active mappings.
- Track mapped virtual IRQs in ti-sci-intr and dispose of them via
  irq_dispose_mapping() before calling irq_domain_remove() on removal.

Compile-tested on x86_64 with W=1.

Guangshuo Li (3):
  irqchip/ls-extirq: Prevent manual unbind of the platform driver
  irqchip/ti-sci-intr: Dispose of mappings and remove domain on unbind
  irqchip/uniphier-aidet: Prevent manual unbind of the platform driver

 drivers/irqchip/irq-ls-extirq.c      |  1 +
 drivers/irqchip/irq-ti-sci-intr.c    | 44 +++++++++++++++++++++++++---
 drivers/irqchip/irq-uniphier-aidet.c |  1 +
 3 files changed, 42 insertions(+), 4 deletions(-)


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


