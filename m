Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA98E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IQNOiRxK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwAe9Goh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q/16eQuRSBT5Y+ZBCPh/GjhwpFWmWUVomMKLWgOJt2s=; b=IQNOiRxKQt3ANUuaH7H/rlCziK
	7rfqo8qVKL8ozWx7LViisnHxOQ6jI9m36hK6hPBzQsxGGjRcke+VQNoI6LoE9Lz3FMovcFQc9zwjJ
	sQFoRVQQp+nge/OWSh8SapExu+h+5x8p7dbBxBSTjEV3HisPx7kj4FB9xoMoA7GGlywNwJOk6/T+2
	TeUqO4EaOWLF8vQbJ8/5mbKL3esMwwXUFnOSvQCWzApLNjJiL0GGsP5VPrSv3cr8988lJ8XgEqJnH
	5Z0uw79sWAmk6XgYvSriItaMofG5ogg69vdTdWK8NEcRbHjYBR3hnxTdPXcIwLRWX7SB6a1P4GIDt
	4HgWjPEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvDk-0000000A4c8-2pMQ;
	Tue, 22 Dec 2026 08:27:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvDk-0000000A4bt-0OdK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:27:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3BF861D2F;
	Tue, 22 Dec 2026 08:27:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C75151F000DA;
	Tue, 22 Dec 2026 08:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928062;
	bh=q/16eQuRSBT5Y+ZBCPh/GjhwpFWmWUVomMKLWgOJt2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gwAe9Gohj1PiqWiZG/Jc13AM5oc5MBUB6cnr5lXpzE785afNnwIle9vgcXnWTVuam
	 Clv9sLGJp6Mqhsy7LbO9WXX7JtRcrjV/Cl3oEWR/3qtHpQdXVrKCyKG+AJ01owzVqe
	 l3eVMj/wQ3wRAZaWaZnlA847iNLqFANK3nLeuL4YJC3zAzB6aOQb/yVJUSEkIBQorf
	 GWO4n0D01UqYTDJwtpZ0cKEX5g0ZZyiwDl8Y9q1hYOwaGsYgjENotHLSuvrYzOH5qE
	 ZfnJsrw26GXQAb/N09rW9urWTqy8a+zCVu4L1Ryp1pTd4nxCb8cqGJuam2NwhtFWXW
	 pc5eeTRJbhwcg==
Date: Tue, 22 Dec 2026 09:27:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Tim Michals <tcmichals@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	linux-remoteproc@vger.kernel.org, Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Rob Herring <robh@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/7] dt-bindings: mailbox: Add Allwinner A523 message
 box
Message-ID: <20261222-thankful-daring-caracara-797d15@quoll>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
 <20261221165702.2096171-2-tcmichals@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221165702.2096171-2-tcmichals@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 21 Dec 2026 10:56:55 -0600, Tim Michals wrote:
> The Allwinner A523, A527 and T527 (sun55i) message box connects the
> Cortex-A55 host with the HiFi4 DSP, the CPUS power management core and
> the XuanTie E906 RISC-V core. Each processor has its own register bank.
> A sender writes a message into the receiving processor's bank, and a
> channel has an 8-entry FIFO in each direction.
> 
> The host bank has 12 channels, four for each remote processor. The
> binding lists all four banks, since the host writes to and reads the
> FIFO status of the remote banks, and lists the bank interrupts in the
> same order: the host bank read interrupt and the write interrupts of
> the three remote banks, which every A523 has. Each bank has its own bus
> clock and reset, and an unclocked bank drops writes, so all four are
> described.
> 
> Signed-off-by: Tim Michals <tcmichals@gmail.com>
> 
> ---
> Changes in v4:
> - Drop allwinner,tx-done-irq: it only chose how the driver detects TX
>   done, on hardware every A523 has (Krzysztof, Sashiko)
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





