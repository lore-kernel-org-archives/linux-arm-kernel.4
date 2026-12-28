Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7D9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CTyv+NlB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/QtjhBF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FUMhbCsGoe9wk5oh1AEkRPfdSQ4P1Cahz4RSJVddaJ0=; b=CTyv+NlB6FQ10nb5W2d2Abmt+i
	Hj6+cbIS5OWh3uQ8wYR3CGpdW5g+B+j1gZ4wxcliUrvX9Sy32u/t8WEom8nnninFZvFfePRCJdUbB
	MvFhuCL55oujkOUk+TTYvOnNo1x1c2EPx3arV1+V/1ldcVz31h2beH19JzsoRogPOYdE7dv3ZuWZm
	moo84svtdTvYhkf0Cmq2dBDdd/jVHD5g/OiovJeqrUk46IwFb2dE+y3zFowyH/mY+LZ5Os6knevbc
	chGklimWFVCPdErvMiEBoNMV5ehASa2tmjuvZmednroxJa0e25XecZbrvrSIT0ApCwhfCzbSGGFof
	pH+DCCLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC56-00000002Tjv-0uTu;
	Mon, 28 Dec 2026 14:52:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC54-00000002Tjp-12rC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:52:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AEA9F60A05;
	Mon, 28 Dec 2026 14:52:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF201F000E7;
	Mon, 28 Dec 2026 14:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469529;
	bh=FUMhbCsGoe9wk5oh1AEkRPfdSQ4P1Cahz4RSJVddaJ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m/QtjhBFhS4WrZlq9p3Z8YueCzkvHJWU0QFLIEjGqPHfayoFSDPpoDzONVndOblWl
	 7BR+TrErn/D5OG0w1LDnsNFgQDn7SAN3pF/3uqx6gvTSJj7zJmr6odvUbrhdzM7lX9
	 cIOsw/LFEa/PfJP81GMQ3QFN6TvWh8cZx/zHg212rS6LfsOaK5fRS3UWrdt2nk+HJa
	 vfAHqJ7QncePd2/iX8M+byTcE35XQ06wtnvSLgEb/1rjoudjOsfT8LCStqIaW9COS7
	 vqWYdB2+/el0LYfQuANjOBYnQMIjE5G6S/Jq0TwVNI4BHBRlUdcCQ8hzJhj8g34NXN
	 auQetOp0fZlXA==
Date: Mon, 28 Dec 2026 08:52:07 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Sam Protsenko <joe.skb7@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Brian Masney <bmasney+clk@redhat.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-clk@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu:
 Remove define with number of clocks
Message-ID: <179846952709.4169706.11741189941324759537.robh@kernel.org>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
 <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026 16:18:16 +0100, Krzysztof Kozlowski wrote:
> Number of clocks supported by Linux drivers might vary - sometimes we
> add new clocks, not exposed previously.  Therefore these numbers of
> clocks should not be in the bindings, as that prevents changing them.
> Remove it entirely from the bindings, once Linux drivers stopped using
> them.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  include/dt-bindings/clock/samsung,exynos7870-cmu.h | 7 -------
>  1 file changed, 7 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


