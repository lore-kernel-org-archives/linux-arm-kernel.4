Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82005606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aIzQPbAu;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JbTYbhkf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=; b=aIzQPbAuUmTPUPnyP6GpGagCx8
	izY/DnV6+obniDJSoB87pXYGmqHsGw8oFtYYw7bYNqaJTQSR1smHQYcxpDWTPnaXvgfZJdhGQ4BAw
	j+5WFqLbew4pUspE/R/R96VH70YwV2D1U4rThp7Zr0U9bUDTYTivbs60sIBjs/64Qb/4eLMLpJ4LE
	5L2dwNRnwa9xkR35JjfnxxqjQWb02WAuU6FyZE1WwEN8TFJXEWMdSFw4mZ/LKEFPKM0HKTS00aVqd
	dhHZPFv+rpiOEP77vb/RD4LCJ8CeWTevjuxl2QYkMRI9bqO9jHx6IV6H2gffIrqMuviZMNedSRMRM
	9Ire6FCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1IF-00000006eXj-44Px;
	Mon, 14 Dec 2026 08:20:23 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1IC-00000006eWV-0i0b
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:20:22 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so37158995e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797236416; x=1797841216; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=JbTYbhkfDZTO2GtmMJAZOeg1ztFpvSzqlXqOXywaYRakYlWowCACJ8PUkh28Y9ixct
         4ldcnkhLJXTukGQQwe6B6zRrSQvJ/fde6D5GBwhzO3Qa8zXb4pHoQZepLzpOnMwVtFbs
         stq+TW9zvnnjjs+CLQM/l4rv3AsBtdEDDtnubOoXSDc3q5kI666mBEBT/qI3diCzFZ2I
         7Fik6YbS3bzKg4rblCUY6YRREqBGVbUcc/GX86JQBqHDSDuuhAtW8dV0WrDb29b6tirZ
         ntizHCIfroP4N4pK/4pJDG9OiifnC3E0pkm3AxzlgfvGbFpX+NrNRgWB+jCcNagAKbLw
         lLcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236416; x=1797841216;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=Fnn1L0yyhlQcBta9j9C/rAzfu6pwS0WeePvvRndJ6qziv6z/m8jedHTMxYdqUlUwu7
         QT/CtwtQmK8BTOhoPWeaG47FLjwiNOYt6WV6igv5E29+wUb2wDNcF3f04kqvnW05nqy6
         aSr5cyNuyWvCfJC9bYPcb0ho/xqRhtGsxm4WvtEe34wHTcWrHU85dmV5mWnYWMqDYjSC
         INsKzJIS7Tf1bXaOwpLMtX3XaTGdJwtFukqDSP2q5QcAyCtJBwqEy2jI3dv5kzh3b3e1
         bvcwq/4pjk5hTijm/glXwGu1uneFK5QHlvCY+ezwFTqhmdG9N5CzUxJ72mdKeowCwsm3
         Gp0A==
X-Forwarded-Encrypted: i=1; AL+hErHu2QJnSou0y6bNI4QOvo6umLzCDY2YPNZHwBhv3X6GTHvmbuRTLCUPInzCGE/Q3q8IZN+yANDu7iOgrDzT3adP@lists.infradead.org
X-Gm-Message-State: APuU4Z96Iq7aP5B2EB+Xiks2wpfYmXY5LXgYPO7/6xojRaXjT0l+Y3Sx
	W1CjYtNJJt62FarfraaWllidOmOQv/6lJFNcDoH3nujCARFzZaAKplntdPP467GhK7U=
