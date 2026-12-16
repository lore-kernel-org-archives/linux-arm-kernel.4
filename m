Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76BE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fpC/vxMe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBvdYm9X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O3hy2n6l3mFFMGno6LRLiUjzaMUrWl4Vsnme0oTFuy0=; b=fpC/vxMeuSTZEFxUxNfZ7LB472
	rhpUBEPz9chRKKJdePmtzbxUuNeTE49yZCytqX01hcmre7ohOkaUq6AozqzTwYSiNUDeG0ez3KV2L
	2PYAWGx7zBUhGDtPtyFb6TK1bPnc8ZLkvtvJ+9Nm+77VOFgVqvJWidrzdNIZdloY/9185LSBBSA0o
	IBProbrJxIitlqUercypTjiiWv19DV8PZ3WF7LzYmn9e4awFVJ8svQbwqOWoyHVgHLVJ+QG6Fb4wi
	zOxodsrmAkm+g9S8PYoYJeghXuCoxTWQ9HdUwMsc7v4LdyUOnipN/GqNvCnqiSa2HeceLytI/nFgc
	9lHW6LTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl8g-0000000D6Vg-3YXd;
	Wed, 16 Dec 2026 09:17:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl8f-0000000D6Um-3y6R
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:17:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 875C144F84;
	Wed, 16 Dec 2026 09:17:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D131F00936;
	Wed, 16 Dec 2026 09:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412653;
	bh=O3hy2n6l3mFFMGno6LRLiUjzaMUrWl4Vsnme0oTFuy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hBvdYm9Xlxl0Hv8RlXsEZihdljOo5707eWEo0z4+ZtN6ja7/MxkgOPS8Cl2YDRyKV
	 GH8CRoKZM9YQsS9Tz/hhooQsMQgtzH7nVZMjUrrDzwYIAiTYPFG3JjghvXJYesRyga
	 YcPfeeAmA4M5IrBp7oKKoWoZnW/qJL1qXk+XJ3NlzpaYYZNelOW+UPTzRI8ay0dBti
	 P3+tc95whrOss7mRrzUs3kX2nt7t9lfPFcv9xCHnOc61DeEWefdoUCVoQR62ebnDyj
	 3I9M6SAeAf6lML09lowcBjFfORWgiC7psSbosYInEJP7EF+SPDVCLj4z7j+LrtD0dG
	 V8v1TvOdlAhLA==
Date: Wed, 16 Dec 2026 10:17:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Moteen Shah <m-shah@ti.com>
Cc: conor+dt@kernel.org, robh@kernel.org, krzk+dt@kernel.org, nm@ti.com, 
	ssantosh@kernel.org, u-kumar1@ti.com, gehariprasath@ti.com, vigneshr@ti.com, 
	afd@ti.com, a-limaye@ti.com, y-abhilashchandra@ti.com, johan@kernel.org, 
	kees@kernel.org, jm@ti.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 4/4] soc: ti: Add TDA54 SCM configuration syscon
 support
Message-ID: <20261216-olivine-grebe-of-symmetry-4c841f@quoll>
References: <20261215135147.1094419-1-m-shah@ti.com>
 <20261215135147.1094419-5-m-shah@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215135147.1094419-5-m-shah@ti.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:21:47PM +0530, Moteen Shah wrote:
> Add the TDA54 SCM configuration driver providing access to the SCM register
> space through regmap/syscon.
> 
> The driver handles proxy-based register access and SCM unlock/claim
> handling, and registers TDA54 SoC information using the common K3 SoC
> info helper exported by k3-socinfo, for which the TDA54 part number is
> added to the SoC ID table.
> 
> Default the option to m on ARCH_K3, so that the driver gets built for TDA54
> boards without requiring a defconfig change.

Where is the DTS patch?

Best regards,
Krzysztof


