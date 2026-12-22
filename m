Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1D7606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rcbghTiF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNzHDSS3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q/w/z9MDc/SJWyUX7ARoE1WobC5rDeEuGh08+cJUkYw=; b=rcbghTiFqmOzDDmu5ol42wNcIB
	cDZdnqDlWqnwmAdgOULDNzk/GGAFt8AoGBmW8BpMCCecmfkdR9WV1FZ7hm4CdRj2M2Weoctje3o/B
	E1+suw4bvFsdV4iQxD/bkNFE57rJ29AH3MfhrwmPkrO8vUPSfKy3yf7zBm2YJ3k5uHzk10lNNa7+l
	GXW8tGGSIskJ3GnqWYJeGer0P3c/WVoFCQA3ocPrgGyZ0mjLDGBsGWCj25JTd19NqaYUsrPspliWJ
	4qpA/Zx1Kd7XZ6wPUida8iRj76XiCHgTjEblCBBKymgLoDLJHkGkj1QGLh2angcuBwz31H22AljWw
	6Oc4nHvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyEK-0000000AZO6-2yWS;
	Tue, 22 Dec 2026 11:40:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyEJ-0000000AZO0-1bOC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:40:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BACEC62147;
	Tue, 22 Dec 2026 11:40:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78281F000D9;
	Tue, 22 Dec 2026 11:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939630;
	bh=q/w/z9MDc/SJWyUX7ARoE1WobC5rDeEuGh08+cJUkYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VNzHDSS3161Fh0tS+jvz1n0vm1SmfEaoz8BabN6paOv4ISnbQ266tQ7XctCjAudeN
	 wtH4iV7knWKsmWZAtcbvhIORu6JP7CFh8uFQKe+L9pKDTyIe6aHvCdSEFumPNlYQRu
	 jwlti94APXKt4NxxlaD/tfNQtPQ/fu6AD1eKDpzBaW5oiFA6O7IC4fA1M9XKec3QgO
	 tEanVKg/NBk/O8KoIpeo5/j0GdIf+qkLY7MmI/nAAlBKwXsGFiGr550nTTIDUclCrO
	 O/9RVQx4+RCT9Y84kSEUoxMmRfzOwaDLPFIY8qVnWvt0bYTe2v+sl46TgOQoKQsGmn
	 aosYJHqQUVQaQ==
Date: Tue, 22 Dec 2026 12:40:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: arm: sunxi: Add WalnutPi 2B board
Message-ID: <20261222-favorite-relaxed-angelfish-b08cea@quoll>
References: <cover.1797812116.git.iuncuim@gmail.com>
 <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4cf8c81c4eaf17a4b0ac9b71d485ee3b6be91e65.1797812116.git.iuncuim@gmail.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:45:32AM +0800, Mikhail Kalashnikov wrote:
> Document the compatible for the WalnutPi 2B board, which is based on
> the Allwinner T527 SoC.
> 
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash

Please run scripts/checkpatch.pl on the patches and fix reported
warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
patches and (probably) fix more warnings. Some warnings can be ignored,
especially from --strict run, but the code here looks like it needs a
fix. Feel free to get in touch if the warning is not clear.

Best regards,
Krzysztof


