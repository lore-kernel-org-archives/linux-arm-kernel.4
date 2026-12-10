Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5B3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OwKbzwdk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oV0SrszU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lgiNwGg35gQhafiT6hAqBZclySl9R5AKsKQEcAHjNZ8=; b=OwKbzwdkSDxzs3LSbDwfbBRrf9
	KGcNEg3nbjLndZOF3YkmWQHDCT9p/GtAQYYewfkE21OlMB6E9MG0tUFeLBh8wXeHhdH3Ribnnd1+D
	zPhQ7O2OuXswicL+sIGvrWmJ2KesJVlHSpOIpS6ADYPUC9Xzwi1aEbHVOakvoA6PoVxUY92loW9KA
	XvQC3ryAWHQTOOKapp5d/iBsoyJDeVvi0ld6qWIV/zkZMGSXTxKH3EhuGhCoV7Na49PbDewBHWxxb
	7+4sSq+4PxwWStKMC1bt3DQjDyn5/p1CBm/qc9U52C0stGzoQKCDaBbbEim4+B5jn82zO8RoQ2MAx
	kzjKuAdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfVS-0000000Fb9F-27ye;
	Thu, 10 Dec 2026 14:52:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfVR-0000000Fb90-13fK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:52:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5811A62C22;
	Thu, 10 Dec 2026 14:52:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFAF1F0092B;
	Thu, 10 Dec 2026 14:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914344;
	bh=lgiNwGg35gQhafiT6hAqBZclySl9R5AKsKQEcAHjNZ8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oV0SrszUR3gMhxJPtDQzPMLCQaRZzvJtgjDfBZoFxqRWWsOtuhD2vYeednD2zGx+d
	 aoGSY6rKzWUcqkrzrOjQi5czCGtbnaDvsKfNbWOzi9T5HIHDambpLlbSEvvL7Cxdp0
	 yQH6ab3c8fkOqJgzGrgMDdDD3p9WJD8NmBbs1vn9ZmsKlgup23qjIzHJLtZzDvPKks
	 3wabZwJInarKTe0RrGtcC/lAt5vYOMjQOty8lYCnW8Rxfx9SL5Kf2bXFAsYoUFVIBh
	 zfEOWgAPqI0LXb1vUKOrwJkZxn1oWWeMLahkW5/DHnjUOi9vX1NnsEl2P3uUwXj3c0
	 m0LLkM+zS/ZBw==
From: Thomas Gleixner <tglx@kernel.org>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
 sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 joakim.zhang@cixtech.com, radu@rendec.net
Subject: Re: [PATCH v5 2/6] irqchip: Add the Sky1 AUDSS auxiliary interrupt
 controller
In-Reply-To: <87h5guoey9.ffs@fw13>
References: <20261120053529.371923-1-Jelly.Jia@cixtech.com>
 <20261120053529.371923-3-Jelly.Jia@cixtech.com> <87ecc0q2im.ffs@fw13>
 <axAQ8Yw7TW0U7p9r@ubuntu> <87h5guoey9.ffs@fw13>
Date: Thu, 10 Dec 2026 15:52:21 +0100
Message-ID: <878q1xi3x6.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03 2026 at 11:07, Thomas Gleixner wrote:
> On Wed, Dec 02 2026 at 20:37, Jelly Jia wrote:
>> My understanding is that this waits until the resource accesses have
>> finished before suspend or teardown continues. This relies on GICv3's
>> ACTIVE-state support.
>
> So it works by chance and not by design.

I just figured out that it does not work at all. See:

  https://lore.kernel.org/lkml/87bj6ti456.ffs@fw13/


