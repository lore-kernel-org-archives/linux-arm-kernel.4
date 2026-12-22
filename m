Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2564A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OzgDmMLx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtPFOQuR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cuPiOJj9z2nqLocv5+8ABMWAc81Qu0k2XLJrxoXRH8Y=; b=OzgDmMLxgyRSBW8Gvt72U3gR6t
	TCQdo/5Gyr0F0hqPRQgrknWGjzJ2biUsliYfPJAWy4i0MP5kxsaOACausp6B0BiHMJoRpmEYL26j3
	e2nTtUfR2bNy8Y/eU/a7C6Rxqy2U3O/ozoN3MK30QYlPQGiIJjygwzyz0kMsdxU9uaZjhUrKAH6El
	Ry5VQyKufozOSzdyYdDG2eIgNNhNet4nCTDHEnDoBpfTfH5zYaHJ39Bw0ir6IiMk58OufNMd13rta
	lSFXRvzmdauYOq6usSoWaqg6vA05H5ypqUYHOy9TfcLDYuaRtzYIU7+DnTvBfDy7ewXccZsgN1n1a
	CUjgSy+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzRp-0000000Ai9N-2iIp;
	Tue, 22 Dec 2026 12:58:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzRn-0000000Ai9C-3rki
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:58:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BCB9621E6;
	Tue, 22 Dec 2026 12:58:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E451F000D9;
	Tue, 22 Dec 2026 12:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944310;
	bh=cuPiOJj9z2nqLocv5+8ABMWAc81Qu0k2XLJrxoXRH8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QtPFOQuR8VHTA4d9b9CTBaMqRq4pUsvqpMNXsbNM2E9HeElLCSK0QnjK0XlIcDyUJ
	 H9wICSsYqxTsgjp06+oP7+w9XIj/3eT9XYTIg1MssR1SCy52R79keU9h+DLXaU+EMa
	 e0SZwR0B2QOa9/CLNW32cqTaMM+4U/D70bk4FWpqj4raLv/1vDiI10EJzy5tWyjIsh
	 HW5axLja86+JtCXiNNlmw3ZaGK5ir84wciz8Pr6AB1vEhJMAXk6BJrA2yEHBLJinlC
	 jPeHy6gHRLbxMfbRv8JWtnCie5KG7BLe21iUuMhLilufvl1EeQb1IbLIln4zA55CU4
	 ror6cH17WIw+Q==
Date: Tue, 22 Dec 2026 13:58:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Chen-Yu Tsai <wens@kernel.org>, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Jernej Skrabec <jernej.skrabec@gmail.com>
Subject: Re: [PATCH 6/6] arm64: defconfig: Enable Allwinner A100 audio codec
 as module
Message-ID: <20261222-scallop-of-amusing-devotion-51f73e@quoll>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
 <20261219203215.343285-7-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219203215.343285-7-alexander.sverdlin@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 19 Dec 2026 21:32:09 +0100, Alexander Sverdlin wrote:
> The audio codec embedded in the Allwinner A100 and A133 SoCs is used on the
> Baijie HelperBoard A133. Build its driver as a module.
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
> ---
>  arch/arm64/configs/defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





