Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41BF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OMKo/ki3;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=JN9tUx/D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/W0n49cgjxck6+8nLLG5bvR9C/cg2KVRk/+kArkFhLA=; b=OMKo/ki3K1edEz
	JcC5Wbx3xlzcyeAEglhUUmVW6RF/+4IFvTxDQiSlDiGV4wtOs7ewFl50ZP4B0VpaUPhOoTNXPzozG
	3BExCnd2xwZEmdH/lTehXlubpVLQfFcEcrCQ5/5peSXU6G9Ngx5uH753xaqbvHQsYFssBGCmJ+pIG
	ushzqLSwE2As0oGnf/oUjn318ZGgjwuJbr6GKmMGA1dwJxmBwdWcFEdBX7UEhyPneqb3w4oH1KUU1
	6ygyUZkOXIeO3EPVYqHJqPshW7m9UuVZJEcBeLUrfgr8bxh8Fsz6S6XN1Ac2cuPaMK68Kd/rrOCw1
	A166UphL0IjV2LQdUsTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLO-00000007kzv-2scV;
	Mon, 07 Dec 2026 23:42:06 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLB-00000007kdW-06ir;
	Mon, 07 Dec 2026 23:41:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=/W0n49cgjxck6+8nLLG5bvR9C/cg2KVRk/+kArkFhLA=; b=JN9tUx/DnzrSJCo0TrSDlGwi4I
	MIVdWNtAbi+4L0rxyWD3jQEzwFzRUvkyuoIswbsehwrrFLIyYTWEQAZR8wCumbpyYW/Y/LIC4Za17
	wW92q9AkU+TGjZ/tYh76BnOsER08Z2vD+7ZKYhoZwjU2TULZlkMGvvyXnOuTXQ21vdx2+vvYRN5J2
	puTkw4a9esQIlsY72xjS6IXuJ7BOku0t7rHOMB57dJ6UaAlE5X7mhZ0vYZ6Ax+L03ZBnjCJUitRS8
	tQypHG9wnedILKd1TWDJODkjbSbw+lYsEwPDG02T+0PjNT8A5s2mAlWYCKkDWHrfTi5is+jlrRj8I
	YsO82VCA==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org,
	Abduwaris Nurmemet <daabu@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Subject: Re: [PATCH v2] arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B
Date: Tue,  8 Dec 2026 00:41:22 +0100
Message-ID: <179668688580.2247511.5688516650119709749.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_8CBF26AEE0A30976D669C6FF243C03645907@qq.com>
References: <tencent_8CBF26AEE0A30976D669C6FF243C03645907@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154153_098079_2FA40CB2 
X-CRM114-Status: GOOD (  10.30  )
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


On Sun, 29 Nov 2026 17:14:38 +0800, Abduwaris Nurmemet wrote:
> The AP6255 (BCM43455) SDIO Wi-Fi module is wired to VCCIO4, which this
> board supplies with 1.8 V.  VCCIO3 (eMMC and SPI flash I/O) is also
> 1.8 V, while VCCIO0, VCCIO1, VCCIO2 and VCCIO5 run at 3.3 V.
> 
> Describe those rails on the io-domains node so that the rockchip-iodomain
> driver programs GRF_SOC_CON0 for the voltages the board actually uses,
> and add the matching vqmmc-supply to the SDIO controller.  Without this
> the SoC configures its SDIO pads for a 3.3 V I/O domain although the
> module runs at 1.8 V; the resulting drive and slew mismatch makes the bus
> unreliable, and the card either fails to enumerate (mmc2: error -84) or
> only links up at a very low clock rate.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B
      commit: c0356bf9c11851eb22ad1885221012cd36041ae6

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

