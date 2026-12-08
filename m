Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F14606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GqPnsADi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqlNU8VF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KB3UOhzbHJ6o46v0I//Xenp9/rUP0fZ9O7RYgRbMXFs=; b=GqPnsADirJ/RTz0jOeUJRom2vj
	0dZD9JaKzLxjBhUap+4GW+v2xovE9a9tfiRv20/93WgQ74zzG8yjl2Sw0auR8h9PZyqc42CRlLekA
	ixZthiiKnUg5bABYuQZIw3e9R4+/LP3ZzMZ1cYDM35/tneQSZ8o/NPbEzo4UWur8BVDvUGEAucAJR
	T1UJIVVqvARyfkLdAl/9UM4TzAbl81HGZF/zD2IVlKkVy5uYQx2Jns24XHO3lwpIVkaIOvfjIzRrq
	6R2qkV5MKNl0CiPFzA3kuYSUdKsSNVOU1a3mWS5mKMxO+Q34bm8z9XZXxO8CtVRtPS6VXHdEJ9oXS
	qEYO+Ylw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0NP-0000000A3Ag-2AYi;
	Tue, 08 Dec 2026 18:57:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0NO-0000000A3AV-0TAr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:57:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D967600BD;
	Tue,  8 Dec 2026 18:57:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082CF1F0092B;
	Tue,  8 Dec 2026 18:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756241;
	bh=KB3UOhzbHJ6o46v0I//Xenp9/rUP0fZ9O7RYgRbMXFs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LqlNU8VF4/Ord4MxuPLZCPeJriLlQ3bvJ7bD2qUNiGdwxNcWS4OW6+hmUnC6NX6PZ
	 3T7xHfiVkoYu4pkQzGe4L76NhA3PFYjb1hcPBqkuPNOO1tLT0J1BXTSV0RgcNq1Afq
	 JrSmgN8YWKx951ScTAN+w7Wsc7ZYPWb3ybypCfirOwWf4GkcVJzC8WI0r0X9dI/59E
	 XjiBMp7jtJh8uXaH/nvGQ1ZlsrVD+vpU9fV7VgqhHUQ9OzBA9zzSkI+F6E41ts99Xs
	 2AXN7+R0kwFfZsE8DheFjkFCxx1ze5qbiFx9Youweb5nVlUhNloY48zp8S5euMpd9w
	 BJe44K0zdAJ1Q==
Date: Tue, 8 Dec 2026 12:57:19 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Matheus Barbosa <code@matheusmbar.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>, linux-kernel@vger.kernel.org,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	linux-arm-kernel@lists.infradead.org, Nishanth Menon <nm@ti.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: arm: ti: Add Aquila AM69 with Lotus
 board
Message-ID: <179675623903.1878539.8398703123685780527.robh@kernel.org>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
 <20261202-am69-aquila-v1-1-b0cc598db8e1@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-am69-aquila-v1-1-b0cc598db8e1@toradex.com>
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


On Wed, 02 Dec 2026 12:42:18 -0300, Matheus Barbosa wrote:
> From: Matheus Barbosa <matheus.barbosa@toradex.com>
> 
> Add the Lotus Carrier Board mated with the Toradex Aquila AM69.
> 
> Link: https://www.toradex.com/computer-on-modules/aquila-arm-family/ti-am69
> Link: https://www.toradex.com/products/carrier-board/lotus
> Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
> ---
>  Documentation/devicetree/bindings/arm/ti/k3.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