X-Gm-Gg: AZFdTZfmC3l+yC1D1b+7aNBVALI/OMCd9IgWx53C25/B8LLmWMlSXvt9ZByh/lXuvUQ
	dDSAHoGTaE0Yu50aED0Pd4BrAL/p2FcIGFEhPtr/HaIz6E8STfECD5RbsXHjtElZKNspMrFGhMg
	LhG3Ad/lfYjoIKo7+sDyOVq6GCzVbae2gIBVug/UMXtGBc0ExyW+T8piziwzcGsfw5WuNO0sUkU
	GkcOI2UFRe/+CLeTHCLdLb+XZZBsm9a2lbCGJ4CvLcCEtJHurUl8Q6zcZQ3Sve3pT9G5bRqBCJ7
	c5u/PTRJYvLIMX8icjbN47BrTBoIC2bOSoXo2r+e1bgOC/iyhM6qyC2AW7ak12OndJPfYNgiSjD
	BZowVJ80a5COladbdx9LnVjcfqyxf0AR/Al20TgpP7dXt98o4iQYU7H9RQx2zLdRV9d3bZ+33W+
	6grAjD+ZzlKfSCCHzFTtn0OOdHKds3Sih3Z1u32I+ZwxJwSuT+AAXBCkxyA/ZCpDQEXwAaPeIwr
	AJQORPWRFojy1aVFtIVjk8WOrf8h3qxD8Uj+3gBq/4R57FRtp8C8Zlm46SumFmcLv7GtwJ7XpVx
	RXGWxXNKxUgI5sX49kO/
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr69130935e9.24.1797236416275;
        Mon, 14 Dec 2026 00:20:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm340366405e9.8.2026.12.14.00.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:20:12 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Rusty Russell <rusty@rustcorp.com.au>,
	James Morse <james.morse@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Sebastian Ott <sebott@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>, Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when
 resetting a vcpu
Message-ID: <ax-mvMly54-SVYQ_@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
 <86ld62wre6.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86ld62wre6.wl-maz@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002020_558583_86321C0A 
X-CRM114-Status: GOOD (  35.06  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 12:00:17PM +0000, Marc Zyngier wrote:
> On Fri, 04 Dec 2026 08:48:08 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
> > SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
> > commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
> > it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.
> > 
> > If we reboot a guest while there is a pending SError then KVM delivers
> > it to the freshly booted guest.
> > 
> > Clear HCR_EL2.VSE in kvm_reset_vcpu().
> > 
> > Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> > Signed-off-by: Dan Carpenter <dan@pereq.eu>
> > ---
> > v4: no change
> > v3: no change
> > v2: new patch
> > ---
> >  arch/arm64/kvm/reset.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
> > index 26081d273408..4b1917b48edc 100644
> > --- a/arch/arm64/kvm/reset.c
> > +++ b/arch/arm64/kvm/reset.c
> > @@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
> >  	/* Reset system registers */
> >  	kvm_reset_sys_regs(vcpu);
> >  
> > +	/* Discard a pending SError */
> > +	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
> > +
> 
> It isn't obvious to me why that should be the case.  SError can be
> level-triggered (see R_KTWMT), and therefore keeps being asserted.
> I also don't see a requirement in the architecture for an SError to go
> away, even if it is edge-triggered (as it would when it comes to the
> memory subsystem).
> 

This patch is not based on testing, it's just that I was looking at what
should be cleared and took a maximalist approach.  The specs say this is
implementation defined in:
https://documentation-service.arm.com/static/6abbf41c6db85c5e6614c06a

R_KTWMT
  When any of the following apply, an SError exception behaves like an
  edge-triggered interrupt:

  • The SError exception is due to an External abort generated by the
    memory system that is taken asynchronously.
  • FEAT_DoubleFault is implemented.

  Otherwise, it is IMPLEMENTATION DEFINED whether the SError exception
  behaves like an edge-triggered interrupt or a level-sensitive interrupt.
  This might vary according to the source of the SError exception.

So we could implement it either way.  But I feel like clearing the SError
makes more sense, otherwise eventually we'll want to add a new way to
clear them between runs.  For example, there are ways that a guest could
trigger a crash on the next guest boot on the vcpu which could be
annoying.

[ AI wrote this paragraph ]  Or imagine we have flaky RAM.  A write from
the guest fails asynchronously while the guest has SErrors masked.  The
host takes the SError and KVM passes it on to the guest as a virtual
SError, but the flaky RAM took down the VM.  We reboot the VM but it has
to reboot again to clear the SError.

The only downside of clearing the SErrors is that if we have a device
which is continuously failing then maybe we'd want to keep that.  But
in that situation, hopefully, the device would trigger a new SError for
the new boot.

regards,
dan carpenter


