Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13795606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxHzaAfK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8+/MLh5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Flh0Wiur00m3OZ7n94sr2ZZmxuMg+KjB/ikav9AxTE0=; b=mxHzaAfKEQzRfpXBzm26/k3fo0
	NO2gjbnSt6Jji77EisHZxML9afbJwMOy56EAJDpQ50QXnVkXR8uZ3Sko2l+w99MByHt3UZqf1Slj0
	TgKwuL3HLthMMSE4Wpfu1yfkPV2i/vy6faZohuNc8W2wRnj/RMSCtNQ+DqLl+622oUNBWM5wkUEpX
	H9zfGcxZPNI3ImjlezVNlACN5NCvZXfeSfcGQjxu8kJ96Mhz0wOyesVtncb/qYlxQBrkh0xfU5XxQ
	yZPqKQS2lbqTnulwHeS1ZmJWpqVymrO/gDKPY/Pitpp4Wk/ScD+St0cMQp2kwo00219ekkq+rZk8w
	TGM5qyzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgD-0000000AKfg-12rV;
	Tue, 22 Dec 2026 10:01:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgC-0000000AKfX-2N7P;
	Tue, 22 Dec 2026 10:01:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AAB6D60C9E;
	Tue, 22 Dec 2026 10:01:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84EEC1F000D9;
	Tue, 22 Dec 2026 10:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933671;
	bh=Flh0Wiur00m3OZ7n94sr2ZZmxuMg+KjB/ikav9AxTE0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G8+/MLh5DZXri/oqXcu4h7877jpzxH/LQVoH1VFmhtMCKZkdnhR/KLcywtnFf9k3V
	 DyI2ZtKboc5F4RkVbjXmkVODw5bpo+5CEXrv061aNljIs4nHyDe6caMqmKfdCiPNJQ
	 MupkPOPKofxSjMwNBaONXJr18SN6DFmKgOBBpd9o1rwpXTgNWvqjYTE1bJYc12o65i
	 c4Cwkky7rqhjscvQYQcZ+wqvi8v2cHI2VL695tgVa3Ub0IqZBLLy4iUJZLaVUGiHVJ
	 dP/9wXXxL5gB7AqohoxuuUKCPmmus2HtJ++upcgTwIz0Eyov13aQBHLJLSb8VFGnTL
	 Z2OPENQu8e3aA==
Date: Tue, 22 Dec 2026 11:01:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Rob Herring <robh@kernel.org>, Matthias Brugger <mbrugger@suse.com>, 
	linux-pm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev
Subject: Re: [PATCH 1/5] dt-bindings: power: Add MediaTek MT6797 power domain
 controller
Message-ID: <20261222-caracal-of-satisfying-fortitude-ff09f3@quoll>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
 <20261213-mt6797-power-domains-v1-1-2bb5854f6ed2@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-mt6797-power-domains-v1-1-2bb5854f6ed2@protonmail.ch>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 15:26:09 +0000, Ben Grisdale wrote:
> Add a compatible for the power domain controller of the MediaTek MT6797
> SoC.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/power/mediatek,power-controller.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





