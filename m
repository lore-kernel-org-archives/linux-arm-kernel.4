Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D65F606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p1WETk90;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Td4qGu3Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+3o0pIyJac2JtFOoYtuKvpBBoKtumr31hktjMai8ndg=; b=p1WETk90wRyIXCJjOhtU4FPntC
	c7n4svQngakhDzMiJftrGXrbB1fkj6Xx5zTCzs40Bu8yx+D63wQVwYjgwFRNFmhONhZIM7Q+SyuiX
	0nN4depXLgnIM/MkINdyBDzJhzV2+SwIptHeTsJYl5R/8xHOdQlK1dG2zkuQYPUc+h2gaU0xAtBBu
	jrvr52/vVghRRB/tcognlHDOqR1FwOxRmVVMit6hy/rGsjHFYOZCuvTuv6dQxlDRGDWx69n9Jo8UE
	/RIPQKxVUWqG/umXMzjWdeVANcMQnqifewgLAqLYF1OoNYImjZQN6JWPYybw7Z4rOSMx5TUjmX50c
	C2j/p2gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfatx-00000007lGV-1U9A;
	Mon, 21 Dec 2026 10:45:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfatv-00000007lGK-3umk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 10:45:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC94043636;
	Mon, 21 Dec 2026 10:45:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057B41F000DC;
	Mon, 21 Dec 2026 10:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849955;
	bh=+3o0pIyJac2JtFOoYtuKvpBBoKtumr31hktjMai8ndg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Td4qGu3QSOWlMjGXf7QTBpJJ5qBocAQkedgzCc9CQgKgbdpzcpTv7R3HjmCSafL6w
	 2gmqzi0cIAN3QItBgRMvtD8nCvz30+qsf6qKU8wJEtrd8WTWzU+EShgQGRlqpNYDzY
	 t9oNaCUBzpsKZla7CzMs3Bk3yv37Ry7vrEeyr98iOLHfT4+PfOcxN8TToSUyEcdTsR
	 MyW9uqK7498I2EOgQgumnYuojVKFwYOCQYQ18dqDTcxjhj8bY/gpPnhqItZ8qglsNm
	 rzVgbf4Gfelw/ggqEXMwRV37A29NtO6yulLf6yNp7/Tr2ZTfIhd5jGbD36a2w1YLiE
	 fkMjwzCHK4wEw==
Date: Mon, 21 Dec 2026 11:45:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harsh Jain <h.jain@amd.com>
Cc: srini@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, michal.simek@amd.com, 
	git@amd.com, robh@kernel.org, sarat.chand.savitala@amd.com
Subject: Re: [PATCH 1/1] MAINTAINERS: Update ZynqMP NVMEM driver maintainer
Message-ID: <20261221-terrific-brilliant-peacock-b10fbc@quoll>
References: <20261208063259.739711-1-h.jain@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208063259.739711-1-h.jain@amd.com>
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


On Tue, 08 Dec 2026 12:02:59 +0530, Harsh Jain wrote:
> Replace Praveen Teja Kundanala with Harsh Jain as he is no longer with
> AMD and not active. Sync the matching maintainer entry in the
> xlnx,zynqmp-nvmem device tree binding as well.
> 
> Signed-off-by: Harsh Jain <h.jain@amd.com>
> ---
>  Documentation/devicetree/bindings/nvmem/xlnx,zynqmp-nvmem.yaml | 2 +-
>  MAINTAINERS                                                    | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





