Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4857A606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vhOPCEA9;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LDfapd4e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MYUn6pjzcnNBSmr/aW01Xj3boYawzkmi+AwZ0mAif8I=; b=vhOPCEA9eC+hGl
	apFoMuwrRU+jvilPk9beAz8u3zeOFbPJsIxP1FLRu7h8ckVCYYemPvlF6sdGvSUu3eOUoiQWAd7FT
	zvAuYTWS9NNblK90e8HsMZ2aiPcUYWZgYhBBxjmjQyWf8G3Hl5dIcNuP4LGkaXQZLsdyQOGOfywd3
	Af+dxrURfnQ2/65oRyw+C8pzIVei9Na5NydQeMmwCY4rvonfsfGnC+1GlqExe582G/RYYGEtQHkKv
	1Aw571MOx19xWcJTpMsTbdGQZooqVG+b1xA6zqwBtS8t6+K4FehhwanHF1ZVQOy83hYADW4dBK9Io
	N5yZjD4i7VEMkxmJK+lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Bn-00000005eIc-3wtz;
	Mon, 30 Nov 2026 18:33:23 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69T-00000005cda-3xTA;
	Mon, 30 Nov 2026 18:31:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063458;
	bh=3Qk4eIyMvp4oJc1OLOrg+l4qDk3DFdfD0dDgpZVibws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LDfapd4exz3w2L1Syq4PoSLbLP7wfTmG4Cs3zj/xlCKvbYGNbncowJ/KijwVsaewL
	 51FrfDKLMupcA2hWta+f+2eOu9JoY5aNrABc6iwjNM7DdoZMwROmcSjC6xd8BEzkOb
	 Q2GioUzq8wWwziM2WX+0wL5P5w7MOxKAgKV9x1tjnR2tvSfb7Dy2EMlHXHE9V0NnH+
	 ot3f9pXhHqrHaSwcO5vRMssS/0dXfjP0MHbMCpKy5iG+kDT19OF4ocJFaTTUiILLQZ
	 LPBi/E6x2iAA2LB8kW5iE1brdhYc7EsPULCPQ7tB/XnLCIgcgIHiRFPsMZ/1N9iwjg
	 zMYqk9p+kH1HQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7C5BF17E14EB;
	Mon, 30 Nov 2026 19:30:56 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: detlev.casanova@collabora.com,
	ezequiel@vanguardiasur.com.ar,
	mchehab@kernel.org,
	Lukas Splavec <lukas.splavec@puresig.cz>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	heiko@sntech.de,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rkvdec: Use dma_map_resource() to map RCB SRAM buffers
Date: Mon, 30 Nov 2026 13:29:42 -0500
Message-ID: <179606297686.348956.5926102746124580081.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114094916.28744-1-lukas.splavec@puresig.cz>
References: <20261114094916.28744-1-lukas.splavec@puresig.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103100_138871_C9E79150 
X-CRM114-Status: UNSURE (   9.70  )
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


On Sat, 14 Nov 2026 09:49:16 +0000, Lukas Splavec wrote:
> rkvdec_allocate_rcb() uses the CPU virtual address of the SRAM buffer
> as the decoder's IOVA and writes it into the IOMMU page table directly
> with iommu_map(), bypassing the DMA API. Only the low 32 bits of that
> address are used, which falls inside the IOVA range managed by the
> allocator. The IOVA allocator does not know about this range and
> considers it free. Under load it hands out the same IOVA to another
> buffer, e.g. a capture buffer, whose mapping then fails:
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: Use dma_map_resource() to map RCB SRAM buffers
      commit: 7ed93fcd8a350df1264a30e3f22c811360c43906

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

