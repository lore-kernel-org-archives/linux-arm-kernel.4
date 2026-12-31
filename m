Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B3B606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 18:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZjbuDnw7;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALotRxSo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TK8fRq6M+sJ5domx0EYfu6K8tcPFTkkOHPaxyQwlpMg=; b=ZjbuDnw7yZkllkqM4+zYrvqGgx
	Rps09y1QqdpRHvwI7RgGANmXRmthf4/ImfZyfa9fPp33mRcv/sEIc+s6msaUg4xB/ukIZguN+W7Ce
	Lj4j86Es18taWrzaO620+b9nKHE5vz8SLE9cT7TlQAzU3Fc7RHNQfIlJnIoBlaM+AEwm53xg6Wvvf
	bvmWjE1YL8EQCSIKOEiLF/kG0JxZoDGyYkIoBXj+BqFBF5/rIFtq+3OevjlGP174+fMK0+LXAcOfU
	34dQrZj4DU1yALCZTtnzeN1Pn1Sm6lw9Q3pOEGXmutXk8FQz1Gq3Ti8rmS/wk1Ezq9Y1RuIS2orOh
	Pbo9gFcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKu4-00000000Pf6-1j4B;
	Thu, 31 Dec 2026 18:29:32 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKu2-00000000Pel-1Bnz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 18:29:31 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdbac6d6ebso510815e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 10:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798741767; x=1799346567; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TK8fRq6M+sJ5domx0EYfu6K8tcPFTkkOHPaxyQwlpMg=;
        b=ALotRxSoDsyaD+2y2SLyVH1JF5Y9aKrSITr8SINwF6oH+L/FGjV/byMo9txpwh5AcW
         +tsvRkYk5cA+NcWvpgzMpM0XX60LSlLU6OTH/320ZMolBL7L98CAQNHbcjcDKZC4Yont
         lsJ7cpJOs78+/zEYD1PnrBKYKvHRbZcX2Saj4DB9QCWO51thj2jbP+TzrYJ0PposBPAq
         Yz67tOdxsWmunKXT4o+8FGkYlpH9nR5BHRPirAqUMkLP8Vi/jCPFHwQJ/kabzHu63/X0
         2C7wT3qPCjHbJ3mZOkRbidrgU04X9PQkIcnjUUUI+NtL4WH8gzIEVQmlR1JKLQUIiAtZ
         9bAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741767; x=1799346567;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TK8fRq6M+sJ5domx0EYfu6K8tcPFTkkOHPaxyQwlpMg=;
        b=I42Fb7+JfdxNMNg0ru1hzlDTpWSC+1Zxn13IfmPoxApLuERf2Ow6BjkTTCthJxnVFA
         SuQIKnM9rMzrxmackvUPLsUQADnSKLjEI8up9YxJpGG8Z36KdTESJwBKtYYw9Gm7dCQA
         XJrs+7OsrJOJWE5d5pZ0DX6iIcyaqJeYcJemFThNcYyZGhTyY7AkghXZkLg8IYUqWloN
         ondwgiGNfLN71wjLTiie8tHRFqobclAMfGpr9g9fqZhOcI6gScGL49iyuNhxVPxsUmOi
         At18BzTUuAv12gNUTw9Cn0i4JaLa1E/syIYxGYVVYE2AG7Ll/7YuoZAamKvdiD7cpgIq
         c9pg==
X-Gm-Message-State: AB4q+uEpzdWZ5t6FHheWraP6F2oAYiEhS7Sz0UNQgYQGHa31hyRa8G0y
	eiZRE5jzJWJuZs/nGFA2UCrEaQWdKRyEfJjgDS/P6TPgjrNiAwMXsReNsCBnpf3wcA==
X-Gm-Gg: AZFdTZeekGPsZjWiLDbaA3fJpSb37vSdnsOHawD2syZmN5EpWl5q7ax8cXY3+i/BUfY
	M6M9AVVn8cHgvlP/wLQsLYVwkDcS40Ds8fl8j87erH/MXOWCaOoyu8RGZe7Kw9DQy/uzCltiyp8
	XDbYd4a0oAnFAOsIhkReWqZIPEPx45XQBM1ORhurUVxOVSwPbpaZ2S3zE2RgdYlEvlN4JAtiiOB
	yvK4j8KswCtDWO2NeBCSYjyaQu0qTBkKyzQJZ8aTYSOewh2kjulaAxVSQeJPReXojLIdjd4UYKJ
	Kbthd35AIllm4vTl8FZUw9S894qn2PlO199dVkqFnmATJgMVlUjKxm0Iz62LbDVYuNVWXvnYpjU
	J5wFMK6HOLRPNz/vpKhc7KOccKy2y8Q+R7d1KkDKBzt4cS+SoTTQAhyDmTblRyhemfsl91AvgK0
	ESqvdDzMR+iHBokt7YeSul9kpnmzHaehwvez1jE8py5jtbZ3WNG86VlSJ1v0tuCQLCsIMCAH4JW
	ZwJ2kml9VPDEhJfmlcjeIYiaVa71Q54OvzuxJLQOifsameWD2viVvx+bGZs3YFSF/kS3abYBC2z
	zwaB4hweVc/U2FJbHSnT0yDwDwK7qV50cFHMPl+2JlZPHGoN0bwWZc1VReLIgA8xJS1hI4tKGkS
	zyqi/YVKIJSQptSEr
