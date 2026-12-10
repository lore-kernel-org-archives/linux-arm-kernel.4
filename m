Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86322606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZeybSWn;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QS1aRGAx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oixI5XJdOKPi/Vhn2iOKIGTSI4xKKRGH/GokBD3C2qI=; b=dZeybSWnpq6kt9w1nVn9Mqb+eE
	EC85zJk+X6h5rOFkCxHNMhEDKNQxBrk/woUzcfe8j3g7yTpDpy4ynTkv8jTLMIksUbj4PtTNvhXjI
	R8SUvqBiQSXmopdEC93te/4aF6VewaJJm9gudxU6QLU+rMID4Ewt/WjX/FGzMnxrvYA+dqQqAboG3
	z6o/3fkk6KkQg0Vg5R32G4M0+6iiCJEH7tJWw+XPUGOvyKsJbQplaf+v2zcCiVzGuuuxGg8suOMEV
	S1XZnQMU4MWtUH83wH7QAZbmd+JF9kTSaMJzSl9nYbw6E3vXjRge3/KvOxMOObPGcX32OsxmNoaBe
	zEK7YhqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdgJ-0000000F7jT-0rqL;
	Thu, 10 Dec 2026 12:55:31 +0000
Received: from out-216.mta0.migadu.com ([2001:41d0:1004:224b::d8] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdgF-0000000F7iC-3pQL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:55:29 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=oixI5XJdOKPi/Vhn2iOKIGTSI4xKKRGH/GokBD3C2qI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907325; v=1; x=1797512125;
 b=QS1aRGAxXIwS/W2E9Cc620NCuWf2pSggBKoGetmRKBKB0Omn9ieAvMMf7+kkzDQ7pc8uoXvO
 t3eqe573E6tYNG12XmBRn6bPADvuYj2sGLHSyGW+iteG+d/HmuamdgT/TwKbsOHVau0WRgHfpOi
 6rMFWYkpmqbs1+45XYexnIPk=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id dda1f08b838bdb7c;
	Thu, 10 Dec 2026 12:55:25 +0000
X-Mizu-Trace-ID: dda1f08b838bdb7c
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c35549daeaso7654e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:55:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpRLn8W99XrmoRQ4x9/9y95xh5885YEoFvwtMTTJ5Q53tEweB93f0qkW5tPjaCp1d5bktMho1ahpe8eUJQb/bP@lists.infradead.org
X-Gm-Message-State: AB4q+uE8Yp/tTH/ia0/Ts4enaC/mR4DK63LngTVFRlSTvtqQ1CXhv6ah
	mNnwqqdVZ1F8ESPzJvvu3vCQU91CvHqRxAbSp63k7ZOL/2liG5r5pZTXCiWTumSt6h8HJkHEqiy
	bcNBg7m5yS7MULmaFEV0217N9vH56buH8SnUk5fdQ
X-Received: by 2002:a05:6512:2c8f:b0:5c1:5972:4216 with SMTP id
 2adb3069b0e04-5c46add80e4mr109738e87.3.1796907320094; Thu, 10 Dec 2026
 04:55:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-3-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-3-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 12:54:43 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwpve8Akoz_r-5w+pVxQaH4hd0x9HQMqT0eyHY_FT94VA@mail.gmail.com>
X-Gm-Features: Aa3M54qz-6FlByUeqaq4JUT4QAUsApKGgKHhi0P57YhSAb28So7bR76knB0ZWXo
Message-ID: <CA+EHjTwpve8Akoz_r-5w+pVxQaH4hd0x9HQMqT0eyHY_FT94VA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045528_234024_FADA28AE 
X-CRM114-Status: GOOD (  11.62  )
X-Spam-Score: -2.1 (--)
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

Hi Jia,

On Mon, 07 Dec 2026 14:28:50 +0000, Jia He <justin.he@arm.com> wrote:
> KVM_PRE_FAULT_MEMORY calls vcpu_load() before the first KVM_RUN, while
> arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
> nested vGIC state, timers and PMU on the first KVM_RUN.
>
> Running vcpu_load() before then reads unsanitised guest sysregs and
> touches uninitialised nested state, allowing userspace with
> ID_AA64MMFR4_EL1.NV_frac=0 and HCR_EL2.NV=1 at EL1 to queue
> KVM_REQ_MAP_L1_VNCR_EL2 and trigger a NULL vncr_tlb dereference in
> kvm_map_l1_vncr() on the first KVM_RUN.
>
> Call kvm_vcpu_first_run_init() from kvm_arch_pre_fault_allowed() before
> vcpu_load(), matching KVM_RUN's init-before-load order. Keep the
> !kvm_vcpu_initialized() check ahead of an early signal_pending() check
> so that an immediate -EINTR does not finalise the VM, and document the
> behaviour in Documentation/virt/kvm/api.rst.

Could you reword the last sentence? What keeps an immediate -EINTR from
finalising the VM is the signal_pending() check being ahead of the init,
not the order of the two checks. IMO not worth a respin just for this,
but please fix if you do.

> Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
> Signed-off-by: Jia He <justin.he@arm.com>

Same testing as the previous patch.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

