Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F47A606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tjAmebE8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbHmnihR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Subject:Cc:To:From:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nStotUHskU0N/W15DpOmNPF0zp5vPsf79KdKtlTyNbk=; b=tjAmebE8RJXlrb/NJBrz5+6zke
	uQZ7g6byAuahiIjzHHnKbDKR4BiO0hMjmgz/XfPq+FCcWoyj8CkXEavl3lAahoqABduc10sn1FygG
	iZJgU4gPpBdJIgOx+wNWO8r2LAwgn/yK0Em7C5gW39Pjn83hpkQTAYLIByQbutHqjxxV8dbpC3SRV
	eYH+33aD9YAG+YB0+GzOJoBRFu7GRNadCBGl2R2rhzhBJCyUrakhDZd4t7Kw7Eez9YFiybAOP6W87
	v4SJyNa5N9LUqjPiy6HfKPCJFziUsT1phdhh01Go4v0yV8Kisga2m+BM/XcUW9AaDF5zV4kW7LJhQ
	IHnM+C8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU7f-00000004vgx-1r6v;
	Mon, 07 Dec 2026 08:30:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU7e-00000004vgR-1YFz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:30:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9300961DE6;
	Mon,  7 Dec 2026 08:30:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468101F00A07;
	Mon,  7 Dec 2026 08:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632257;
	bh=nStotUHskU0N/W15DpOmNPF0zp5vPsf79KdKtlTyNbk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VbHmnihRIH9rdec1ls0wy8P1axFnaamHdGyrk3FVOx//k1k0r8mb6ArlOHh6qB1Vx
	 kNbt2sdfPaC/IScH35Q+8yOFASU12gf8o4QLJjM4CcSbKDil8SHgiIJJrsMT+QJMH0
	 K5WMqgvkDfttSICnDLaXUl7dJkS6Xh6C92K4pVjxKY0zYPoVR1LZ7v5f8ocNnlHV3D
	 6xxcqY+HP/WIFg55MAA+C0/QbSDNRCPKiEMLmxZ323XNBs0Y+oY260M+3I198NI4J1
	 pMPMo0twUmI8JOS20L64XFYpe57kQTrJfw87lD2nk8HlOYzrlsN79zpaIap3W7vGgK
	 6ic6qqpAxNwYA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaU7a-000000081Tz-3KJp;
	Mon, 07 Dec 2026 08:30:54 +0000
Date: Mon, 07 Dec 2026 08:30:54 +0000
Message-ID: <86ik15wkzl.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Friedrich Welter <fritz@linux.ibm.com>,
	Gautam Gala <ggala@linux.ibm.com>,
	Hariharan Mari <hari55@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Nico Boehr <nrb@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Paolo Bonzini <pbonzini@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH 01/12] arm64: Prepare for sharing with s390
In-Reply-To: <20261207081950.20120-A-seiden@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
	<20261202-smccc-v1-1-48340e2737b6@linux.ibm.com>
	<86y0a5wb3y.wl-maz@kernel.org>
	<axKh9IVloSuL1wbT@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
	<87fqwbo9ts.wl-maz@kernel.org>
	<20261207081950.20120-A-seiden@linux.ibm.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) SEMI-EPG/1.14.7 (Harue)
 FLIM-LB/1.14.9 (=?UTF-8?B?R29qxY0=?=) APEL-LB/10.8 EasyPG/1.0.0 Emacs/30.1
 (aarch64-unknown-linux-gnu) MULE/6.0 (HANACHIRUSATO)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: seiden@linux.ibm.com, gra@linux.ibm.com, oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com, david@kernel.org, hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, svens@linux.ibm.com, fritz@linux.ibm.com, ggala@linux.ibm.com, hari55@linux.ibm.com, brueckner@linux.ibm.com, nrb@linux.ibm.com, Ulrich.Weigand@de.ibm.com, arnd@arndb.de, pbonzini@redhat.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-s390@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 08:19:50 +0000,
