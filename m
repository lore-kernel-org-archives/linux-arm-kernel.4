Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F76606F7DC
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QW7prOeU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXMjaGr0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xhVuo21L9B85NdLgxKbMcKhWn6pmpd/QnrGtU33NZOk=; b=QW7prOeUOoq9TkJG0NHh51aLD+
	0xDsrkAz9r8iDO3mOUvvOtIPPuahN+EI6Zue+2j1sj4bgq+XRaJNart0dRBxsusGTUxmVGVxlqwCR
	zuFvfMnDgfdX2kPfLpMdH+onOKlM6Pv2JjyguYDa43BjSpaifsZB0cMjeKntzkG4qAsHpwcycHE0u
	J0amkiEsCfAXvl+8+HhDFOvJa5AKFSeTu9oJwqq/o8CX0XkcYmHBo8izCaMfZAP4GqhZagGuHDn98
	x7ZKtREEHuFiof6xC3gMxQqktnwqOXeGtYBNBxk9JLdbw4rdf0W/pauShDk53BNBdNUpthCJ2Pp/U
	PS9L3B0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIqv-0000000CJp4-0GsW;
	Wed, 09 Dec 2026 14:41:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIqt-0000000CJoL-31gP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:41:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 401CD422A3;
	Wed,  9 Dec 2026 14:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C4A1F00A06;
	Wed,  9 Dec 2026 14:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827263;
	bh=xhVuo21L9B85NdLgxKbMcKhWn6pmpd/QnrGtU33NZOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SXMjaGr0vGuX+v2ywhjWq13mFPpWtBQ+HAMKplB/DJOXkPu41xk7RrylNBLbx08cR
	 UgdJT7aOSbXoObICFNhppUCbrfk1wXp2zmskrFNwe7cfnxDUn5fswE42aH9sKiHNPS
	 z6VRhvQ1XGnegc3+ewUnbr/z2EL6r2tuUArtKC9CZ/jeXyfleZFNio64oNBlx7+y3D
	 Ise0rVtGunl2fcG1uoZ2zcAWGrNik8zbSynkLhrz+vWKWXNC6/KNsr2PmJxxG1RF+i
	 9t6g+2AjOifa9HhgdRT8/Q2s4JYeQgf+X65DxkJO8YnxoiReyCqd54q3UoA4jpWvQ3
	 BxixGyYOIuMNw==
Date: Wed, 9 Dec 2026 14:40:56 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jing Zhang <jingzhangos@google.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Fuad Tabba <tabba@google.com>, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid
 VTCR_EL2
Message-ID: <axlmAlb8ILqZKDph@gremlin>
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260928152507.2116110-3-fuad.tabba@linux.dev>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Sep 28, 2026 at 04:24:59PM +0100, Fuad Tabba wrote:
> Before walking an L1 guest's stage-2 tables, KVM checks the starting
> level in VTCR_EL2.SL0 and the IPA size from T0SZ against the granule
> and PA size, and sets a stage-2 level 0 Translation fault when either
> is invalid. The check also WARNs, so an L1 guest that programs an
> invalid VTCR_EL2 triggers the WARN on every walk.
>
> Drop the WARN.
>
> Fixes: 61e30b9eef7ff ("KVM: arm64: nv: Implement nested Stage-2 page table walk logic")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Hey Fuad,

I can trigger this WARN_ON() locally on my M2 mac by running local test code
which, in a nested guest, writes to its VNCR-virtualised VTCR_EL2 with TG0 =
0b00 (4K), SL0 = 0b10 (level 0), T0SZ = 16, on a host with pa_max 36, then runs
a guest of its own.

On the first S2 fault this makes check_base_s2_limits() fail which triggers
the warning.

Since this is guest-controlled, it shouldn't be producing a host kernel
warning.

I think Mark said he wanted you to split this up, but since this is easily
repro, could you possibly prioritise this one and send it out separately as
a single fixup at least to address this since it's quite easily repro?

Feel free to add:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

To it.

Thanks!

> ---
>  arch/arm64/kvm/nested.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 3c4fc566eafc6..98c1f8c193319 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -279,7 +279,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
>  		return -EFAULT;
>
>  	ret = check_base_s2_limits(vcpu, wi, level, input_size, stride);
> -	if (WARN_ON(ret)) {
> +	if (ret) {
>  		out->esr = compute_fsc(0, ESR_ELx_FSC_FAULT);
>  		return ret;
>  	}
> --
> 2.39.5
>
>

--
Cheers, Lorenzo

