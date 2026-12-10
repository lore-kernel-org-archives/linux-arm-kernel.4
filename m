Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389D8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hwtWQ09r;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U+jTNWh0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RpV8IpWdLqTN/20z5+X6D7fbINHg9M63wYLOl02tnFc=; b=hwtWQ09r655O/d
	3FKhEWfjoTw/2Jmw3vsr5A/TedEyK9whJyGmsa2D7xqMcy6TfOnRVyk8IGMXCJ0G6P+5gFozTb6UR
	SHrVgXbvXcjZn2bZPzCaHZNIfNFjDRTWKejZVTFtchJ95UTmZ5WRiOStzmD+781bfDjSEd5AobIOr
	s11xMmCAg4jXUq5CD95ev5rgKeYWysuwfi1Rl7vT0/o4l7RsHPcRpKTZC9zw0J9uXPaA41adwYjhL
	GJmE3/8mzpkAHAO4JNAlDHIgDezMtKvcbktHAu3dLXBzaa6+saYgKTnd3O1EMixkZqYEAO/2tCqaX
	zMTM6cqQY/HdYb7ZJtgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdWr-0000000F4qk-1LS7;
	Thu, 10 Dec 2026 12:45:45 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdWn-0000000F4pb-3uHg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:45:43 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a3788;
	Thu, 10 Dec 2026 20:45:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: peng.fan@oss.nxp.com
Cc: abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	m202171776@hust.edu.cn,
	dzm91@hust.edu.cn,
	lyx2022@hust.edu.cn,
	zero12113@hust.edu.cn,
	mr.bossman075@gmail.com,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] clk: imx: Manage the OF clock providers for i.MX8M and i.MX93
Date: Thu, 10 Dec 2026 20:45:36 +0800
Message-ID: <20261210124536.151416-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130032042.109355-1-peng.fan@oss.nxp.com>
References: <20261128-f81b700d6c-u08-1@mail.sdu.edu.cn> <20261130032042.109355-1-peng.fan@oss.nxp.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffcddf103a1kunm593e4e95933e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHhlDVh4eGk0fTh8dQ0lJSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=U+jTNWh01PIF85fiZTopgYqn9rrQSC8FErMdFQj8fLioZbOpOBo9rnrBIcRQhnQ3VTYir+2kBFeXgkIJ23bH9PJ3xVQd97WNsrzB0zMHc5zf5n0iKY10xVtoHyo3wtYZk55w7o+9Qo1TLH+eBINNlZ3Yn+Hb8XvCtyYzzIEevE0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=RpV8IpWdLqTN/20z5+X6D7fbINHg9M63wYLOl02tnFc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044542_221580_EE61CA22 
X-CRM114-Status: UNSURE (   4.61  )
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

Hi Peng,

Thanks for the review. I shouldn't have assumed that runtime
unload was supported just because a driver can be modular.

Would you prefer to prevent manual unbind on these controllers
and leave the provider registration alone? If that's the intended
behaviour, I'll take that direction for v2.

Thanks,
Guangshuo