X-Received: by 2002:a7b:c34c:0:b0:4bd:bae4:b9b9 with SMTP id 5b1f17b1804b1-4bdceadb517mr4999195e9.16.1798741766901;
        Thu, 31 Dec 2026 10:29:26 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm492022175e9.4.2026.12.31.10.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:29:25 -0800 (PST)
Date: Thu, 31 Dec 2026 18:29:21 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kselftest@vger.kernel.org, oupton@kernel.org,
	fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com,
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org,
	mark.rutland@arm.com, suzuki.poulose@arm.com, seanjc@google.com,
	pbonzini@redhat.com, shuah@kernel.org,
	Punit Sharma <punitsharmas@google.com>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if
 not seen active
Message-ID: <azafAQ32iHoLMS6M@google.com>
References: <20261229125417.3639792-1-smostafa@google.com>
 <20261229125417.3639792-2-smostafa@google.com>
 <87pkuhfsn6.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87pkuhfsn6.wl-maz@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_102930_415798_D5601726 
X-CRM114-Status: GOOD (  50.29  )
X-Spam-Score: -14.2 (--------------)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 02:10:05PM +0000, Marc Zyngier wrote:
> On Tue, 29 Dec 2026 12:54:16 +0000,
> Mostafa Saleh <smostafa@google.com> wrote:
> > 
> > When a level-triggered SPI is injected into a VM, the guest can ack and
> > deactivate it within the same vCPU run. This raises a maintenance
> > interrupt, which exits the guest. kvm_vgic_sync_hwstate() then calls
> > vgic_fold_state() and vgic_v3_fold_lr_state(), which inspects each LR
> > in vgic_v3_fold_lr(). If the guest has handled the interrupt, this
> > calls kvm_notify_acked_irq() to lower the virtual line and trigger
> > resampling, so that VFIO unmasks the physical interrupt.
> > 
> > KVM decides whether the interrupt was deactivated with:
> > 
> >   deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
> > 
> > However, the LR state is only copied to irq->active when the LRs are
> > folded, so KVM misses that the interrupt was briefly active during the
> > last vCPU run. The notification is then skipped, so the virtual line
> > stays asserted and KVM injects the same interrupt again after each EOI.
> > This repeats until an unrelated exit, such as a host timer tick, lands
> > between the guest's ack and EOI and lets KVM see the interrupt active.
> > Until then, VFIO keeps the physical interrupt masked, so the next
> > device interrupt is delayed.
> > 
> > Also treat an interrupt as deactivated if it was in an LR that now
> > signals an EOI maintenance interrupt. Emulated deactivations, such as a
> > trapped DIR write, still check irq->active. Add an argument to
> > vgic_v3_fold_lr() to tell the two apart, as checking irq->on_lr instead
> > is racy: vgic_v3_deactivate() drops irq->irq_lock before folding, so
> > another vCPU can load the interrupt into an LR in between and cause a
> > spurious notification.
> > 
> > Fixes: 1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
> > Reported-by: Punit Sharma <punitsharmas@google.com>
> > Signed-off-by: Mostafa Saleh <smostafa@google.com>
> > ---
> >  arch/arm64/kvm/vgic/vgic-v3.c | 16 +++++++++++-----
> >  1 file changed, 11 insertions(+), 5 deletions(-)
> > 
> > diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
> > index 65b77fb35be3..38cd21171bcb 100644
> > --- a/arch/arm64/kvm/vgic/vgic-v3.c
> > +++ b/arch/arm64/kvm/vgic/vgic-v3.c
> > @@ -71,7 +71,7 @@ static bool lr_signals_eoi_mi(u64 lr_val)
> >  	       !(lr_val & ICH_LR_HW);
> >  }
> >  
> > -static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
> > +static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val, bool from_lr)
> >  {
> >  	struct vgic_irq *irq;
> >  	bool is_v2_sgi = false;
> > @@ -93,7 +93,13 @@ static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
> >  		/* Always preserve the active bit for !LPIs, note deactivation */
> >  		if (irq->intid >= VGIC_MIN_LPI)
> >  			val &= ~ICH_LR_ACTIVE_BIT;
> > -		deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
> > +
> > +		/*
> > +		 * The guest can ack and deactivate an IRQ between two folds, so
> > +		 * one that was in an LR may never have been seen active.
> > +		 */
> > +		deactivated = (irq->active && !(val & ICH_LR_ACTIVE_BIT)) ||
> > +			      (from_lr && lr_signals_eoi_mi(val));
> >  		irq->active = !!(val & ICH_LR_ACTIVE_BIT);
> >  
> >  		/* Edge is the only case where we preserve the pending bit */
> > @@ -153,7 +159,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
> >  	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
> >  
> >  	for (int lr = 0; lr < cpuif->used_lrs; lr++)
> > -		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr]);
> > +		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr], true);
> >  
> >  	cpuif->used_lrs = 0;
> >  	if (!irq)
> > @@ -189,7 +195,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
> >  		if (lr & ICH_LR_HW)
> >  			vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
> >  
> > -		vgic_v3_fold_lr(vcpu, lr);
> > +		vgic_v3_fold_lr(vcpu, lr, false);
> >  		eoicount--;
> >  	}
> >  }
> > @@ -286,7 +292,7 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
> >  	if ((lr & ICH_LR_HW) && !vgic_state_is_nested(vcpu))
> >  		vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
> >  
> > -	vgic_v3_fold_lr(vcpu, lr);
> > +	vgic_v3_fold_lr(vcpu, lr, false);
> >  
> >  put:
> >  	vgic_put_irq(vcpu->kvm, irq);
> 
> This doesn't feel quite right. There is no reason why the folding
> process should be any different based on how we deactivate an IRQ, be
> it by trapping or normal handling.
> 
> I think the correct way to deal with this is to not take the
> transition into account at all when it comes to performing the
> notification. After all, having the LR in an invalid state with the
> EOI bit set is a clear indication of the need for notification.
> Funnily enough, this is exactly what GICv2 does already. In this case,
> it is the handling of active_spi that is totally wrong. See below for
> what I think is the correct approach.

