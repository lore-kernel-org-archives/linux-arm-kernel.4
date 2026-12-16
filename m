Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A1D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cTqgegui;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Z3+xMr/V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=; b=cTqgeguicXMEe2Z3LiMZyJFS79
	7C9f6eVap9dZfH3vOB5DP8PFb5JQlT1gCHBYE+LQlc5LI9D11VSs/zRIIdoRac3m+qehWrpcgQfGW
	QR5i5T7Wx117COyL9M4zcImRrd2wnWpc6eDK0141gEaYpuXXTI/VCWR+wnqXyyoW06cDr+iBF31Dp
	bI9K81O+jMR6ev5vRLHuE+evD7PLXd8tpNSzQCkhp2veJ5qK5x+sf66ErCCQLIQYBto3jozKlGTE0
	1jHqoD50FgsFXiUJPrefGdsMMu0s2W9zECqPobaE5B1Qn7uSKTVmsYYm6C+kxLC2iUR06eVOE66Pl
	y9MyptsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqOX-0000000E6qR-1Beu;
	Wed, 16 Dec 2026 14:54:18 +0000
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqOV-0000000E6pb-149r
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:54:16 +0000
Received: by mail-qk1-x734.google.com with SMTP id af79cd13be357-94a7badcc59so183981085a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797432853; x=1798037653; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
        b=Z3+xMr/VeGnptJQ4JYuZq1tMLvtSrm+ggRdjkyTPqXNolup2+8u3/dQh7XLniwdPd1
         2fqANiBSeG64/G1BjetPZ9j8gSpQ/AIuwRgu0hy8YOwms3WmBjcsiAoEY/K6u4rY66nh
         xhBHFm1t1B4aqOM2mf0iTPCnVY94lXJqBLbI81TmnbCYVGuh17ORQ07Eee9ra3fON654
         aX+KmvNoQL0/u4vu8BHGVg8dk6vDeacDTg5DOBYStnVXFETGzc2QE/CpldYOtoLlH69X
         MBKqHPHxTscVXSsVr9FHwgfCMqwabt5DDKf4V5V+ZmxZgA9NPu09wrehGInPjfcSfZCf
         x7HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432853; x=1798037653;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
        b=UKNfOslDBBqZpMphlmX5wuFMRb9xzvGUsqheRxSjCq+OC+yLntG/oIZDBZXqxiWNV1
         bLaWIKL8o+09XZI42ZHih6s6QnwEnU5LoOmF5p/Ma9+sYaeEud+TLs799k0NoRm5T1Im
         jkDEg1C80WsWXDb8hYK7Jb50iUuCIGhwXb791JI8A8HbwY9aqYQ/rohZlXjzIlK6IkuS
         tU73vMaGGO7NJl9NO5bmKPN+RlCZG1PZyQoC7ZXnQXI9WjvQurft9K/PBUJfkbC9Db0g
         Tfr+SJIyASdIW5psadadsevFuCJThGqa5OhANSbXNzz+rFIV0n8jgAeA6ScsVmypITbA
         BIOQ==
X-Forwarded-Encrypted: i=1; AL+hErE0Fcy14pYuyy4mb6JMWrG7BJuWxP6SgXgCJkieSHpPOoJ66vAOAvaJDASvIwE6M3A7G6VYXV3je4sUjBEoJovu@lists.infradead.org
X-Gm-Message-State: AB4q+uGXhYUvC/RjGXNqqD1Zjt2KRRwQ3/DErKP/JRXu0kzJnBV6f0Vv
	VU9UCRK3TR6WrIVz7mzTUccStTfBf4kRRXtnUhpNQbFS5D5PHQNDBBr4lZc+2Va9bBo=
X-Gm-Gg: AZFdTZdHiUbqo66kHLR2apUoXJrzNfLFRHSHztQsNa7wZR/0mKFLvmeYNZkQEWIA1kt
	22SvnURkt+LqZVujDHHkNUuxY0n61sEt9FUCaqexNqwt1lkySw10jcYjU9O7bAYKrrvBn5kULdx
	KlreuC7Pr/BWWVCzwNWtx1LbDDeNxB2g/2Py1YTb2x1syNalM2CxUblFrn74jO1KSvDpVppv0DG
	pMI38dogD1/oD4VY6ADL37OqHX2SlBQWeHTB0m/71NiS+w9H7NhBBNC9d7AKnhU7JdNKDcu5pFG
	DErb1wVaYGSpIu2qZZzrQzSaQl+4LJG0Thg4NOrox6gI72TYf4Eh0Txy11cmEru+IETtRYG9XR8
	aMfm/RKeERHQ3f2BFRXsdM25NquVVZHbYTML8YzP6rYKq3jriGd3krmQqlxKNBlCuEjm0SxqLDx
	qGBvAhRId1tSPGcxg3xOfSdOEB1n0bsVfgYb/XMPmTF60IcZufxlYJ7Y78p0YIlJTKkz3U2/+4o
	8FirDYVGYSBKosKMHhdJ1Jus58cGdtQzWJPCf1kCub2MpnaZmTP5QrzK5X4sMdkb2/Om/+FUw04
	60AGhOSvnb7aaG/xPWhiSOEocR/d3WO/GSXhxySd1A==
