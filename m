Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FE360A2600
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UtjIrAaQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pn6Ft+HLjmz7nUqucmPCArehI0MpI0CYw6EflORKEdI=; b=UtjIrAaQHXLxIa
	GH6Kg/ii8YQCyKFbszaKvUX+u1v7HKM30mIa3Sbm1ChBTcdEj4ZChzosLyxXtWT0GoSahnOv4YQ6i
	W2impPfl83/fAyO3BMuUAtcEDzQyQ/DDyw1RFp+lT9UZDgj66kd2alM3PVBZ1TwDc1dFD/7iQzBGj
	qVolBr0tyPJGHPWYZjSAJGzzOsb1Cc7Qe+KxpJPqLXaxABqZPKOTUhYMCR5Y1F7/cGKFjtomXFQtp
	4uhEO2JTw96pjUJThemLqlxkkaAlxfEsmrnSFBT4pT4sRrQ1aIkiyg8RL0gcwAxt+LyAFG3bkfW0C
	YzQvLX9aYubPP8B0262w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuTD-0000000HTRW-2xQK;
	Fri, 11 Dec 2026 06:51:07 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuT3-0000000HTNa-2qI9;
	Fri, 11 Dec 2026 06:51:00 +0000
Received: from Vostro-3710.lan (unknown [IPV6:240e:3bc:2e87:7d50:d6f3:9330:c5d5:9c1])
	by smtp.qiye.163.com (Hmail) with ESMTP id 708fb4c56;
	Fri, 11 Dec 2026 14:50:53 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: andrew@lunn.ch
Cc: SkyLake.Huang@mediatek.com,
	amadeus@jmu.edu.cn,
	daniel@makrotopia.org,
	davem@davemloft.net,
	dqfext@gmail.com,
	edumazet@kernel.org,
	hkallweit1@gmail.com,
	kuba@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Date: Fri, 11 Dec 2026 14:50:50 +0800
Message-Id: <20261211065050.742459-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
References: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa263de751103a2kunm9058c0beae981
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSk0eVk0aQ04aGR1DTktDH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUgZGEFJHkNMQUwfTktBH00dSEFCSEhLQRhOH05BQh
	hKWVdZFhoPEhUdFFlBWU9LSFVCQklOS1VKS0tVSkJLQlkG
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_225057_939098_BC4185DE 
X-CRM114-Status: UNSURE (   4.58  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> Doesn't this mean the DT blob is broken, declaring an LED without
> matching pinctl. So we do want the error, so that the broken DT blob
> gets fixed.

Conversely, if the LED pinctrl is not declared in the DT's phy node,
this error will occur [1]. So this error should be ignored when there
is no LED.

[1] https://github.com/openwrt/openwrt/pull/27275

Thanks,
Chukun

