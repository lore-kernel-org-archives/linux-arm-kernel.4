Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C234606A685
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 10:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCOx48OW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7MqELm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+MJkhgIRspja9vJrWJ4ywKnJ4A8zgqNTpa7+T1csXB0=; b=CCOx48OWcEVhlm3P0MU8ihdP2M
	Tqdm0PE/cTirsOMGEf51AxrGstvwwSEM0kFwEvAYfqNMcpuSRfUIZIESReGZzgZ2mx/GMU/evQ6ge
	BELW3mRRSuQNLlVozk2Wm17huKe6FhmKSeixDZzKt9+tX8sXOW9TK7TaHoI0mFO2mAxeeRyNsYbpH
	d9lXWyT5bqeU3UmwarSP3e10CZLjBQBavnGDX+NEN4HCixgo7RdTLlnUN6QVKTm14ddnBZEem6pjo
	rxhXrO72KQ6XiKCaom1tXkP5CEAThcLZAJe1Y/GaW60VHg5IZF6noi/dqFfm4mgv8vv/MeoiewDPO
	L/MjVg4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw3q-00000002LTn-3fuo;
	Sat, 02 Jan 2027 10:10:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw3p-00000002LTW-363h;
	Sat, 02 Jan 2027 10:10:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5830440DE9;
	Sat,  2 Jan 2027 10:10:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524151F000CA;
	Sat,  2 Jan 2027 10:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884605;
	bh=+MJkhgIRspja9vJrWJ4ywKnJ4A8zgqNTpa7+T1csXB0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S7MqELm5eBqdPYAusv2+m/deGoEyz4AsOLmu/1ahwjbYwRK+w3ImVFLkPt/52f+6H
	 eHyz4yTU9uV9daWguOJTpu+5B7d6oq6G1Dyh4znzG9NNSFLHqCJKHWzAIySfR8sOCy
	 eO73mjKHxH3LM4Yz2bzjiKR+jRKy6F+4zP8/gchMQOEb7IFevHfvEIaW8PrGQG0WZ0
	 tdd3fXambFt6I1B9CxdknJqKrOn/zWF6JVuJmv4y8UsPAhQkSgPf4RlZn1vj5+8GvJ
	 5oK8xWOoRUQ6F+aFJne625r5cmi+qDDqB/n/GVj8TVQBuM0c1QMmw28ph07axhBT+k
	 Ms32KMOH4oeJQ==
Date: Sat, 2 Jan 2027 11:10:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 4/7] dt-bindings: watchdog: mediatek: Add MT6877 watchdog
Message-ID: <20270102-debonair-neat-hound-7abff3@quoll>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
 <20261231-mt6877-initial-v1-4-f92ca163cf21@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6877-initial-v1-4-f92ca163cf21@erikinkinen.fi>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 01, 2027 at 01:54:22AM +0200, Erik Inkinen wrote:
> The MT6877 watchdog controls the connectivity and GPU resets in
> separate registers. The MT6589 fallback would select a single reset
> register with a different layout.
> 
> Give the MT6877 watchdog its own compatible and define the two reset
> IDs independently of the hardware bit numbers.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml   | 1 +

Please organize your work targetting subsystems correctly. See
submitting patches.

Best regards,
Krzysztof


