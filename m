Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13741606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CGLYu8qe;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=nZGTp7/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ATuuUr2CH50V48vMpWAzS7AXse0Z0oe8K1jUdPiRJ0s=; b=CGLYu8qeTFY52Q
	UL8LTUYQsWj6FJ73xU2Ue0LM1xlM1j2p/rquEPpgeW3lG1oYX+JhffNpVMaU3YXvGyJvx1+MfUy9K
	jANQksh+TE3yiIBA2OtLmsVi7SHdcWxmcQCzc0gdF+29IXoZIN6imIYpzeobqnNU8zMINoF5D9DJf
	ejrUIejq6P18bGrvipxueGQfag7FJB+FQshg541lBZLknP0pId6yl4fGlcJfDr+q+L+CPdnsAZcqe
	7/KRMtvwGvw5AgDyy6HEI/X0qnUtDjG3nBwx9MSXn9TbJlof4AiiZdYqXCf3OHr6/N7QGWUCcAPaQ
	1PHKuOTMWm/Y4OaiC3tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLJ-00000007knE-3R34;
	Mon, 07 Dec 2026 23:42:01 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLA-00000007kcz-07eC;
	Mon, 07 Dec 2026 23:41:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ATuuUr2CH50V48vMpWAzS7AXse0Z0oe8K1jUdPiRJ0s=; b=nZGTp7/y+hLcMkMgS++yPNrOrg
	QGf2taTNQDUjTOxFSntNMM6GUqZpLx3W3ZAW8aMBti6LvQnOU7VQqEQl6GQfDWJFwQCXJuP1bY8Lv
	bvKvU7I4skzGuawlyI5VslFtfuisWg3E3eIiUln72BuxPMQTsiQKMrZ6J9SyKC6bQWraz1y9fkAOI
	P+fjgntJNTgQPZGNBf3SLEE/PgvyvmUgn4wNsIPunOkM2YWOY8LYrzB3FIClHZS6YwLBywWDGRlNw
	SMom/OzsVNRdR4kjAE2FdymNImn8K0xKISOScAoaAKEfK/TwJpmx/NyetIj2N0QACAaPGAsFdPzay
	i4lmhW0g==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dang Huynh <dang.huynh@mainlining.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
Date: Tue,  8 Dec 2026 00:41:23 +0100
Message-ID: <179668688569.2247511.3254978346642600890.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203-orange-pi-5-sdcard-v2-1-f72b4310cbc5@mainlining.org>
References: <20261203-orange-pi-5-sdcard-v2-1-f72b4310cbc5@mainlining.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154152_075698_899638FB 
X-CRM114-Status: UNSURE (   9.41  )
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


On Thu, 03 Dec 2026 08:54:04 +0000, Dang Huynh wrote:
> CD GPIO is currently not defined in Orange Pi 5, this breaks
> SD card hotplugging.
> 
> The SDMMC_DET_L pin is connected to GPIO0_A4 on both OPi 5[0],
> OPi 5B[1] and OPi 5 Pro[2].
> 
> [0]: https://drive.google.com/file/d/1Wsp-Q7IyG0Ky_W-z1n5oXcFG4oqIbtOb/view?usp=sharing
> [1]: https://drive.google.com/file/d/19iPdpAXhA1vFkVOgG5Sz7L6cV8BB6004/view?usp=sharing
> [2]: https://drive.google.com/file/d/1qs1DratHuh7C6J6MEtQIwUsiSrg8qgTi/view?usp=sharing
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
      commit: 7bab0bd1c15f998ce3d51ba3fc8df4eaccb58dc1

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

