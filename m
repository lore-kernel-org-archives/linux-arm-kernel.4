Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A77606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FHq/eySD;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FfQWQD1E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+aZeZl4GHs0DnGPzex1Z+KnusDXTAN+/fierL5uJyBQ=; b=FHq/eySD5j2eijKjtjGkRa72rv
	6ZTHQfYa+VmMPhtUYSVVgEleLlJg29EOSbu2tE758UzAM9Net1HYM5ChGgoBVW1ct/dgGRv8SIL3D
	/BlQSUdC/7G725M9uS4wgH2+Tp5am36hD6Z4ctLRLUo6bKmPGjMeKHftBybeM8Sw4jTYjG5lAaeZR
	sQqfUCamFNJ8rmwIM0XqxSaKZvklBu87lxSyCFBOhhBs47wb97NjWj7izQ/6/ghsM7aDd0kNBSHcA
	CZcZeOi7ltqmlB7FiNnDjEAvEHae1XDlRcdYa7ErKxt3LEpP1gc/TMFavQMsmrdvrKLFwRRKhd6LW
	LSWhyfew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOhQ-00000008N82-2YtJ;
	Tue, 01 Dec 2026 14:19:16 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOhM-00000008N7W-0Yfk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:19:15 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C32DE152B;
	Tue,  1 Dec 2026 06:19:07 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8A34E3F86F;
	Tue,  1 Dec 2026 06:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796134750; bh=e8FdTO6ZeokiG0qAeUg0A3sLhqUaBJiGjEMAut2vQFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FfQWQD1Eq11yRxc0H7WdRajeoyMd03aWK8b88yuxFHI/vF8SKdYlnyiFhXo8ASApf
	 G2YEgeYzeenvxS4XSXbdRcnwf/kHM9VmHzf1ddYme7laPNwg13FWA1rLpDYr+7+ROn
	 /ZpXsaKyWaAAihqKrz+XFvIliQcWpVX7vMtzDVSg=
Date: Tue, 1 Dec 2026 14:19:07 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ard Biesheuvel <ardb+git@google.com>
Cc: linux-arm-kernel@lists.infradead.org, will@kernel.org,
	llvm@lists.linux.dev, arnd@arndb.de,
	Ard Biesheuvel <ardb@kernel.org>, kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the
 linker
Message-ID: <aw7XW4S6qA1TQspK@arm.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
 <aw7WEI-nv8qEQijg@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw7WEI-nv8qEQijg@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_061913_880171_64C3D655 
X-CRM114-Status: GOOD (  33.99  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ignore this duplicate, our smtp server is playing up and I just resent
the wrong reply.

On Tue, Dec 01, 2026 at 02:13:36PM +0000, Catalin Marinas wrote:
> Hi Ard,
> 
> On Mon, Nov 30, 2026 at 06:51:22PM +0100, Ard Biesheuvel wrote:
> > From: Ard Biesheuvel <ardb@kernel.org>
> > 
> > LLD occasionally errors out with a mysterious 'assignment to symbol foo
> > does not converge', usually with a 16k page size kernel config.
> > 
> > This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
> > macro using a preliminary value for _end that is below KIMAGE_VADDR,
> > resulting in the difference to become negative. Subsequent passes
> > usually recover from this, but not always, hence the config-dependent
> > error.
> > 
> > So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
> > address is smaller than or equal to the start address. This never
> > occurs on the linker passes that matter, but prevents the iterative
> > algorithm that LLD implements from diverging.
> > 
> > This reverts commit dc0a08394804 ("arm64: Work around convergence
> > issue with LLD linker"), which is superseded by this change.
> > 
> > Reported-by: kernel test robot <lkp@intel.com>
> > Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
> 
> Is this happening with your efi-zboot-elf branch only or mainline as
> well? If the latter, we'd need a Fixes tag and cc stable. I'm not sure
> what Arnd tested on.
> 
> Your branch moves the INIT_IDMAP_DIR_SIZE and INIT_DIR_SIZE reservations
> inside the sections and they depend on _end. IIUC, they become part of
> the section size and moving '.' backwards is an error. I found another
> report on your branch, not sure it's related but it looks like it's
> caused by wrapped values:
> 
> https://lore.kernel.org/all/20261120005637.8iy6yHZU-lkp@intel.com/
> 
> > diff --git a/arch/arm64/include/asm/kernel-pgtable.h b/arch/arm64/include/asm/kernel-pgtable.h
> > index 229ee7976f69..929b5ac39981 100644
> > --- a/arch/arm64/include/asm/kernel-pgtable.h
> > +++ b/arch/arm64/include/asm/kernel-pgtable.h
> > @@ -42,8 +42,17 @@
> >   */
> >  #define EXTRA_PAGE	__is_defined(CONFIG_RELOCATABLE)
> >  
> > +/*
> > + * LLD may evaluate SPAN_NR_ENTRIES() before _end has assumed its final value,
> > + * and if the chosen preliminary value happens to be below KIMAGE_VADDR, the
> > + * linker may go off into the weeds due to the negative result, ultimately
> > + * leading to a 'assignment to symbol foo does not converge' error.
> 
> Nit: it's probably implied but the negative result is actually a very
> big uint64_t number. Not sure it needs any clarification.
> 
> > + *
> > + * Work around this by ensuring that SPAN_NR_ENTRIES() returns '1' in such
> > + * transient cases. The final pass will observe the correct result.
> > + */
> >  #define SPAN_NR_ENTRIES(vstart, vend, shift) \
> > -	((((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
> > +	((vend) <= (vstart) ? 1 : (((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
> 
> This looks correct.
> 
> > diff --git a/arch/arm64/kernel/image-vars.h b/arch/arm64/kernel/image-vars.h
> > index 19d602e45523..7fc1417aab14 100644
> > --- a/arch/arm64/kernel/image-vars.h
> > +++ b/arch/arm64/kernel/image-vars.h
> > @@ -154,17 +154,6 @@ KVM_NVHE_ALIAS(kvm_protected_mode_initialized);
> >  _kernel_codesize = ABSOLUTE(__inittext_end - _text);
> >  #endif
> >  
> > -/*
> > - * LLD will occasionally error out with a '__init_end does not converge' error
> > - * if INIT_IDMAP_DIR_SIZE is defined in terms of _end, as this results in a
> > - * circular dependency. Counter this by dimensioning the initial IDMAP page
> > - * tables based on kimage_limit, which is defined such that its value should
> > - * not change as a result of the initdata segment being pushed over a 64k
> > - * segment boundary due to changes in INIT_IDMAP_DIR_SIZE, provided that its
> > - * value doesn't change by more than 2M between linker passes.
> > - */
> > -kimage_limit = ALIGN(ABSOLUTE(_end + SZ_64K), SZ_2M);
> 
> dc0a08394804 ("arm64: Work around convergence issue with LLD linker")
> was about the circular dependency (_end -> INIT_IDMAP_DIR_SIZE -> _end).
> Does that earlier problem go away with your patch here?
> 
> -- 
> Catalin

