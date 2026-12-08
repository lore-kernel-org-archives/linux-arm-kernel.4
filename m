Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C803606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BE/PfAHs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzlFGfAA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WuNB4DS343ichtcCOFxEGmFaNHsIBdSMXawxasAMeZw=; b=BE/PfAHs/6PtceNry+ry5SZb18
	7H/hekEuxJ5dHKx8PtGxP06HxyHbMG5M+vIz3ZidceerNCPZDk9bUZLYoZ3N9CIi6+sTIzuJcM6lG
	rjEXvqzNmRX9VHrWYZefz4SYn+DOPf/BP8CmB4tT5D1fGuqVH4kEogT/REcLKpmyXk1br5EvvQagk
	eiApRufrj8eBfQ34PQkhhPRKE0YLiFoxx6r4/iRPp0UFTIMBbqWfqK/SesYIhvQzPN1AwRRxq9Eji
	81s3l6e0BG+n1a8Hj3Dg0TVaERoUREDd7KRgrxld/Rarz/BalogU36pkTQW8KkH0UFuFNoIEXdQ+V
	52uoizWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Mf-0000000A30S-1FtP;
	Tue, 08 Dec 2026 18:56:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0Md-0000000A306-2jZO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:56:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B1CE600BD;
	Tue,  8 Dec 2026 18:56:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897FF1F0092B;
	Tue,  8 Dec 2026 18:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756194;
	bh=WuNB4DS343ichtcCOFxEGmFaNHsIBdSMXawxasAMeZw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AzlFGfAATDsVziypd661oGhitfGDQA4kiPaK/GUDqBICd23p6En/JTMcxVBPNTyGX
	 +POqOxB9LUttwvV/MFLY19gzNUA/MzkB5TunjPpArwXRyNTaYlxnuJITz1CYWiAt3k
	 PpKQLcz50JPHPGGwCA0hqELRqIyTXUc0+Klik2mSybqsVA1sq1dexYfDBYoG9ROUKX
	 muJwc/mRO8XMQMb3VLugaxjIpJxXpGfGIsFu0sjusiFPDiFFgNZrG0/F+5dDc+ItEC
	 iC18wxTUd+T1iPJtSv2ks3y5jBMBmNlF87KvWLxpcWviRBCo+C68n7UMi8veA15ABO
	 5sYHxdKkDUcUw==
Date: Tue, 8 Dec 2026 12:56:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Pavel Machek <pavel@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-leds@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Subject: Re: [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner A733
 compatible
Message-ID: <179675619257.1877058.16816899302443416224.robh@kernel.org>
References: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 22:04:26 +0700, Nguyen Minh Tien wrote:
> The A733 LED controller shares the A523 register interface and can use
> the existing A100 driver. Add its compatible with the A100 fallback.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> ---
>  .../devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml     | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