X-Received: by 2002:a05:620a:6696:b0:949:7502:69c with SMTP id af79cd13be357-94d49b0ea49mr349058785a.73.1797432853167;
        Wed, 16 Dec 2026 06:54:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm146632485a.39.2026.12.16.06.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:54:12 -0800 (PST)
Date: Wed, 16 Dec 2026 17:54:08 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v3] KVM: arm64: Only emulate an SError's entry for vCPUs
 with NV
Message-ID: <ayKmECqbs-TNEc2M@stanley.mountain>
References: <20261007080833.371899-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261007080833.371899-1-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_065415_319483_FE55D5C0 
X-CRM114-Status: GOOD (  29.15  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Oct 07, 2026 at 09:08:33AM +0100, Fuad Tabba wrote:
> kvm_inject_serror_esr() emulates an SError's exception entry when the
> host's copy of PSTATE says SErrors are unmasked, although only NV needs
> this, for a nested context whose guest hypervisor owns the vSError. A
> protected vCPU's PSTATE lives at EL2, and the VMM can unmask SErrors in
> the host's copy before the first run, so KVM emulates the entry on that
> copy and the guest never takes the SError.
> 
> Emulate the entry only for a vCPU with NV, which protected VMs don't
> support, and otherwise pend the SError through HCR_EL2.VSE, as KVM did
> before commit ce66109cec867 ("KVM: arm64: nv: Take "masked" aborts to
> EL2 when HCRX_EL2.TMEA is set").
> 
> Fixes: 872383bd12e11 ("KVM: arm64: Add per-EC entry/exit state marshalling for protected guests")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20261001142109.794CA1F000FF@smtp.kernel.org/
> Suggested-by: Oliver Upton <oupton@kernel.org>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
> v3:
>  - Gate the emulated entry in kvm_inject_serror_esr() on vcpu_has_nv(),
>    instead of masking SErrors in the host copy at first run (Oliver).
> 
> v2:
>  - Set PSTATE.A and clear SCTLR2_EL1.NMEA in the host copy when the hyp
>    vCPU is created, instead of testing vcpu_is_protected() in
>    kvm_inject_serror_esr() (Marc).
> 
> Applies on kvmarm/next. A follow-up to "KVM: arm64: Confine protected VM
> vCPU state to EL2" [1], from Sashiko's review of its v4 patch 12.
> 
> v2: https://lore.kernel.org/r/20261006092826.2201763-1-fuad.tabba@linux.dev/
> v1: https://lore.kernel.org/r/20261005050352.836980-1-fuad.tabba@linux.dev/
> [1] https://lore.kernel.org/all/20261001135711.1640520-1-fuad.tabba@linux.dev/
> 
>  arch/arm64/kvm/inject_fault.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
> index d6c4fc16f8795..96bf926ca520e 100644
> --- a/arch/arm64/kvm/inject_fault.c
> +++ b/arch/arm64/kvm/inject_fault.c
> @@ -371,15 +371,15 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
>  	}
>  
>  	/*
> -	 * Emulate the exception entry if SErrors are unmasked. This is useful if
> -	 * the vCPU is in a nested context w/ vSErrors enabled then we've already
> -	 * delegated he hardware vSError context (i.e. HCR_EL2.VSE, VSESR_EL2,
> -	 * VDISR_EL2) to the guest hypervisor.
> +	 * With NV, emulate the exception entry if SErrors are unmasked: in a
> +	 * nested context with vSErrors enabled, the hardware vSError context
> +	 * (i.e. HCR_EL2.VSE, VSESR_EL2, VDISR_EL2) is delegated to the guest
> +	 * hypervisor. Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
>  	 *
>  	 * As we're emulating the SError injection we need to explicitly populate
>  	 * ESR_ELx.EC because hardware will not do it on our behalf.
>  	 */
> -	if (!serror_is_masked(vcpu)) {
> +	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
>  		pend_serror_exception(vcpu);
>  		esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
>  		vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));

This change got flagged...

  For a VM without nested virtualization, with PSTATE.A set and
  SCTLR2_EL1.NMEA set, serror_is_masked() is false. That used to
  emulate the SError's entry; since 3bd107ed6b23 ("KVM: arm64: Only
  emulate an SError's entry for vCPUs with NV") it goes through
  HCR_EL2.VSE, and a virtual SError is masked by PSTATE.A alone.
  So the guest doesn't take a non-maskable SError until it clears A.

  Note: I can't test this on QEMU because it doesn't support
  FEAT_DoubleFault2.

  Proposed fix below:

regards,
dan carpenter

diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -373,13 +373,16 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 	/*
 	 * With NV, emulate the exception entry if SErrors are unmasked: in a
 	 * nested context with vSErrors enabled, the hardware vSError context
 	 * (i.e. HCR_EL2.VSE, VSESR_EL2, VDISR_EL2) is delegated to the guest
-	 * hypervisor. Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
+	 * hypervisor.  Also emulate it when PSTATE.A is set and SCTLR2_EL1.NMEA
+	 * makes the SError non-maskable: a virtual SError is masked by PSTATE.A
+	 * alone.  Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
 	 *
 	 * As we're emulating the SError injection we need to explicitly populate
 	 * ESR_ELx.EC because hardware will not do it on our behalf.
 	 */
-	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
+	if (!serror_is_masked(vcpu) &&
+	    (vcpu_has_nv(vcpu) || (*vcpu_cpsr(vcpu) & PSR_A_BIT))) {
 		pend_serror_exception(vcpu);
 		esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
 		vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));

