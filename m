Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944C0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EaJSD+YL;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=b/1jcIPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P4yVhrgaTXkp9zDnKTK6yH87Pjz9bu5Rp1b11yOy//k=; b=EaJSD+YLt0B5Mi
	lZdBztb6WBpQYTp/n8HhRxTxM6IuMSF2Fk6tPnLst5d1ceuNC9wqXwpft+n0WJw2OqGs4UFpMgeKo
	TYvTtHN0g3RsSpmhSs/yNw51e6nN+eTykc0vpVKTA5crqNolkBG5qwxIlVyhGqeGYgXC03kBGonZ8
	erMsjsv4B53xJIwtBywAhIkvDjbJXPppDas84BotCipA5zxZTiWeMFFrLp/S+q5qWwDL/BoYR6L1Z
	ZXfICgnlNmoqtrQI3heAixfjTmJrjPIkzqqTPSdO8QDEWzLEjSw1kgrJwHKxc28AaVik3kNdhbei6
	cFOnuqCLw/SY5l8AoyHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdYt-0000000F5JD-2ejd;
	Thu, 10 Dec 2026 12:47:51 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdYr-0000000F5Hd-1N9Y
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:47:50 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076afd29;
	Thu, 10 Dec 2026 20:47:43 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: hayashi.kunihiko@socionext.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	bhelgaas@google.com,
	mhiramat@kernel.org,
	p.zabel@pengutronix.de,
	robh@kernel.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] PCI: uniphier: Tear down legacy interrupts on host removal
Date: Thu, 10 Dec 2026 20:47:42 +0800
Message-ID: <20261210124742.156998-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179683536385.82809.1150165211496527075.b4-reply@b4>
References: <20261130-7242f82796-u44-0@mail.sdu.edu.cn> <179683536385.82809.1150165211496527075.b4-reply@b4>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffeca4203a1kunm5f75dc95935cf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQh1JVkJLTUJIS05PS0saT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=b/1jcIPFBk4CbsVkcHI4HFCo9KcvKc1Ra/GG2rYxImRSeAN8iqw6hugzGp7UtudEGtyHsdKM59lXSmy/+rYIxS1X/pF+gEBslqoH/MZA5kf4byef/ivLuzKdy+d/0WNw+aSRNiiG+BP88yz7mKltEvtkLQXwBh15/10DkHjRZAk=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=P4yVhrgaTXkp9zDnKTK6yH87Pjz9bu5Rp1b11yOy//k=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044749_833466_A3B8BD24 
X-CRM114-Status: UNSURE (   4.66  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mani,

Thanks for pointing me to the note. I missed the restriction on
runtime removal for hosts that provide their own INTx domain.

Would you prefer a v2 limited to unwinding a failed host probe,
without adding a runtime remove callback? If so, I'll send that.

Kunihiko, thanks for testing this on the board.

Thanks,
Guangshuo

