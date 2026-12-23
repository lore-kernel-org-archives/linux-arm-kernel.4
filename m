Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6244606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nBElQkfJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozpaOCAU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p665FpcRmWKwKIEFk0PV2wlcv8A2Eyvd2GmGcHYl7p4=; b=nBElQkfJp/Avtwwn6/OR5ie6Qo
	NVODWg4PHkw3loCeEzyudXceRYiU+F3AaguuU3R++MZPJJsKH8npAuZR4hp9ijE9T8x4w9/Gne4AU
	W8EX8me4V/Kq1Nkr7jGknyu/Zi3T3fQh8fScxfayaAyJJRpvtiWs6zZLqjg+fhjmdBae4wE5Pv8a6
	SlTzl52KkzDdFHU52+jExMSQMDiNii2cTJSpYiS+xQuIK/ji/KlJ+4nAojtaHHlDODyX9EfvQeUtu
	PYpHTamdukvkVgnliE7IXUe3FH+e30bJ826iqmOjSlY/s9GZQwZMII8PU9kUxsZ47Y9K6NTNbnJX0
	EceCoV/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI6N-0000000CqZU-45fy;
	Wed, 23 Dec 2026 08:53:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI6M-0000000CqZ0-279o;
	Wed, 23 Dec 2026 08:53:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1760C42D64;
	Wed, 23 Dec 2026 08:53:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BE11F000D9;
	Wed, 23 Dec 2026 08:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016018;
	bh=p665FpcRmWKwKIEFk0PV2wlcv8A2Eyvd2GmGcHYl7p4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ozpaOCAU3iItknEFnOKYkarTksRxt3JRGD/+ecYnPNh4ah1NX7xjeYjJv2DQLZOc7
	 AccYlTWcUHO7+1iSqQAxQGbhS4hwVXKS+NIC0ww/7d5r7wxeDno9pQPDvVoPWCPTPW
	 pbXI6onMjFQOmYPA6FeDbAOUdD15kuggBXkGu/lIzg+h8HiqE9D7tr7W9xYR0vousz
	 sxIJm/U06Uz9nBYhZCMKHxCK7ZFr22j4H8k1TnwSVaeCbS3EzgFnpYji7p7FPKdn7g
	 4QgCXQYUTtOfUXxbG6rZovwCqSc8K/Msh6qwHKyNfJM+jcdyTsMgXn44wGYmN0R0cF
	 q1wJBhuh3By7w==
Date: Wed, 23 Dec 2026 09:53:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Jonas Karlman <jonas@kwiboo.se>
Subject: Re: [PATCH v13 04/05] dt-bindings: iommu: rockchip: Add the
 rockchip,rk3568-npu-iommu compatible
Message-ID: <20261223-vulture-of-theoretical-symmetry-df350a@quoll>
References: <20261222134443.120120-1-midgy971@gmail.com>
 <20261222134443.120120-5-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222134443.120120-5-midgy971@gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:44:42PM +0100, Midgy BALON wrote:
> The NPU's MMU is not the same revision as the other RK356x MMUs: per
> Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
> an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
> a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
> rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and

The bus esriction does not necessarily look like different programming
model. Maybe you just miss dma-ranges?


> work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).
> 
> So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
> add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
> untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
> must keep the plain v2 behavior.  (The ISP MMU has the same limitation
> and can use the new compatible when its DT node is added.)

I don't understand this explanation at all. You try to explain what you
did, which is already discouraged, but you don't even do that, because
nothing explains why you have TWO same compatibles in different setup.

Best regards,
Krzysztof


