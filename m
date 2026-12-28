Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE4C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QKzO/YpP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hn8Ipsi1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5aECYj3jWnSYyZe9zEPn5XccjiarP3+2jLTbjODh2/o=; b=QKzO/YpP27Nr52M2rmx+CKi6cT
	KwzulyKGdwwupvORnlHtHCbylcFUDbTu2LyCq26c6Jgct2H50MOJms3nBxNbtrW9EAhXCFu+nkTZr
	GZMjbkCa4DeJUCHtwo09l2Mv4xkWa7OeeHXPtirAID5B2ml6h96LfWEMjrTMd0hq1/luG/r1aUjOf
	4d/T9jNbuuPIDej+GZ9M15l0vrMFH0plKNw5E3NtPHIixxQL600lES1AmotBGe+eeyal+pURIYiZp
	iQEpOEp6gfrrL7UrZu9TlPzo0D4rO0m0AwoU6VMoIyz/F5eu+zJYlU1VihzgiOm54sWDv4jQQ6Yw/
	16aQJ9EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4p5-00000001kOU-0PVc;
	Mon, 28 Dec 2026 07:07:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4p4-00000001kOL-31Ul;
	Mon, 28 Dec 2026 07:07:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6905043E7A;
	Mon, 28 Dec 2026 07:07:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9F01F000D9;
	Mon, 28 Dec 2026 07:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798441630;
	bh=5aECYj3jWnSYyZe9zEPn5XccjiarP3+2jLTbjODh2/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hn8Ipsi18yyIgROmhhLanlAmexxzIYhFrmsrB9/NQ8GSSrp6bUbC0XS4o08zbk/Dv
	 Jh1giKdZm+hHceBrpnAdQnnMD06MSyZLlMLeQDIitctK7ks3yLawSf7GfTXORkkekH
	 xE+Ol5sxpVGBFHiu5R+sQGM9qvaKvVtP0b8PBTKMUUOnHF1gyR/n0duyL34Tu9xFtK
	 mdISio5Y6LgMMnZ8XsCubk8pvBlq08VpUxFsFpE3Gf9BPcjDXfoqJ19G4ibrpEjVWg
	 f8Kt4oJkLmErUcI6THqyoWoNDCMPaG0it+0T0LZc4e8PEhpADEy19Q4dV9+3Sib6X7
	 /0TUK+RWdqLZQ==
Date: Mon, 28 Dec 2026 08:07:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v3 1/2] dt-bindings: soc: rockchip: grf: Add RK3588 PMU0
 GRF
Message-ID: <20261228-savvy-tan-myna-5358fd@quoll>
References: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
 <20261226-b4-rk3588-reboot-mode-v3-1-30ad3125cc6f@vip.qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261226-b4-rk3588-reboot-mode-v3-1-30ad3125cc6f@vip.qq.com>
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


On Sat, 26 Dec 2026 12:56:23 +0800, Ruiqi Liu wrote:
> Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
> General Register File syscon, which hosts the persistent boot-mode
> scratch register (PMU0_GRF_OS_REG0 at offset 0x80), and allow the
> reboot-mode child node under it.
> 
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
> ---
>  Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





