Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59291606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XAV1oNyj;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQo1a5Nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WlRwwOi+PU/2Mbov+Vnj0D6Nbhkf1edHcdP/tfhrLqA=; b=XAV1oNyje4rt3yYMYOtOyu60WY
	TgDGHDqyk5+OP3b5PeWO/rQ1MfLosRnTxnyvm+pX3kN14HOGdLRyDskugRAiIrHhqA3rU1An5Pb8O
	LuHVcIIOWjxduCQQZZ3qgTUk+s02b9IvSUV/d2ivkfuqECQbV9HpEre6V/WFR0krGn5rD1q+CnuUu
	5/YkqhIpDKdjGa1oHyDxoii+fQuIMfOpalBtVoCFt0MlSvPTZz3JS9JFx6/+BrxVSXS8f4xQs1L7h
	TRU2vDH0PdjX9HixP9I19lQ089/E1OV3bYSsBSa13SWzYWPYPCYn4YgRgnuWB/D9ezAuz0DRw9r2o
	1uhZBcbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ76N-0000000En0F-1syM;
	Thu, 03 Dec 2026 13:43:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ76M-0000000Emze-0w2l
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:43:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 601206299D
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 13:43:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D641F0089C
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 13:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305437;
	bh=WlRwwOi+PU/2Mbov+Vnj0D6Nbhkf1edHcdP/tfhrLqA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=WQo1a5NuYyrAujih7kMaRD3oGcoKzoTa13uW52G8+YhKzj0q3knLgnwKFEgzsx7cc
	 n8K8vbM3r/6LTTEIVYFE37JO+NOLwy9mwJsFaNAbZ4P86dVMEZ4AZWf8aLd33B5Izu
	 fPyY81+GPVGXJpqCjMRfOErt6//fe4hPpcu1faMMf5zJEsUm6T8gAF4tQPtkNjSv6Z
	 RflPMvhPRMEcT3paQo7xmSTKh2le5ml6cWWN6iKGBdxOf27abp9aKU0rn05c3PxnRt
	 a5PUKMlyabFJ1ePITFjFpKvkud5Tdw85I5U0z+GNbfJz9+EnwylN2ZwcfPxMLyEVI8
	 /pVDjliGLrEQw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so2100496e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:43:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2xFlAx04M3MpXngAJinym8dWjPhGdn6fpZ6QylYLOisoKLzabjRFLlmEcIBpK/xWGxgZxfRc8KGvOQZ0zMkrP@lists.infradead.org
X-Gm-Message-State: APuU4Z/6F4uLZqPd68M1Ysqf9QCE2urW+d4O8xDC07T3zIUijWtF6qTU
	CPnuh94ruYEAIh30Kh8oGpNcd1iCuAddibL5TbQE30JdgR6p0f1m2OzJphwLnTXeAKOYZOmySHI
	uB05ZdtdZI/1MrJnkx+cifAHT2MxDpDM=
X-Received: by 2002:a05:6512:124a:b0:5bf:b603:365d with SMTP id
 2adb3069b0e04-5c1bc7ad56amr13489404e87.10.1796305435522; Thu, 03 Dec 2026
 05:43:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <e17ca9554022bed48cc3b0878e7825ccaf7ba6a6.1796286447.git.lee@kernel.org>
In-Reply-To: <e17ca9554022bed48cc3b0878e7825ccaf7ba6a6.1796286447.git.lee@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:43:42 +0900
X-Gmail-Original-Message-ID: <CAGb2v64fM+huhnPHQVs+Shi2u1nNT4XL0zUYgtKddK8NXQwzfA@mail.gmail.com>
X-Gm-Features: Aa3M54p1V0yVuXnc9aIP7--WHnGAVhiy7pz2_lLpC7qKpJ8wtziT9SNnPa-XiLg
Message-ID: <CAGb2v64fM+huhnPHQVs+Shi2u1nNT4XL0zUYgtKddK8NXQwzfA@mail.gmail.com>
Subject: Re: [PATCH 07/10] mailbox: sun6i-msgbox: Free IRQ before disabling
 clock on teardown
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Samuel Holland <samuel@sholland.org>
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
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:28=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
>
> Retrieve the IRQ via platform_get_irq() and register it with
> request_irq() after initialising mbox->controller and mbox->lock, then
> explicitly call free_irq() before disabling the clock in both the probe
> error path and sun6i_msgbox_remove().
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0=
611
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>

