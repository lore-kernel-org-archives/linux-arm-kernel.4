Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922B3606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=biZvAVfq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTnlzvGR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fZmT570JtPK9x1B7sUTXvNJg/j1BePfZMPilqQDLAx4=; b=biZvAVfqgowO90aWrqyO7QdvPP
	A0I3vFce6HCDOWiTEibSWpOeMt0e6SirXcV/UAE7T7HZQeDLR/egA/VarLq4glsvXkob+rWn+YAKc
	FsgVDZ//om/AY94fgaFRKGlGjK9Inv077rIRmOY+GU1w7cx1O9NH1Z81Z3QmH6Bhq6uzTn8eidJJz
	2Z96n5idg+fLoD1Cz3bfKLhsAvHGF1TumCntOx1wnYvEBkxXOB8HrxFf6ixEwwKFI3+LhommgQHFb
	pA7zJhvxlQnDfg8tcRwvOIMMrMTF39o+b1g4IAumDSw9tXHaTw5x7wqxvvknsLNKCdLC/K/A58Dw1
	24FptJLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ8G-0000000CMmU-1oif;
	Wed, 09 Dec 2026 14:59:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ8F-0000000CMlv-15a7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:58:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90D8E6185A;
	Wed,  9 Dec 2026 14:58:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13401F00A06;
	Wed,  9 Dec 2026 14:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828338;
	bh=fZmT570JtPK9x1B7sUTXvNJg/j1BePfZMPilqQDLAx4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hTnlzvGRhSXFHifS/vpHS+J6cm52lnWeaVX0BBhR1ObyfYzZ6CQaF5Q9h2NbgHHo+
	 RVCC5McUM+YaE8VowE/pjkMIfl/c/h+aRKdBHmKkhKwrqrm4gsF6Dfyp31FltLh/fq
	 hfneT2hskWfK+u7NEfLNWBs0T5dXIFVDlq2aMr76ADyFdql42OIgcgrgb+/MD/y4lx
	 ocYqO8Y21GLTaGpmNdqWAe5T/efFrY55UlzhLZF9OeK/E/i6uk3ZaFm/5oqBiKIIl+
	 CSdwvjVLp9S6eoBwMuBKUkraB3Q7ieJ1KFsqczSh/FgGMSOJcAN1tmp+DEIZPX5Yg3
	 BXOjlPKREeMXg==
Date: Wed, 9 Dec 2026 14:58:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jing Zhang <jingzhangos@google.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid
 VTCR_EL2
Message-ID: <axlspLQZA3gJQd61@gremlin>
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev>
 <axlmAlb8ILqZKDph@gremlin>
 <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 02:52:48PM +0000, Fuad Tabba wrote:
> Hi Lorenzo,
>
> On Wed, 09 Dec 2026 14:40:56 +0000, "Lorenzo Stoakes (ARM)"
> <ljs@kernel.org> wrote:
> [...]
> > I think Mark said he wanted you to split this up, but since this is easily
> > repro, could you possibly prioritise this one and send it out separately as
> > a single fixup at least to address this since it's quite easily repro?
> >
> > Feel free to add:
> >
> > Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >
> > To it.
>
> Thanks a lot for testing this and for the review. I'll send this patch
> on its own soon, and the rest of the series in the next cycle.

Great thanks! :)

>
> Cheers,
> /fuad

--
Cheers, Lorenzo

