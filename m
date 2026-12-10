Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E49606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tBXmZnBO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7VXjGji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dMEnLp/FDm/2jzJHqa/rdOtSAZX0QqX6or5CT4QQ2UA=; b=tBXmZnBOKYgF3kPhS7iCSJ4+Hf
	lGYSTNg09uiQoXTVp0cZaTQA8bzCdr5cO5bN3Xp60Qq6dT46Wt8v7uBTl4QDQOa0x1L669H8DhbaQ
	P23gJ+k3k+H5XMzAUY8DfeswzK3LPEWXidsiStJ7CAL8od11UKtFcFw3WnhY8jw6ZsxkyFlTj818B
	CJZJFORup3nrKRWQi4+RkA+lMeHQuSTG2KqV0bM2Z/lpJd9GKyB7CVcT7il0qd7AOHvqkmMSJNcDT
	3vNuHDHnyKSxgqiDJD8Qa686Hnbl4vaOYiHQu7kgRTzq/Mr5xHdckJqUu4kz19A2XL7TWnokAVZhf
	ruln8QzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblST-0000000Gexf-0n3C;
	Thu, 10 Dec 2026 21:13:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblSR-0000000GexK-1tfQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:13:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AED44623F2;
	Thu, 10 Dec 2026 21:13:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9846C1F0092B;
	Thu, 10 Dec 2026 21:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937222;
	bh=dMEnLp/FDm/2jzJHqa/rdOtSAZX0QqX6or5CT4QQ2UA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=b7VXjGjiOhpkpz526mClOWa3Nwjra1WZqbMmUDSlcHAUWlsgzHoq2pBT0n7HITjgn
	 vjzYcw+ffS9/MVEuCGmT6aIkLN+KQuO/bSqcG/YcWBANR4g/wFqWeMnVCL2mKtlMCC
	 lrC6bPWYlEGKGodO25/mRw3kO8S0jFSv5HoWctGmfeX0nHuaZ/CToNDxQq0qWvbdBF
	 ClPC0fGQ++XjlsdYVRShLxfiYg6eWDgtC62q9xNHXA0niR+JmBqYMVGgDxAYkgmnO+
	 uhwKzj1KhKwNnwfUpMjGQ7jY0BNtJlRKc9OECIoclbfsOgamvXa6rDMkZLULbHmo4s
	 fywe5sQ8dybuw==
From: Thomas Gleixner <tglx@kernel.org>
To: Ghennadi Procopciuc via B4 Relay
 <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, Frank Li
 <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, Sascha Hauer
 <s.hauer@pengutronix.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>,
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, NXP S32 Linux Team
 <s32@nxp.com>, linux-kernel@vger.kernel.org, Pengutronix Kernel Team
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 linux-arm-kernel@lists.infradead.org, eballetb@redhat.com,
 devicetree@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH v2 3/7] irqchip: Add NXP S32N79 MRU MSI controller driver
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
Date: Thu, 10 Dec 2026 22:13:39 +0100
Message-ID: <87ecbohm9o.ffs@fw13>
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

On Thu, Dec 10 2026 at 13:56, Ghennadi Procopciuc via wrote:
> +/* The hwirq numbering shown at the top of the file. */
> +static struct mru_frame *mru_hwirq_frame(struct mru_msi *msi,
> +					 irq_hw_number_t hwirq)

You have 100 characters as I told you before. So please get rid of
unnecessary line breaks.

Not that I care much, but making these tiny helpers static instead of at
least static inline encourages certain compilers to keep them out of line.

> +/*
> + * Every vector has a channel of its own, so the interrupt enable of the
> + * channel masks the vector. Unlike the mailbox enable, it does not stop the

Confused: Interrupt enable masks the vector?

> +static void mru_msi_handler(struct irq_desc *desc)
> +{
> +	struct mru_frame *frame = irq_desc_get_handler_data(desc);
> +	struct irq_chip *chip = irq_desc_get_chip(desc);
> +	struct mru_msi *msi = frame->msi;
> +	bool pending = false;
> +	unsigned int chan;
> +
> +	chained_irq_enter(chip, desc);

As I said before:  guard_chained_irq()

If at all. Carefully read:

    https://lore.kernel.org/lkml/87bj6ti456.ffs@fw13/

> +static int mru_msi_init_frame(struct mru_msi *msi, struct mru_frame *frame,
> +			      struct device_node *np)
> +{
> +	struct device *dev = msi->dev;
> +	void __iomem *base;
> +	struct resource res;

I gave you a link to the coding style document. 

> +	unsigned int chan;
> +	struct clk *clk;
> +	int ret;
> +
> +	frame->irq = of_irq_get(np, 0);
> +	if (frame->irq <= 0)
> +		return dev_err_probe(dev, frame->irq ?: -ENXIO,
> +				     "%pOF: cannot get the interrupt\n", np);

No?

> +static int mru_msi_create_domain(struct mru_msi *msi)
> +{
> +	struct irq_domain_info info = {
> +		.fwnode		= dev_fwnode(msi->dev),
> +		.size		= msi->nvectors,
> +		.ops		= &mru_msi_domain_ops,
> +		.host_data	= msi,
> +	};
> +
> +	msi->domain = msi_create_parent_irq_domain(&info, &mru_msi_parent_ops);
> +	if (!msi->domain)
> +		return dev_err_probe(msi->dev, -ENOMEM,
> +				     "failed to create the MSI parent domain\n");
> +
> +	return 0;
> +}
> +
> +static int mru_msi_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	unsigned int nframes, i = 0;
> +	struct mru_msi *msi;
> +	int ret;
> +
> +	nframes = of_get_available_child_count(dev->of_node);
> +	if (!nframes)
> +		return dev_err_probe(dev, -ENODEV, "no MRU instance\n");
> +
> +	msi = devm_kzalloc_flex(dev, *msi, frames, nframes);
> +	if (!msi)
> +		return -ENOMEM;
> +
> +	msi->dev = dev;
> +	msi->nframes = nframes;
> +	msi->nvectors = nframes * MRU_NUM_CHANS;
> +
> +	msi->used = devm_bitmap_zalloc(dev, msi->nvectors, GFP_KERNEL);
> +	if (!msi->used)
> +		return -ENOMEM;
> +
> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
> +		msi->frames[i].index = i;
> +		ret = mru_msi_init_frame(msi, &msi->frames[i], child);
> +		if (ret)
> +			return ret;
> +
> +		i++;
> +	}
> +
> +	ret = mru_msi_create_domain(msi);
> +	if (ret)
> +		return ret;
> +
> +	/* The handlers use the domain, so they are installed last. */
> +	for (i = 0; i < nframes; i++) {
> +		struct mru_frame *frame = &msi->frames[i];
> +		unsigned int cpu;
> +
> +		irq_set_chained_handler_and_data(frame->irq, mru_msi_handler,
> +						 frame);
> +
> +		if (IS_ENABLED(CONFIG_SMP)) {
> +			cpu = cpumask_local_spread(i, NUMA_NO_NODE);
> +			ret = irq_set_affinity(frame->irq, cpumask_of(cpu));
> +			if (ret)
> +				dev_warn(dev, "MRU%u: cannot set the SPI affinity: %d\n",
> +					 i, ret);
> +		}
> +	}

This ordering is broken. The domain is published and interrupts can be
requested and enabled _before_ you establish the demux handler. So an
edge interrupt in the underlying frame->interrupt can be lost.



