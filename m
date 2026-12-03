Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27E2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jPuEV7E+;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P4zsdrp3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=; b=jPuEV7E+968He+s7r5EOwO/+Qh
	5vkS2IUpLJmUpPQE7nBWC9Ie1It5efYGID2Cww3MbKAH6abfc+yOq9u+FgfbpCOOYdhbIDkIGHIkL
	XDo7F9XJIre6dEjKdSwRRS6bKK8prxIOa1+a2FtCJu7OB1j3ed2jvwyGLI6IHNpu90e2FOf/si0fx
	AuyAsgwd3Uf6PD4n46smqvJX003fL+uk6bOTkHatSQwUw0zxrMAAz+A8447Yoo4TqVsDli/vLX+Ig
	R7v8x6hY0z+/INTFY8idXF4Pprynfv7Bv3RZY4rfdYNU+apPrGlcApndPBJzV6pbM0dH8pzpbCkrp
	H+wcznHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Hl-0000000EQvd-20jF;
	Thu, 03 Dec 2026 11:47:37 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Hj-0000000EQv6-2h7U
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:47:37 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-48e47347279so8778250f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298452; x=1796903252; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=P4zsdrp385w+IgAFWdaqGukBSpF77RqNp8srcozwzwI53tidRjqbRWhxCpaxRDxniZ
         gtWxqrVpwmSoBzE5VVU9SucPOn/R5UJ4ZR368KZCvwgchMgumuevldhVdCBscUnanq9c
         U8PDikpUYdhjTeCIbtYwTi881Bw6JYV/X0WMns+gdKRMbsG3bu0D/kz4RFPivMQj1qxS
         QnkgB5LNIgdl4I/OvdznszU4kdAxqSS8SduJlAJ3QHb4Y0eFJdXaBSf0OcFgvYCRAoFp
         G6A02RSU2b9Kl0IQThCTFd3K5vgSnZrsn/jm2BH9JjJh91EPnOJvsG7QHpMkzxKB9gES
         MW2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298452; x=1796903252;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=JlsJIxRlfcUUvm+mAEoNYmfnNIjgaUIRqlNUIQSq/Lb9oRQqkHKetgUfouqWiW3vka
         b8Pt7mJUn6b7DyX7nO2PtQW38d/LNypP3oElDaf/Z8zOxwslsPiMFiLRNuCfW5CnFgzK
         tJULhFebZrbaH0ZfwAy42XzzP4KkQwTA8CxhBdnhwBKQml0728ShLjguq27RBwTS7GZI
         7gWDObI0Hb0eXODjgRCWXoU2NwSEV+ebgbwR4Guzbod3nTzBUGSxmdgHRizZwWAWHRJ5
         +DWmIku/XtzcznT0Gl01vrir8vS+IyoynwrLWpXiF2fmvGGoX8p2iqeXgwmSdu2hK24D
         ACmQ==
X-Forwarded-Encrypted: i=1; AL+hErEl28qgXdvfrPKwk2uodIph3MyfRIBTm1K6/RU5L9Gi33fFy3033kDpgxadplbKea9c+1oiKeFTjwVecEFEexJa@lists.infradead.org
X-Gm-Message-State: APuU4Z/fE6jDFQIlFOjnVj1opVsRP2w2TmwRZq/cnL1DDgPPAtCk4Qsg
	3VKle3SsIQpnB1dFP8/rGK6UsO996oo+xLQ836yJJ3GIk8EafXcXyo1riDhvXCKvww==
X-Gm-Gg: AZFdTZfh/1+yE2pDgZph6ZOfFcGH9LVFrI3dQ3oQYsx0AN5QV3KWgXb1rwJTOuhfiSw
	x6Co5NOx2VYKyHbWa6cAf9GyLhHwfg3yQ+V2d38JBRspbei5u9rn1MJHWOAPL2TqIaLIzt/IV9I
	U98SNaVcB4P1IuzKaDaOouI+iu5jkTiA3+yyCEqFnsHFhQzu+UN1Q7myvdIg59cBxoBzgOG7Fvo
	cJasxPgQu3hCfidxF3TmZwaCRdxkMQBEJ8nNRAUSN7wgVF/eLSsC/3SOX+At3IKLF4/nIw0PMvO
	uZMzf/k0PRWn3DH43rrM/YkVZ3C9qbHy2OlSIxk0179hg7xkSTS5mJI24atack574pEdrRxhmWf
	oR4LdFHxgRKc7Zit9Q7IK0dkfHwwptm7tgjzZSRGrBNcG1+CH0bmYwZXqUMOh9yO78439yFio3+
	46NgyWOnwB1xykQToPDAw81YdK6iUrunn9HWsUrnTpWHIHrJdK9V+SdOHLQGi+gguISsVC+f1Um
	f2KKmsSFcIgp3K9Cbo9ZErdco7t86GIdWh6XixSHuiwnJaCpWrfnAG2Mo1cm9Ekep3bTCAKjw0d
	5pf2lKUVu05IcjTmZAaMFM9M4wWY4jRMVkxJoPF/xv1b7rAI8D/H8z0idCtAllcL/AW1KBx+XZ7
	iUaJ/0g3JJEmc3eLzB0fk
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id ffacd0b85a97d-4abb83116bdmr98419775f8f.51.1796298451061;
        Thu, 03 Dec 2026 03:47:31 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm86818520f8f.20.2026.12.03.03.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:47:30 -0800 (PST)
Date: Thu, 3 Dec 2026 11:47:26 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Fuad Tabba <tabba@google.com>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
Message-ID: <axFWzuGkaLuUajj4@google.com>
References: <20261125153911.106793-1-fuad.tabba@linux.dev>
 <20261125153911.106793-2-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125153911.106793-2-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_034735_754908_B3804DF7 
X-CRM114-Status: GOOD (  20.60  )
X-Spam-Score: -14.5 (--------------)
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 03:38:52PM +0000, Fuad Tabba wrote:
> EL2 allows a protected VM both ptrauth features whatever the system
> supports. An id_aa64isar1 override can leave a system with generic but
> not address auth. EL2 then doesn't trap the guest's key accesses, but
> it doesn't switch the keys either, since the switch is gated on
> ARM64_HAS_ADDRESS_AUTH. The host can read and write the guest's
> APGAKey.
> 
> Only allow the ptrauth features when the system has full ptrauth, as
> the host does.
> 
> Fixes: b56680de9c648 ("KVM: arm64: Initialize trap register values in hyp in pKVM")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_pkvm.h | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_pkvm.h b/arch/arm64/include/asm/kvm_pkvm.h
> index fd042d2b54624..155ac35069245 100644
> --- a/arch/arm64/include/asm/kvm_pkvm.h
> +++ b/arch/arm64/include/asm/kvm_pkvm.h
> @@ -76,11 +76,14 @@ static inline void kvm_pkvm_vcpu_allowed_features(struct kvm *kvm,
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PMU_V3))
>  		set_bit(KVM_ARM_VCPU_PMU_V3, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
> +	/* Without address auth, EL2 doesn't switch the guest's keys. */
> +	if (system_has_full_ptr_auth()) {
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +	}
>  
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_SVE))
>  		set_bit(KVM_ARM_VCPU_SVE, allowed);
> -- 
> 2.47.3
> 

If we mandate both GENERIC and ADDRESS on the host, do we need to also update
vm_has_ptrauth() to

  system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
                                 kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

and pvmid_aa64isar1 to

  MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
  MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),
                                 

-- 
Vincent