Thanks Marc! And sorry for the mess before the new year.

That fixes the regression here. I had looked into the same approach,
but Sashiko reported locally that a duplicate DIR write for an SPI that
is already inactive, but still on an ap_list, sends a spurious
notification. That is why I added the bool argument.

Here the exact report:
  Can removing the deactivated check here cause vgic_v3_deactivate() to
  deliver spurious ack notifications for an already-inactive level SPI?
  Under irq->irq_lock, vgic_v3_deactivate() checks irq->vcpu and !irq->on_lr
  but not irq->active.  If a non-HW level SPI is still on target_vcpu's
  ap_list after a prior deactivation (before target_vcpu processes
  KVM_REQ_VGIC_PROCESS_UPDATE to prune it), a duplicate ICC_DIR_EL1 write
  synthesizes an LR via vgic_v3_compute_lr() & ~ICH_LR_ACTIVE_BIT.
  Because vgic_v3_compute_lr() always sets ICH_LR_EOI for non-HW level
  interrupts, lr_signals_eoi_mi() returns true and vgic_v3_fold_lr() calls
  kvm_notify_acked_irq() -> irqfd_resampler_ack().  That extra line
  de-assertion can race with a device re-asserting the line and drop a real
  interrupt.

Sashiko also flagged on:

> +		if (deactivated)
> +			atomic_dec_if_positive(&vcpu->kvm->arch.vgic.active_spis);

With an edge SPI that is raised again while
active, a DIR write from another vCPU no longer deactivates the second
instance. I haven't repro this one though, but I can look into it
further:

