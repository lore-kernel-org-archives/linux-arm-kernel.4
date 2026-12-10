Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE0C606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wk+TN8QB;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Mby4KWFY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pJMMR0QVPy+TcvTCH/tJv4Wo0U7GJo7tMgeMnQVV/bU=; b=Wk+TN8QBjhMkVk
	+zasvc4cT9qm4S6w2ggKnyj/RSp6QnzsLx+0kwBosC2OJywK21vYuKfvLimrVbE4zLdiG2BVJNZBq
	DUJCbjCP+sv03PeZFsEaAEIwGIl4/ONjNcRBK4QPs4b3j6cHUon9HSL/GUXL8UiRfFY59iBDh210v
	PvvikKywdUDz+f6GEYPmrovGfnS2JKtWueDPNqdBNa0jMLB6fyaIC1IGRTOzOhd2mOSpt7fVMhZp/
	H/U1WzRGctdFvNq7etfsP+wtmVPIbAHCyM/pGqHbWCiWS5j3g0JHJNM3Se3bG324Us01H7q7r5Am4
	Ii/Sjtz0YRCGqz926NpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdb7-0000000F68f-0Oq7;
	Thu, 10 Dec 2026 12:50:09 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdb5-0000000F66h-1BTq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:50:08 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076bbd76;
	Thu, 10 Dec 2026 20:50:03 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jbrunet@baylibre.com
Cc: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: bm1880: Release clocks before unmapping their registers
Date: Thu, 10 Dec 2026 20:50:02 +0800
Message-ID: <20261210125002.180668-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179637262495.3916230.8575397708031870219.b4-review@b4>
References: <20261130-7242f82796-u06-0@mail.sdu.edu.cn> <179637262495.3916230.8575397708031870219.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26000ee8703a1kunm713aa4a8937e1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTxgeVk4aGEJCTk8fHU9JTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Mby4KWFYUDHJmQ6PFm8fcCpev4ZsOwC92jqjpRgLsaFhlhaPkYysAGRgL3+PBjnbW0RwEhGr8jWYTRbLHPl0Fn/Vle8yK65B6o7zTHJLWu+VbcUOfogw2aSygA03o6dSacDuKcOjB5rbtFslOLIGprs2JYOD7wGCsszRrFa2YbM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=pJMMR0QVPy+TcvTCH/tJv4Wo0U7GJo7tMgeMnQVV/bU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045007_625434_16BE0226 
X-CRM114-Status: UNSURE (   4.43  )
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

Hi Jerome,

Thanks for the review. I can pass dev directly to the registration
helpers and keep the PLL helper's base argument.

Would you prefer me to wait for the core change you linked to and
drop the local copies of the init data? If so, I'll send v2 on top
of that change.

Thanks,
Guangshuo