Steffen Eiden <seiden@linux.ibm.com> wrote:
> 
> On Sat, Dec 05, 2026 at 06:34:39PM +0000, Marc Zyngier wrote:
> > On Fri, 04 Dec 2026 11:27:55 +0000,
> > Andreas Grapentin <gra@linux.ibm.com> wrote:
> > > 
> > > On Dec 04 26, Marc Zyngier wrote:
> > > > On Wed, 02 Dec 2026 14:11:39 +0000,
> > > > Steffen Eiden <seiden@linux.ibm.com> wrote:
> > > > > 
> > > > > Add s390 guards for arm headers which reside in include/kvm. This allows
> > > > > s390 to use headers placed in its arch include/arm64/ .
> > > > 
> > > > As I said in my reply to another patch, this isn't an acceptable
> > > > outcome. If you are taking the full include file, you take it all,
> > > > without s390 stuff in it.
> > > > 
> > > > > diff --git a/include/kvm/arm_hypercalls.h b/include/kvm/arm_hypercalls.h
> > > > > index 2df152207ccd..5ce4c2d43f9a 100644
> > > > > --- a/include/kvm/arm_hypercalls.h
> > > > > +++ b/include/kvm/arm_hypercalls.h
> > > > > @@ -4,7 +4,10 @@
> > > > >  #ifndef __KVM_ARM_HYPERCALLS_H
> > > > >  #define __KVM_ARM_HYPERCALLS_H>
> > > > >
> > > > > +/* s390 provides its own header view */
> > > > > +#ifndef __s390__
> > > > >  #include <asm/kvm_emulate.h>
> > > > > +#endif // !__s390__
> > > > >
> > > > >  int kvm_smccc_call_handler(struct kvm_vcpu *vcpu);
> > > >  
> > > > The real question really is: why can't this directly target your own
> > > > version of kvm_emulate.h? My hunch is that the problem is in the
> > > > generated path:
> > > > 
> > > > $ find . -name kvm_emulate.h | grep arm64
> > > > ./arch/s390/include/arm64/kvm_emulate.h
> > > > ./arch/arm64/include/asm/kvm_emulate.h
> > > > 
> > > > Shouldn't the s390 path be arch/s390/include/arm64/asm/kvm_emulate.h
> > > > so that <asm/kvm_emulate.h> reaches the correct file?
> > > 
> > > We tried this initially, but there were examples where a header with the
> > > path ./arch/s390/include/asm/foo.h already exists, which would shadow
> > > the generated header during compile time.
> > > 
> > > We tried to solve this with a bunch of unholy trickery in the include
> > > paths, but in the end we settled for rewriting all the asm/ includes to
> > > arm64/ during processing of the shared headers to separate the
> > > namespaces cleanly.
> > > 
> > > The fallout of this decision is that actually verbatim shared headers
> > > now disagree in their view of the include path.
> > 
> > There seem to be a pretty simple solution to this conundrum, in the
> > form of a symbolic link. See the hack below, which allows me to build
> > the kvms390/sea branch without any __s390__ horror.
> >
> 
> Yes I thought about symlinking as well but on a per file base but this
> gerneral approach should also work. At least it is better than poisinig
> arm code with __s390__. I agree with that. If-defing at this position is
> more like a hack.
> 
> I'll evaluate this approach and add your patch to the series if
> feasible.

Thanks. If you do, can you please fix the commit message as below?

> 
> > Or is there another set of nasty stuff lurking somewhere else?
> >
> 
> I did not smell anything nasty yet.
> 
> > Thanks,
> > 
> > 	M.
> > 
> > From cf64943fbd34b626d748b1fd101dbaf872bd1bb9 Mon Sep 17 00:00:00 2001
> > From: Marc Zyngier <maz@kernel.org>
> > Date: Sat, 5 Dec 2026 18:12:31 +0000
> > Subject: [PATCH] KVM: s390: arm64: Allow asm/foo.h directives in inherited
> >  arm64 code
> > 
> > Make sure that:
> > 
> > - arch/arm64/include/arm64 is in include path for code inherited
> >   from arm64
> > 
> > - asm/foo.h can be located in arch/arm64/include/arm64 by having
> >   an "asm" symlink pointing to that same directory

Believe if or not, I find it almost impossible to write arch/s390, and
automatically revert back to arch/arm64... Please translate
accordingly.

> > 
> > This ensures that any foo.h include file that has is present in
> > arch/arm64/include/arm64 can be reached using <asm/foo.h>, and
> > avoids other unsavoury methods.
> > 
> 
> This has one side effect: All files in <..>/arm64/ can be reached
> directly. IMO tolerable, but requires vigilance when adding includes to
> use the arm64/header.h path.

If you want to address that, you need a different hack:

- arch/s390/include/arm64 contains stuff that is s390-specific

- arch/s390/include/arm64/asm contains stuff that is a "rewrite" of an
  existing arm64 file

Yes, the distinction is extremely subtle, and I'm not sure I grasp it
myself. More coffee needed.

In any case, I hope this paves the way for something more manageable.

Thanks,

	M.

-- 
Without deviation from the norm, progress is not possible.

