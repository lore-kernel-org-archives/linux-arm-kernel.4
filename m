Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C0E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MuSRgV3h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opRdnHEB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dsHK1hLr4UpHW7NHc1xgq5S/IzzWmdh4lIDd2Hg9BVw=; b=MuSRgV3hk/OrrM
	YyliJS1zrEIHXQQYbZgUmV/Q9vJXCXoueAxtN7Wj3ivlnBzB51B70Sg6inJIi7BbdY0UOMkxnb3M8
	FYZsBI5/cj0oebbRFrYq9I3oKjD7o0JfP2/OZMtJwYxoijk1TTrQpASrBMX7Aeq8O80MImKlmDhRE
	u7X/WbMxqOvLu7+ESnXLGQU/xRhkWajwLeAuhqL00/nwxiJSyEz61JqLot2KYnHNgty4jQY1BDxou
	Z+Vcc3gCCFSoRDc5qUrZ/P+k12J+VuD0bG2SZc6WD+F1RctYTfJ8dSYSDvyYH12TG5tDF9QSjAKTy
	DDp8Qb/gaDqN9q/w3ZJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiyE-00000007oO6-1GRO;
	Tue, 08 Dec 2026 00:22:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiyD-00000007oNj-1FLC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:22:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE3D644665
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 00:22:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CEA61F00A07
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 00:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689332;
	bh=dsHK1hLr4UpHW7NHc1xgq5S/IzzWmdh4lIDd2Hg9BVw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=opRdnHEBr2+xGr3I4Hiw21FhII3nrgWCZkJetGNjB3NFReUQmYrsD8NJ+KUQiL1xd
	 IqRmK7DskLCzfo05t2F6teLbkZzgK7nxwewSxrePFR6CnEOUx7jiYLm5dSx4pfjg21
	 UFli/yhI3dRvWmSQUEqvaLDMyJp1BNxBtYy0pZg0LT6outlgxjlkAYtDY1bzr2JLOK
	 tiKjz6RjrTmBdkOnzHI19Zh4MRBjhxSAnVCth7OzUc2ovTXLJpyAbCLUPjmqEyDcxe
	 6wpRLKzkCOb+MwPBZNOF/tyE2NqdEcZsGgtZRKryOjEEjHtWvxwbltyxo8KM23LMG2
	 wkZPZOECNhpgw==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so1269877e87.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:22:12 -0800 (PST)
X-Gm-Message-State: AB4q+uFy7OAlgnCyImCDdRgDFPTnGwH7MCOe638yIYEIYgR11pwwww6o
	kme6ZBt8Mrl1/EJNwCOc7yxAhaz8sb1hOM2lPlNvrBWi2csDUYuPp8UQKNY8hlmGCIunu6xklmd
	hF/ThQK2iySJZeoM7D1M5hgwxxve1kGg=
X-Received: by 2002:a05:6512:6384:b0:5c3:97bf:f3b8 with SMTP id
 2adb3069b0e04-5c397bff57emr1323099e87.47.1796689331421; Mon, 07 Dec 2026
 16:22:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
In-Reply-To: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:21:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLkPQotzvBkEgGxVBqr+teffF0ZA+ugcugSuFAQSEK-LxQ@mail.gmail.com>
X-Gm-Features: Aa3M54pugRaMy8HPGko9kYGJTX5Ga0PaD6D6bLHO4jfedcwRhRbqLcrHJtCTWMk
Message-ID: <CAD++jLkPQotzvBkEgGxVBqr+teffF0ZA+ugcugSuFAQSEK-LxQ@mail.gmail.com>
Subject: Re: [PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA SRAM
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-pm@vger.kernel.org, 
	Frank Li <Frank.li@oss.nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vinod,

On Mon, Nov 23, 2026 at 1:02=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:

> Replace the LCLA ESRAM regulator with runtime PM of the SRAM device
> owning the ESRAM34 power domain.
>
> Use the existing LCLA SRAM phandle instead of the never-set
> use_esram_lcla flag and the obsolete named memory resource.
> The bool indicating if we use LCLA SRAM seems pointless, let's just
> check if it's NULL or not. Simpler.
>
> The old use_esram_lcla path was not used by any device tree, so removing
> it does not break compatibility with existing DTBs.
>
> Acquire the SRAM runtime PM reference when allocating a DMA channel,
> before taking its spinlock, and release it when the channel is freed.
> Descriptor preparation can run under a client's spinlock, so it cannot
> synchronously resume the SRAM.
>
> Acquiring a handle to the SRAM can fail and then we defer probe.
>
> Since we can defer probe(), probe() and friends can't be tagged as
> __init anymore, and it's better like this anyway.
>
> Keep a stateless device link for system-sleep ordering without adding
> a runtime PM dependency to the IRQ-safe DMA controller.
>
> Suggested-by: Frank Li <Frank.li@oss.nxp.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Could you apply this patch for v7.5?

All runtime prerequisites are merged in other trees.

Yours,
Linus Walleij

