Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B5A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 20:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gcmKlYUf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeMAbHsW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f8p/QB6a+TU2KBJXj4ZdcD2f10LPJBJR6233nOdQobA=; b=gcmKlYUfqzJBo1B/F3Rv6el18Q
	GkGurK51kH4HTjYRzvLvf8V1Qw3S3gvEE4mtsF2zTo9NlMmJq89pomMARWVN7WN7RXUcFbrjK9BVW
	kfxx9nT1/Hrc2ojromRjK+wNQrus9UN1+/g9lvEmpY62LPPYQl9mukNyCqzDIS0huVr1a3l4OJGFq
	31YrT/3VQne5AWCrI2smqVXPwDz+qpAfg28rf461Hyg3TCF1K9iNpxwUCxMUlGSn+R0CdO2YAu68a
	g/JQNm0Iu2z43aQJsxHtxD9L+NohPits+gK19x/PeGDBBa/zcXH5HyTOOTG2YQwskUMKceTqtGA9r
	jPHLjASQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSYm-0000000E4O5-3Znf;
	Wed, 23 Dec 2026 20:03:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSYl-0000000E4Nz-2yuO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 20:03:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A10861B40;
	Wed, 23 Dec 2026 20:03:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92EBB1F000D9;
	Wed, 23 Dec 2026 20:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056218;
	bh=f8p/QB6a+TU2KBJXj4ZdcD2f10LPJBJR6233nOdQobA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HeMAbHsWFexWdyf5jCUOYd+gx9/+aRRFBh2LeXSG3ceh9l4kGZJ3KbEHCkArB8SQK
	 Ej4HGL6cvlNyvUFS7uKpELsOi53hTimuQIjKioA3hxiIwnydK+zAahkEmuAZxMVwJ/
	 svw0RG3G1MMlkqpsZ1ImGqlq2Z0Yrqj7OAIYwM+naOLNF4bmBCJVL9FQysUEAQ4Nf+
	 T157WO1UHSPuaOgF6dwu/mrfCQObclh+2tj1PcjCZo8gHDY6HmuTkaDXx4p3TpsvjV
	 /5qNgxzPdOA18n4R9yx7JBjdezvXyDrcr/B6DsGcVVkioIOV7Mazp2j421RvmMGIRb
	 O4+vC0PuqfDlg==
Date: Wed, 23 Dec 2026 12:03:37 -0800
From: Oliver Upton <oupton@kernel.org>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Message-ID: <aywpGSfJYpr282mA@kernel.org>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 02:21:02PM +0300, Dan Carpenter wrote:
> These are minor bugs that affect vgic initialization.  They come
> from our formal analysis at Pereq.  I don't think any of them have any
> effect on real life, but they're hopefully easy to review.

Besides the sashiko bug and my changelog nitpick this all looks good to
me, care to respin?

Thanks,
Oliver

> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
> Dan Carpenter (5):
>       KVM: arm64: vgic-its: Reset ->vgic_its_base on error path
>       KVM: arm64: vgic: Don't lower max_vcpus when kvm_vgic_create() fails
>       KVM: arm64: vgic-v3: Reject REDIST_REGION after a legacy REDIST address
>       KVM: arm64: selftests: Update the mixed REDIST_REGION and REDIST test
>       KVM: arm64: vgic-v5: Read the VM id after the init check when saving ISTs
> 
>  arch/arm64/kvm/vgic/vgic-init.c               | 13 ++++++++-----
>  arch/arm64/kvm/vgic/vgic-its.c                |  2 ++
>  arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  2 +-
>  arch/arm64/kvm/vgic/vgic-v5.c                 |  4 +++-
>  tools/testing/selftests/kvm/arm64/vgic_init.c |  6 ++++++
>  5 files changed, 20 insertions(+), 7 deletions(-)
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
> change-id: 20261218-vgic-setup-41016b4ba041
> 
> Best regards,
> --  
> Dan Carpenter <dan@pereq.eu>
> 

