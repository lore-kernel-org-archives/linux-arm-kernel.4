Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBCB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 21:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c1wUWJC/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B67K5qsX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9rIkmTAPz5sh0/GulTLB/4VBoct2P1q+z/NBSNT+Iig=; b=c1wUWJC/XD8u/f27L9xVZAS6OG
	VKLbAC8bg8ShubvIpNYmmFiHllLuKJ5PzUXUSvDrbjSJrJ5xBVz9ZfVOVQvl5eGApDw//lAWYUFB4
	6omNvB4GNqq30Zb+Agy7u/06gOcWkNJyeLyPYvap6ATTRH0VOrnGuK7du5+np1Or6kOXJGWJIcR04
	IfZlM0DPlY6kQPxyWNRFh1lGVNbFpFmUiGCg6nkb49iNeqmPs9ZEJFA1wt1+WwkEJ9k0J4rlwOExw
	kXAXY+pyFEZZUnJ04CzmFM8hbOqdNUv1rKed3P7iKP1abJsFYj8y5+VV/WJhgEpOxMKlVaAOGIuey
	vUU9LroQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbP29-0000000DKEt-2aU0;
	Wed, 09 Dec 2026 21:17:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbP27-0000000DKEY-3klA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 21:17:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 389C143C60;
	Wed,  9 Dec 2026 21:17:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5274C1F00A10;
	Wed,  9 Dec 2026 21:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851023;
	bh=9rIkmTAPz5sh0/GulTLB/4VBoct2P1q+z/NBSNT+Iig=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B67K5qsXS1Q6WJUOep5ZYjKhBwq+GE7h34XytCZOgsA9P4m198m2QD07dboA9QIdF
	 2Y4haMgoNzkYlegA77Srmdep9KB1R483zLj9pQLO9hzmu05aPm8xbyGQBrygMZcEct
	 Pr46CW1RxdYEEPsxLh5E2NqjCGJrblZAz/DV2bbxlUQYW8soa2VUgG212UoE1nikSO
	 yuNcYRutk3B7dL+Dndoh2qq3jpfoB+UgqycMgw1gPr6OOoDlqFcHDGF6RSqm6W9f/R
	 dQdKj/Vp90vnOl7TjjbPgwvhxg1JVTuMOP4k0gxW27WyfHyunRbaFAOG06uJ6M9/6L
	 q6qOZE2bZq0FA==
From: Thomas Gleixner <tglx@kernel.org>
To: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec
 <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, "Rafael J.
 Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Fuad
 Tabba <fuad.tabba@linux.dev>, Sascha Bischoff <sascha.bischoff@arm.com>
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
In-Reply-To: <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
Date: Wed, 09 Dec 2026 22:17:00 +0100
Message-ID: <87h5gmi27n.ffs@fw13>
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

On Wed, Dec 09 2026 at 16:41, Sascha Bischoff wrote:
> Recalculate the size after capping the DeviceID width.

> -	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> -	if (sz > KMALLOC_MAX_SIZE) {
> +	if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
>  		u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
>  
>  		pr_warn("Limiting device ID bits from %u to %u\n",
>  			device_id_bits, device_id_cap);
>  		device_id_bits = device_id_cap;
>  	}
> +	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);

I wouldn't have noticed if that didn't conflict. But now I looked deep
and really have to ask what's wrong with people?

The obvious proper fix is:

 	u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));

        if (device_id_bits > device_id_cap) {
        	pr_warn();
                device_id_bits = device_id_cap;
        }
        
device_id_cap is a compile time constant and this simplifies the
condition and makes the code actually comprehensible.

Let me think about how to deal with stable tags and merge conflicts....

Thanks,

        tglx

