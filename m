Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92050606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=brkulvo3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzFZpJVH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DSa1tjXP5kS7sRQL5ihKO675cpq4qqU22UbK1HO87bI=; b=brkulvo3uGijLQ0LEgRrk90caN
	tN5WVWo8yxof0Hyp/F0HSbqXbg02KMiKId/tfxu3uoHottUTzNLolwR2vSp8Agb3VusCHa1bXDVb2
	MGvuTqodIVef8aBSKAzogbfAKhVVNHMZ7a+xP4U5rUlQUbAv028kUtZboyNruSiIXCf8WG7Spgnkm
	YAgk6tILh31VFqYG18PkiraSQwDeRpNnEGY5qgP5t9/G4lgKosB7GQXnOKpcvExLTshHk8myLB0Lp
	kr9cvLFkL1JS+rWnoMuwa9rBT2fbrpv3LgXoTHx/HMCWBfKX0Su+s6F9VXZDG8lU7sP5N9fYe1mN3
	1zD+4ucA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhEj-0000000G114-2lyw;
	Thu, 10 Dec 2026 16:43:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhEj-0000000G10K-0EZR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:43:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3146362739;
	Thu, 10 Dec 2026 16:43:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183EA1F0092B;
	Thu, 10 Dec 2026 16:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920995;
	bh=DSa1tjXP5kS7sRQL5ihKO675cpq4qqU22UbK1HO87bI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TzFZpJVHQV/RPhSxrDTh6MDTM55y0Gi2iQnrWk8oGiVa9NExxKC+6hsznEmWLmWop
	 pBNVwB/WijSRqEBP6TW6GoRlLVGGXwRdwYral0nC4FF8KQDIyKVgwV0nmpCIn+JWuh
	 9lWQWBM5TMEB8AvcR1dpALG+bJLfcJdq/Lv4N45hqhBl0r+/OMmp+3+oAezqdeuoy5
	 5rU1Y1++yN947FNMF6W81Tea76nuEpWe6/QLlkGdTU090CFpvCburNj0nQsoG3F8FH
	 WVO2CtozjwX1olGUtoz32f3koEeNtF6wLw+SklhGIf99betZUTUj4UHGcAJrb9F7GJ
	 5TN9duEd/q+Iw==
From: Thomas Gleixner <tglx@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Sascha Bischoff <sascha.bischoff@arm.com>, Marc Zyngier
 <maz@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes
 <timothy.hayes@arm.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>, "Rafael J. Wysocki"
 <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
In-Reply-To: <axpqy3Exk62o2Utf@red-moon>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
 <87h5gmi27n.ffs@fw13> <axpqy3Exk62o2Utf@red-moon>
Date: Thu, 10 Dec 2026 17:43:12 +0100
Message-ID: <875wx1hysf.ffs@fw13>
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

On Thu, Dec 10 2026 at 10:03, Lorenzo Pieralisi wrote:
> On Wed, Dec 09, 2026 at 10:17:00PM +0100, Thomas Gleixner wrote:
>> device_id_cap is a compile time constant and this simplifies the
>> condition and makes the code actually comprehensible.
>> 
>> Let me think about how to deal with stable tags and merge conflicts....
>
> If that simplifies things we can drop this patch and send it when 7.4 lands,
> we will deal with stable backport failures then owing to 0af298e62e5c (that
> went in at 7.4-rc2 AFAICS).

Right. So I figured it out.

I merged it into irq/drivers, resolved the patch conflict and used the
simplified version. Please verify that I got that right.

Merging that branch with Linus is not creating a conflict as git figures
out that it only has to change that kcalloc() update.

Thanks,

        tglx

