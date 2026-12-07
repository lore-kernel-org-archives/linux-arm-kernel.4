Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C9F606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4LYPbLSg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yisiwd4k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m0VlylRZVz/Fj033d0jTvBl8CMiNrOJlNMkNyIJacdo=; b=4LYPbLSgcuhoFTOghY/aAYI/SR
	cdRkx16iEv4qbmlv13V0RHqS5fyB8TeRmOIl9WDrrf9ZNM7ndSwEq17L/JqVrhOto0GmQH2eomHcB
	2oXEP0lCBr7oaD68zE+qieXYg9g2KUVZmORxNL8jUhMVf9ipFaEQI92LxG10P7RvWCNRlGo2Zm12a
	l0MXLSiuRD6jeMl3YHbKPCxz/MGbWrXKnuwfhb1j+idDoVyf8blU/af0DUBjEJX1WR0a++sSmZqAa
	cyKz5hqisFuS4+4wqdUanAoFaGDc3Gg4H0GDULrE98Dt+J3xbQG7v/WYII6ABeg6qRC6sNlQCio0F
	feEZQz7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa9M-000000065tg-3RGI;
	Mon, 07 Dec 2026 14:57:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa9L-000000065t3-1YVZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:57:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 15661414F4;
	Mon,  7 Dec 2026 14:57:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B117D1F00936;
	Mon,  7 Dec 2026 14:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655427;
	bh=m0VlylRZVz/Fj033d0jTvBl8CMiNrOJlNMkNyIJacdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yisiwd4kJmAThxVzazBLNBeg4gWNrAwH5C8v3c4N+sjvFWsQbwnrWx2mmmf2O/BB1
	 /yXR5n8ryiPVUxMwGe7SJ0V4VLuA668XowM5C+kwRLItHeOqA9kiRbbyOrL4q1IAam
	 YpMqPDsETijlgAbUFfF9iCrtvOhkbm+aVjYxKA8O7rJvUgUlJkOxFlh3rebfrI9X7f
	 j9gxZ8MLpJ8q5o530R0ia8Td+vKYaQ6A8WVRZEGFtEjlmjXLgLUsdpex/CvlijjLBF
	 WdamJe0uTfzMm2md9ZGGVuTh6RfpsmQBYq8+uoigrGwCZhOxhuiRIH/WpBI05jTfYi
	 yY+b/+wxOOktQ==
Date: Mon, 7 Dec 2026 08:57:05 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Olivia Mackall <olivia@selenic.com>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: rng: Add Cortina Systems CS7542 TRNG
Message-ID: <179665542475.4058350.2054796541232527089.robh@kernel.org>
References: <20261124-b4-cs7542-trng-v2-0-0192937b44be@gmail.com>
 <20261124-b4-cs7542-trng-v2-1-0192937b44be@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-b4-cs7542-trng-v2-1-0192937b44be@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 11:20:19 +0300, Fil Dunsky wrote:
> Describe the Elliptic TRNG register block and its reference to the
> shared global control syscon.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/rng/cortina,cs7542-trng.yaml          | 43 ++++++++++++++++++++++
>  1 file changed, 43 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


