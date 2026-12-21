Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCC3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rN5w+Wot;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kweRVSTm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4tALHK3BzyKiAnv9j1oqPU7br/JY/alYU1oZo3n6cxM=; b=rN5w+WotSfqrr9eDvDSJsZwv6c
	e43IxfrPVYgu2PuG2shaEUjHcqxC8w3DbLjwAQCUyN/PetIRKwvM6tSlur34KExKaNqYhVQGFcAgf
	mI618CXnvlCkJrt3nTKMVT3NJo/MI5KlA5tJiGYkb3YFA14LnCE3l3nfH+Jp2Tx4m3O5uP8qLw9Ko
	N76sf0C712sREGW1ZMgfx1aWYUcxs61mU5RPVZeHbFAUcXzj7/iCYVE4rmLJhGSHzz22rwXNy4AWK
	5V4jyLIaK7kHRCClp4PaOERzswNb6RZwGitSorRVxGVBKqchXRNydbSTFGHWTnFVIWqFtQvU3jycj
	78+AAeCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa4T-00000007fQ2-3rSt;
	Mon, 21 Dec 2026 09:52:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfa4Q-00000007fPF-1q2u;
	Mon, 21 Dec 2026 09:52:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF62E446D8;
	Mon, 21 Dec 2026 09:52:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216F01F000DD;
	Mon, 21 Dec 2026 09:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846761;
	bh=4tALHK3BzyKiAnv9j1oqPU7br/JY/alYU1oZo3n6cxM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kweRVSTmuIUjtlAwwxcYE1Lyh3Bc12r2WtRjW8o8RLJWHvNaJ5CDWnFdo3gTToeJa
	 BYxJhZgjJ6/xbr6rqHt37PVPJUsaQ8o2XkFxt8lKT8SMaIpnj6glHL2bIHv3MiPH0Z
	 V9+SVI76xNYFgUOG0MklTu6CHnXUeiBe1ScFuQdiGcC65Axpsvmacoynr3w65+d1+C
	 IKk8frp0uZH18tE1OqeULJJFWtfg5wJtJC9B+pCRyUrVX3Fler2x93EtxZ9O6c2hI9
	 FZDdRsRJ5ClHhkRI/htzIS+9kys+K8+w9Jr7MYgrzq1mAM+o6GAUES0C6LfarOK03h
	 xbSaHfNQHKTuQ==
Date: Mon, 21 Dec 2026 10:52:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: soc: amlogic: clk-measure: add the
 bus clock
Message-ID: <20261221-primitive-stallion-of-bliss-2e8596@quoll>
References: <20261219093827.1038690-1-tanure@linux.com>
 <20261219093827.1038690-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219093827.1038690-2-tanure@linux.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 19 Dec 2026 09:38:25 +0000, Lucas Tanure wrote:
> On several Amlogic SoCs, the clock measurer registers sit behind a bus
> clock gate. The binding has no clocks property, so the gate cannot be
> described, and it is turned off at the end of boot as an unused clock.
> After that, every measured clock reads 0 Hz.
> 
> The T7 measurer does not work without it, so require the clock there,
> and allow it on the other SoCs.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





