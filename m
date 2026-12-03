Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DC2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KSczXHzP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNxLK0og
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FvDeJ+6defYpa0/D3AISlNZd/5PRkTElYx0FjJ6EI64=; b=KSczXHzPiscZjn
	IFG45ePFiSCysk5nhMRXRJhBC6OtsCxS5LwIkPdp3V7lnEEqgt7m/nAVjjTBi5WlEGFzjjPeLNgyb
	hD2mxnRcVxUGlZZc1gxTXgyAD6GuwnFoh90Vx8/EU0bgFyrml2F8NQkXkXle91GDxrmUMtzhboe20
	Uh0Npg04drMDMl99hv6IXJFC0kivTXX1KKwAMVH0Y1hY7tqCko6iqX4afDPu8i0MuSHt2zgZJ+PeX
	k1olsTDWKc+M97w5EnMKi6h1ZqkcQOKFUawCWLNW8XrEMw+2ENA82S5CH2QasX21rbgYiTARyabbo
	fjnEZM4qbY993JXG+03A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7PC-0000000ErT2-2OLl;
	Thu, 03 Dec 2026 14:03:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7PB-0000000ErSg-1IM2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:03:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97708624A2;
	Thu,  3 Dec 2026 14:03:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A70D1F00893;
	Thu,  3 Dec 2026 14:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306604;
	bh=FvDeJ+6defYpa0/D3AISlNZd/5PRkTElYx0FjJ6EI64=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lNxLK0ogG9zHEjQwCsYhqhlRSNreekJ/0YdpObjUILY1gKBvexZXI0uEdNWX+QzPV
	 EhvepYIJl5CjVgwIcgxgtYWOeDphiadX/F7eQy1eldsvDQLJlLXSsuT9tDh2DpeYz/
	 62IO+cUyhuuuHPaFhFg7kiNmlFr56P+w7u2w7MbAkj0F8aL5xXMTMChZFjj+CFUZ+P
	 Da4PI+myNLPjjKMtJetv1VRpDCwUrq2F0QX+jzOg2asE7EbC1nqx662+x0ZMgd9sqt
	 b+sTBlwIvj1Dwpns0O10DD0MCGW4HHoQGKOwQ+DPKxi53p0sIpz5TdrkZer8T6dBpz
	 Se977EW9rCnQQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733
 compatible
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Ban Tao <fengzheng923@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
Date: Thu, 03 Dec 2026 15:03:20 +0100
Message-Id: <179630660032.127483.14718749623296498644.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 22:04 +0700, Nguyen Minh Tien wrote:
> The A733 DMIC uses the register interface supported by the H6 driver.
> Add its compatible with the H6 fallback. The documented FIFO-status
> reset value differs from D1, but the H6 driver does not access that
> status register.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>

Please organize your work in patchsets targetting the same subsystem.

> ---
>  .../devicetree/bindings/sound/allwinner,sun50i-h6-dmic.yaml      | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

