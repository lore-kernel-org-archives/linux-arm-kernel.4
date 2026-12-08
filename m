Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E428660A2626
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VgS/FtZ/;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TjOz6fQX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9lvFJoDnsEDjuMQqI+X5Ed0wzLrunqbRldzt9njgXKQ=; b=VgS/FtZ/rwnwqI
	r4Sna8ckCPUFaMIngAe8Fe1W4UaKYnaLl2bfmcoAsCGjcAkg18VmfkcwqzV3ZuZhhNqaZAmXZRV9b
	A5y5xr5DrrTPxELRAkDIvryUYKpBJIhmeVcf4zi9o3vWYizeG75KMamSp2Pbmxvu4pQ2jt+9Bg5cK
	qKCiv8T2hLumZaaARhGaf+LEOWhvP47tTOi2RLyQ4iQPRezjC44LKZREwRJ+CwftI5as6RN1B+ZrL
	nEIofu+iIV0zgBVIbDcmx1bstIA75nHYe0q8/pKLVIsILHWvjJ9N7ModjO/jlqh9oEfrIs3e65N5x
	t/r33Q5LFbpMUnMtbWkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t9-0000000AR8D-2cDd;
	Tue, 08 Dec 2026 21:38:19 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t5-0000000AR4q-2XsL;
	Tue, 08 Dec 2026 21:38:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=9lvFJoDnsEDjuMQqI+X5Ed0wzLrunqbRldzt9njgXKQ=; b=TjOz6fQXW0t3Ep1cAelk5N/w8a
	QfgAiVeJS6CKUkH53gq6pmR68dIm3fZexmQNmw4YwxXaeATkmSof0YqCXSSHIqDuothK9z50tLgKJ
	qij6bm9z2p4c98Bbr4FGTtm2Wd4JUJO4ceUY8YtjkMmxhN8EEBa9o4VXHnooERFCR909KbzFKgejR
	7bY6cdTH281eAhMFwVZ5IvUN+G1td4ekji+fvlyLt2mBlZjy9KPadbHHulguO1I960rLOusgZcsQw
	fIKpzmJNva55CrnnPqLaiz6xG8+Q1ekaItLPPsoD4do9I2c1UQSDqRmfy9zqf/T05qeTrX6xcL2YG
	2ZmZ/BOA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Fix the order of the RK3588 AV1 decoder resets
Date: Tue,  8 Dec 2026 22:37:56 +0100
Message-ID: <179676587325.2470885.537005801856676754.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113-rk3588-av1-reset-order-v1-1-d73f60222ff9@gmail.com>
References: <20261113-rk3588-av1-reset-order-v1-1-d73f60222ff9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133817_066621_3DEBD8B5 
X-CRM114-Status: UNSURE (   9.19  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 13 Nov 2026 20:37:56 +0000, Arun Iyengar wrote:
> The binding lists the AV1 resets as AXI, AXI BIU, APB, APB BIU. Use that
> order. The driver gets them as an array, so only the order in which they
> are toggled changes.

Applied, thanks!

[1/1] arm64: dts: rockchip: Fix the order of the RK3588 AV1 decoder resets
      commit: 1b6d5ecda828a923e41f4a404d1f9db1eb78663c

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