Here is the exact report:
  Can decrementing active_spis on every deactivated SPI fold drop the
  refcount prematurely and clear ICH_HCR_EL2_TDIR while SPIs are still
  active?
  vgic_queue_irq_unlock() only increments active_spis when an SPI is first
  added to a vCPU's ap_list (when irq->vcpu is NULL).  Re-injecting an SPI
  already on an ap_list returns early without incrementing active_spis
  again.
  If an edge-triggered SPI is activated and re-triggered while still on the
  ap_list, vgic_v3_compute_lr() loads it as Pending+Active.  When the guest
  deactivates the first instance, vgic_v3_fold_lr() sees deactivated == true
  with ICH_LR_PENDING_BIT still set and decrements active_spis even though
  the SPI stays on the ap_list.
  Repeated cycles while on the ap_list decrement active_spis multiple times
  for a single increment, which can drive active_spis to 0 while this or
  another SPI is still active.  Other vCPUs in vgic_v3_configure_hcr() then
  clear ICH_HCR_EL2_TDIR, so asymmetric ICC_DIR_EL1 deactivations in
  EOIMode=1 stop trapping to EL2 and leave SPIs stuck active.  Pairing the
  decrement with ap_list removal under the same
  vgic_model_needs_bcst_kick() && vgic_valid_spi() predicate would keep the
  refcount balanced.


> 
> Additionally, the use of MMIO-based deactivation should result in the
> same notification process.

Sashiko reports an out-of-bound access in:
KVM: arm64: vgic: Notify deactivation from a write to GICD_ICACTIVER
notify is only masked in the last branch of vgic_mmio_change_active(),
so it stays set for the HW-mapped timer PPI, and kvm_notify_acked_irq()
is called with pin = 27 - 32.

Which I can repro by running a VM:
[  309.584079] Unable to handle kernel paging request at virtual address fff00004c1453fec
[  309.584140] Mem abort info:
[  309.584150]   ESR = 0x0000000096000005
[...]
[  309.594203] pstate: 21402005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[  309.594759] pc : kvm_irq_map_chip_pin+0xc/0x14
[  309.595719] lr : kvm_notify_acked_irq+0x3c/0xa8
[  309.596072] sp : ffff8000848eb800
[  309.596352] x29: ffff8000848eb800 x28: 0000000008040000 x27: 0000000090000000
[  309.596959] x26: fff00000cb99e9b8 x25: 0000000000000001 x24: fff00000c145a360
[  309.597503] x23: 0000000000000000 x22: 0000000000000000 x21: 00000000fffffffb
[  309.598074] x20: 0000000000000001 x19: fff00000cb99e000 x18: 000000000000002d
[  309.598786] x17: 000000000000002e x16: 000000000000000c x15: 000000000000000f
[  309.599396] x14: 0000000000000000 x13: fff00000c11f5880 x12: fff0800172fe3000
[  309.599999] x11: ffffc1ffbf757c50 x10: 0000000000000001 x9 : 0000000000000000
[  309.600581] x8 : fff00000c1454000 x7 : 0000000000000000 x6 : 0000000000000008
[  309.601162] x5 : fff00000c145c270 x4 : ffff8000800b1fb4 x3 : 0000000000000000
[  309.601739] x2 : 00000000fffffffb x1 : 0000000000000000 x0 : fff00000cb99e000
[  309.602485] Call trace:
[  309.602844]  kvm_irq_map_chip_pin+0xc/0x14 (P)
[  309.603602]  vgic_mmio_change_active+0x178/0x190
[  309.604071]  vgic_mmio_write_cactive+0xc8/0x158
[  309.604458]  dispatch_mmio_write+0x14c/0x188
[  309.604828]  __kvm_io_bus_write+0x16c/0x1b4

This diff fixes it:

diff --git a/arch/arm64/kvm/vgic/vgic-mmio.c b/arch/arm64/kvm/vgic/vgic-mmio.c
index f9b5c4a2615c..c7c37bdb547c 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio.c
@@ -551,6 +551,8 @@ static void vgic_mmio_change_active(struct kvm_vcpu *vcpu, struct vgic_irq *irq,

        raw_spin_lock_irqsave(&irq->irq_lock, flags);

+       notify &= !active && irq->active && vgic_valid_spi(vcpu->kvm, irq->intid);
+
        if (irq->hw && !vgic_irq_is_sgi(irq->intid)) {
                vgic_hw_irq_change_active(vcpu, irq, active, !requester_vcpu);
        } else if (irq->hw && vgic_irq_is_sgi(irq->intid)) {
@@ -564,7 +566,6 @@ static void vgic_mmio_change_active(struct kvm_vcpu *vcpu, struct vgic_irq *irq,
                u32 model = vcpu->kvm->arch.vgic.vgic_model;
                u8 active_source;

-               notify &= !active && irq->active && vgic_valid_spi(vcpu->kvm, irq->intid);
                irq->active = active;

                /*


> 
> I've pushed out a branch at [1] with both fixes. It'd be great if you
> could update the test to deal with both deactivation paths.

Sure. The test is already on the branch, do you want the other case on
top or folded into the existing patch?

Thanks,
Mostafa

