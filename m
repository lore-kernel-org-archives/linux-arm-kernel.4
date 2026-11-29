Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A337E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PeWQtw4V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYfD7xR5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tYv/K/IN9UtswazjBRrlj5SxDhDpLWzOxwKu4Jm6iTM=; b=PeWQtw4VqpZ+gDB39+opdp4Xmr
	UIIfNlS3hhQwpzZPEQ8wdbMvV63rK9C9vthi7hKMLOL7nN8kZdWqRNjXijzoVVYxABQq7HiUFyJeG
	ybDVwF0OHekXb2XrtnV1jmOh56NPkPJIynvnh6tdbvS0eFAjnuumzg21e58UYW/nhU5kqWky/872J
	yXf7v5vwJnus8LgdgVbKj4jxDzRMQc6LfYGSsyiGU4egJqEaasI5uzeGBLPggO0Tpabp1bjKIenAc
	DcPtOpMuBeTPhQXhoq/gI7XHHE7toTmjoVfkn9geK0aelqJkBJhIsrjNxGCBUKKRJ6/32R3rLUvsQ
	oRNSUYnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcL6-00000001qo3-2NJN;
	Sun, 29 Nov 2026 10:41:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcL5-00000001qno-3DeU;
	Sun, 29 Nov 2026 10:40:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E98C860E93;
	Sun, 29 Nov 2026 10:40:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97A41F000C1;
	Sun, 29 Nov 2026 10:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948858;
	bh=tYv/K/IN9UtswazjBRrlj5SxDhDpLWzOxwKu4Jm6iTM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SYfD7xR5qgRQ6ap2Pg71F+30PAkWRj9RwVuLoLMkbqowEr8eJFHgmJz0MUWzqCkL1
	 FiPSkzwK0k6SRwym12bJ7pzVaHJ5OURjq7X+uhNqNgYFHDRK+qcP2gqxKNMtX4eKvm
	 7HMg14FQs7tuhAUdQBPVZxLOHUmYwnbp7uJh5HglvchCFx+PGU9Kx1MfIfBQ6ZyAeU
	 L6W3cIr7IkQPPHO4gi496zl5I6g7IHYha889QjBw4E5uQUy+n1RuK1IXPQEaOJeS1v
	 fz7ZY0REJoM6sO7hudav6nP6NUKO3Y1gYNWRr36z7+E6L3pl7KmlLr8Ndm5DpYf2iE
	 H/x3hCvUkZ9bA==
Date: Sun, 29 Nov 2026 11:40:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, cylee12@realtek.com, 
	afaerber@suse.com, jyanchou@realtek.com, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-realtek-soc@lists.infradead.org, james.tai@realtek.com, 
	cy.huang@realtek.com, stanley_chang@realtek.com
Subject: Re: [PATCH v17 1/9] dt-bindings: clock: Add Realtek RTD1625 Clock &
 Reset Controller
Message-ID: <20261129-hypersonic-copper-panther-bfe1d3@quoll>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-2-eleanor.lin@realtek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124023558.4088635-2-eleanor.lin@realtek.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 10:35:49AM +0800, Yu-Chun Lin wrote:
> Add DT binding schema for Realtek RTD1625 clock and reset controller
> 
> Co-developed-by: Cheng-Yu Lee <cylee12@realtek.com>
> Signed-off-by: Cheng-Yu Lee <cylee12@realtek.com>
> Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> ---
> The reset IDs have been accepted:
> https://lore.kernel.org/lkml/1e434e5ab047b503e02e9ed9f3eb0aeb173d5602.camel@pengutronix.de/

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


