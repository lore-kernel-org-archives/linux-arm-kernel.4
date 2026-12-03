Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6B8606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ggl/+i/k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GESnNNZ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eUnGNvIA0ZL8686aKW0JLMqVbzX826B9beUWf26dEcg=; b=ggl/+i/ksIXOI1myBpX/uZxHV5
	ruTclFqgN9Rd3os1OeahO74uPyzWzXewc9WaeW5gHA6MUnpuF9epLiSJYYNKNSolnfI3u9Os/VttL
	9VpdJuAWBh0SsWVoU3tpgtRewPctwWBxQ3gzvgvWdsQLSBFcyO5GgLmmrHCNtmwk4pjGzvlo9PJ/O
	1g5U5Xx7/XTfSOX1JCHOI/3dnh/wvp1E8B4Cir0rMHx2dMpmtv8qwkg43+0pSH5HINK4ay1QTOnuQ
	LUf703+IolS9lH7sik0BS+UZm/ZeitNswn82n3cwBjfOXf74o/D56uyDV/pV7BA3TTPWvir0iiM5f
	/3osLlpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA75-0000000FLps-1Ov8;
	Thu, 03 Dec 2026 16:56:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA74-0000000FLpV-1DSe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:56:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6148262BED;
	Thu,  3 Dec 2026 16:56:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB1E1F0089F;
	Thu,  3 Dec 2026 16:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317012;
	bh=eUnGNvIA0ZL8686aKW0JLMqVbzX826B9beUWf26dEcg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GESnNNZ7s2zSlT9PHu9fRCCN+kjX9OL6mQdKzCrZ1SeK+5i2/ont2aLOC/DsBfJRo
	 RxC84xyur2pvS9hO5dD/ESUC/OXuKZgC/TxaVnTVddOdlzC/o6OkJGETdABrUqOJMo
	 3ErVr1xwoiGkKLFc5tqcMN9H7L9DX/Z8Ea5Sz0RdKbYVTWAvRXizE7YrX5ragY4Ndr
	 eVTF8+rdFaAwCz16sS+H6QvAqcCX/p959sPxlziTyiGZ3BcohCmI0osdTmsS65EK9B
	 3wtWBjVodqk6LqiuXj/DLMmfx4FIpC4xQFgjMvqTKvuNbo7Z/JdwcxfAG4huKakH4i
	 i8vwrhwBRIxxA==
Date: Thu, 3 Dec 2026 10:56:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>,
	linux-clk@vger.kernel.org, Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Stephen Boyd <sboyd@kernel.org>, devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v6 2/6] dt-bindings: soc: Add Cortina Systems CS7542
 global controls
Message-ID: <179631700968.3479928.13263371376572551107.robh@kernel.org>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-2-553dc4c01460@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-cs7542-syscon-v6-2-553dc4c01460@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 15:00:51 +0300, Fil Dunsky wrote:
> Describe the syscon containing the CS7542 boot straps, clocks, resets
> and pin multiplexer, including a complete example of its child node.
> Define the clock gates and individual reset lines used by consumers.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../soc/cortina/cortina,cs7542-syscon.yaml         | 76 ++++++++++++++++++++++
>  include/dt-bindings/clock/cortina,cs7542-clock.h   | 13 ++++
>  include/dt-bindings/reset/cortina,cs7542-reset.h   | 18 +++++
>  3 files changed, 107 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


