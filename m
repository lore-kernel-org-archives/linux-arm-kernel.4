Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D098606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G5yEcIjW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMCkz6zP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MRsCODCwk5oReaV42PmAo68P1vHI5jbHLP9PHDm6k78=; b=G5yEcIjWc8PTZBTyB/+VvJTiJH
	XCNSFkvM4vwskYtzKWW61arJpdQFTJDi25vzzMWu5lKw5hpImRzmd0S+WGPAG01M+3UVoI/Cipcp4
	8gr9jmOjfWClNdLZqezajd8Aame27ohkqpZhOYCH+44ZdN6NSMx3a4FWOQ+u2Noe5CyQ0BRmfyMxr
	K35GKYuk9bvmG6eulQcZoNKlRIIVhzR84laM5VOgOEiK8siuAplOhBoV4/S+XmY0p7bbJr4oKf1bs
	PTusWm3jdw4hMgoojCrkvt4Ys/nnDYR268M9hWENiKcw8gK0cy3UYuTZ8eJVB1gJ61oZ10JMoofnm
	RLmHZbNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0MN-0000000A2xN-0fG5;
	Tue, 08 Dec 2026 18:56:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0ML-0000000A2x3-2ov8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:56:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D79A42215;
	Tue,  8 Dec 2026 18:56:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41C41F00A06;
	Tue,  8 Dec 2026 18:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756177;
	bh=MRsCODCwk5oReaV42PmAo68P1vHI5jbHLP9PHDm6k78=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMCkz6zPhSR6HxLqUX/Jnf7eRVqmHMX4ASx/6TWgpU+kgoA6oistDKRZ0G9ZJb/2b
	 cT84XctW6WZThm+dcfPF6PRrkdmpUvriCU6SpzrgccBhjybjy4882sMqD4rrKsEnoj
	 ljS+gmCDvIoOJT3Pvl0ojEuGivH/AIaEFynu3w5ALppiOY86fy/KYdNQye0VT5DcnR
	 tkWTqvtGXnOzoA0ih+A5Ny9zMauyxsTpoBsSaqnj2Ozk6y7+llaZlXKpesoDrLKRHv
	 se2u3Z/gM2zGyA9ZljVvc27CTGvKUcEJtHEPLjEGgxn9LG5Aw8HPsfuNOTHGAtsOfk
	 Ic1Otn7PqxxSg==
Date: Tue, 8 Dec 2026 12:56:15 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev, linux-media@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Subject: Re: [PATCH] dt-bindings: media: sunxi-ir: Add Allwinner A733
 compatible
Message-ID: <179675617481.1876482.2095701160691536813.robh@kernel.org>
References: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>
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


On Wed, 02 Dec 2026 22:04:38 +0700, Nguyen Minh Tien wrote:
> The A733 main and always-on IR receivers use the register interface
> already supported by the A31 driver. Add the A733 identifier with the
> A31 fallback so future SoC nodes can describe these receivers.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> ---
>  .../devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml        | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


