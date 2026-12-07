Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5A1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3OuxRzDj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3QqahF6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3NHz2K9eAO5+CgRLbjuAlJTV5KJb8Qx3/fzx9wWv4ic=; b=3OuxRzDj2TqqVS2v17myjdZyyK
	n4217a/yhweVx9yfgqdVoMN9R13v01T3irRXnGBs5kQ9ZBgVA8RdvmptFcGLYsr+UFH9ZdAHLSx+j
	NT1xxzCXGNMoBWo2wpFHtlthMddcgJ6iTx1Y/KfPjT1qv9lL2MiZwTkFBxdZTkaBQrEh8Ko14Spth
	P26YoUo4fZlJKEExxcICKhhrmYzPsnf0EXcq2FiwqE73MdUp94Gt2m/6snYLF2vmuA8kIVXqQUAA5
	KmiXeYzqh63VhPR1sAWw8VOLKgRVd5ChhF0Un6eLlUpZL1Guca/43k8BVshtaKXR+Aq1t5GbT6JP9
	XWyj2Xlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai46-00000007jI4-39IQ;
	Mon, 07 Dec 2026 23:24:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai45-00000007jHn-22vG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 23:24:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC5B24136A;
	Mon,  7 Dec 2026 23:24:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20351F00936;
	Mon,  7 Dec 2026 23:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685852;
	bh=3NHz2K9eAO5+CgRLbjuAlJTV5KJb8Qx3/fzx9wWv4ic=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=T3QqahF6M+3TQAi/YwNy9jLLvuJuMAQdHxydeFQRABKrcHXvQE4BX63LLjG1HJOkc
	 /h1mNyvJZ5uyC1T4nGdfs/e19ID0gsmLiy5QPwfjLspCnt6La0zCVk3QVWrrWhZ53s
	 FD4LObcCW8zIhOuBbi+hlyzHAnP7QkRLr6j9ZffhbshzvUdqqoyeEQij4d6cllezty
	 dbHdW2+NTBcydjuII+aiP8otZY2oKljHgPUZXyZOvbu+KwXREY+IVHjIYWUIkzxP9G
	 0T/FxxaJAcftMRaetgkvJm2hsmpc09p3AinBdZwug0wy/EsZHr7jLhlEnNSpZqMRce
	 alZfI66SnR+9g==
From: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>, Frank Li <Frank.Li@nxp.com>, Zhipeng Wang
 <zhipeng.wang_1@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam
 <festevam@gmail.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Fabien Dessenne
 <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
Subject: Re: [PATCH 1/5] genirq/irqdomain: Add flag to dispose of all irq
 mappings on remove
In-Reply-To: <20261206-irq-rm-mappings-v1-1-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
 <20261206-irq-rm-mappings-v1-1-47f61a6ef487@rendec.net>
Date: Tue, 08 Dec 2026 00:24:09 +0100
Message-ID: <87cxrck73a.ffs@fw13>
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

On Sun, Dec 06 2026 at 16:43, Radu Rendec wrote:
> +/*
> + * Remove all irq mappings in the domain.
> + *
> + * Currently this is supported only for linear domains. Iterating over a tree
> + * domain's irq mappings is not trivial because RCU read locking is not enough
> + * for radix tree iterators; proper synchronization would require locking
> + * domain->root->mutex, but it's already locked inside irq_dispose_mapping().

I'm not convinced that this is the right approach and I think it starts
at the wrong end by tackling a seemingly easy to address issue without
actually solving it.

There is a whole pile of life time problems:

   1) Interdomain

      Nothing prevents that a parent domain is removed before all child
      domain depending on it have been torn down.

   2) Mappings

      Nothing prevents that a domain is removed before all mappings have
      been torn down.

   3) Interrupts

      Nothing prevents that a mapping is removed before a requested
      interrupt has been torn down or a "reference" on the interrupt
      number have been discarded.

There exist some workarounds all over the tree, but none of them covers
everything and they are pretty much ad-hoc and just scratching the itch
of the day. Just grep for 'try_module_get()' in interrupt domain
providing drivers.

#1) We made a big mistake when we implemented hierarchical interrupt
    domains that we didn't mandate a 'owner' field which the core code
    uses to take a reference on the parent.

    That can be mostly mitigated by adding a 'owner' field to struct
    irq_domain and:

      - Taking a reference in irq_domain_instantiate()

      - Adding '.owner = THIS_MODULE' to the inline wrappers which call
        irq_domain_instantiate()

      - Adding '.owner = THIS_MODULE' to the few places which call
        irq_domain_instantiate() directly with a parent:
           
           drivers/gpio/gpio-axiado-sgpio.c
           drivers/gpio/gpio-rtd1625.c
           drivers/irqchip/irq-lan966x-oic.c

    Mostly, because it does not cover:

      - irq_domain_create_simple() and irq_domain_create_legacy()

        Which is a trivial problem to solve

      - The gpio interrupt domains cannot be covered without touching a
        boat load of code, but there is for sure a solution for that.

    But that needs to be solved to be able to enforce sanity checks.

#2) Nobody thought about removable interrupt domains back in the days :)

    Though with #1 solved this becomes feasible at least for a lot of
    code. Legacy code which does manual association instead of going
    through the more modern allocation interfaces is not going to be
    covered by that.

    Though that might cause a boat load of imbalance problems down the
    road.

    To solve that we might have to think about disabling legacy
    interfaces for architectures which use modern allocation schemes and
    then leave the lazy architectures behind and let them keep the
    pieces when a domain with active mappings is removed.

    That's not trivial as there are legacy users even on modernized
    architectures, but I think that's not a huge problem space.

#3 That's the worst problem of all

   There are just too many ways to "acquire" an interrupt number and
   keep a "reference" on it.

   But the main and modern interfaces should be sane enough to enforce a
   map()/unmap() operation.

   Interrupt descriptors have a owner field, but that's pretty useless
   too if you look at the callers of __irq_alloc_descs().

   Especially irq_domain_alloc_descs() makes exactly zero sense...

I have no idea yet how we get there, but starting with #1 gives us at
least something to work with.

Thanks for looking into this!

       tglx



           

