Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E2B606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 18:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AZcp8Q7A;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=kvODXAoP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8KHxixDZwj7XFKetOIXE0ssHAFHgLIHkDHmDe1lE6GY=; b=AZcp8Q7AeMf/cG
	GuYgQ41O4129wRV6XZ2ls7fi7tE4oTIeUweV3LsrWkQEhUME2wVTuE+SVcW0oqkfLycEsPDrFxWUv
	eSSvex3arWF7VdkyCncSLmIPPr1CehC6uZaiuQAPzR1+Bzt9IqHD/gEzYikL8ADoUmKkyIr5F6vga
	O1qzP+I7OFDotOeD4Q1tXGZ5z8ttGeh1aI9VXh2VBcsBq/+1KPUqkTeF+BIwnDi07GkNUC853Z/RT
	07bQabFvmk5vHviJyIlOI8z+eoqntRctUPCMcZXgH6CcGxBT6U5gHaEKCUCuG9WXpa10gZGxS7h5u
	ACvbSMdxil/9PERMtphw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjCP-00000002KS3-131l;
	Sun, 29 Nov 2026 18:00:29 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjCK-00000002KQv-48Km;
	Sun, 29 Nov 2026 18:00:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=8KHxixDZwj7XFKetOIXE0ssHAFHgLIHkDHmDe1lE6GY=; b=kvODXAoPHHRIz3fk3T8CtbEcQ4
	f1/2jvQym2MKkofMM3iY8jcCZd9Xe2lZSWIl/AYwdZCpb859l8Q8EgUNLxj+JbiT4tembpTf6ezZ2
	heLtIoFXgLznWHdc0rQaE6FEwIT9fvqvpzROlgeLNfxzDlMrI1tT029Y1qjDB27J3Z7Gkfw+paheq
	GrYmMstX3B43tQk+MrJNKnspzLPK4bagGEZC/zk/oD1cjkkR6zjXs0pozZOE6RyLSMeN4bRMVW237
	Gb7kPcfmR1WEgoOD+9I6+l3hKY4MF1TBb3ZGNeNRZYvEKu3eLlty1Tx+2x3dviNyVcr8dVDkGNaXj
	i+rYKARw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Damon Ding <damon.ding@rock-chips.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Dave Jones <s.dave.jones@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v6 0/4] Add eDP support for RK3568
Date: Sun, 29 Nov 2026 19:00:05 +0100
Message-ID: <179597519571.476244.3892798492051593111.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114083339.600986-1-damon.ding@rock-chips.com>
References: <20261114083339.600986-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_100026_609679_A1DABF7A 
X-CRM114-Status: UNSURE (   9.26  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 14 Nov 2026 16:33:35 +0800, Damon Ding wrote:
> Picked from:
> https://lore.kernel.org/all/20261030064905.2248999-1-damon.ding@rock-chips.com/
> 
> The 'rockchip,rk3568-edp' display binding, the RK3568 support for the
> Analogix DP bridge driver and the RK3568 support for the Rockchip
> Analogix DP driver have been applied to the drm-misc-next tree.
> 
> [...]

Applied, thanks!

[3/4] arm64: dts: rockchip: rk356x: Add eDP controller and phy nodes
      commit: 3e016cc87fb9ff7b4174f9338cbd31314428c1a7

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

