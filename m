Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B9E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FeesFNQc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpLOr8/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oHvBrbAeL88QWPa3RqUbVoWozDxo56cbBRbQISphfNY=; b=FeesFNQcpvR279mfc6G6mI8JVC
	eC3eZxBLyYjoCimsVHRlW0oTiR8E5yFCZCZf5J1bgfQm3yz7TY3XBAQpyKlfckwhPwm/uCzGRNKsB
	09BpDNbcenmd4eiPAqUczpCoPuQua0En6vo5Jyxwi3XoperoDPnr6QdOFiZIoieGVMs/hfPOD+m5T
	vYQxUNu6L1KswRVMu3LmXxwENkR/AhrCV6MKUN+lMLDLH6evrdMXgmGjIVyE58i8rX5gb9lylYoj1
	RTEjDR98wWuS3Np3+1exIR2o3/95y3CqNunbAKQ/6ZNFh1rCBg6ONtYuctOHAe7yHPjMOHcvPj4ug
	EUp00aVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFsl-000000002KA-3nCp;
	Thu, 17 Dec 2026 18:07:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFsk-000000002Jj-3xyu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:07:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 772F743C97;
	Thu, 17 Dec 2026 18:07:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7941F000D9;
	Thu, 17 Dec 2026 18:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530830;
	bh=oHvBrbAeL88QWPa3RqUbVoWozDxo56cbBRbQISphfNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SpLOr8/djibQvBiA1IR0Sr21CQ4VFCgG6ltZLbLSxskmOIjh1Rp6khuy3xQwBknSI
	 0p/BWag89pTVIKNQzJWR3ydMnP82TD6CX7rIPN/dCAcg2JK8ZLTbFM1BhbwBeb3Zmn
	 HifBEsvJSIQEhQSsmPBwYPdYCsIQimYPUy7aPK8chDoJKrfIjd5Zb8fJWyoyJFDRTo
	 +vq85LKJ6m76glaO5A7qlCXSeDAyGzUfD2Qlm1IthxtjzEm2ChWTnrjgL25gki9k6x
	 GJJyDo6CZ7ADCPT+soI7N60pXvuqejLETjGuY+ZoEjC+KO4X1enpjfXhMWwi+aAoRv
	 77sa3rutdEpyg==
Date: Thu, 17 Dec 2026 10:07:08 -0800
From: Oliver Upton <oupton@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Mark Brown <broonie@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>, Aishwarya.TCV@arm.com,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Subject: Re: Test failures in pre_fault_memory_test in -next
Message-ID: <ayQkzIxEzp-lzqzW@kernel.org>
References: <05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk>
 <ayQSWe-Jrz0mGG-d@seanjc-mac.roam.internal>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayQSWe-Jrz0mGG-d@seanjc-mac.roam.internal>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:48:25AM -0800, Sean Christopherson wrote:
> On Thu, Dec 17, 2026, Mark Brown wrote:
> > Hi,
> > 
> > For the past day or two there have been failures in the
> > pre_fault_memory selftest on several arm64 platforms:
> > 
> > # selftests: kvm: pre_fault_memory_test
> > # Random seed: 0x18a30816
> > # Testing guest mode: PA-bits:40,  VA-bits:48,  4K pages
> > # Testing memory backing src type: anonymous
> > # Testing guest mode: PA-bits:40,  VA-bits:48, 64K pages
> > # Testing memory backing src type: anonymous
> > # Testing guest mode: PA-bits:36,  VA-bits:48,  4K pages
> > # Testing memory backing src type: anonymous
> > # Testing guest mode: PA-bits:36,  VA-bits:48, 64K pages
> > # Testing memory backing src type: anonymous
> > # 
> > # ==== Test Assertion Failure ====
> > #   pre_fault_memory_test.c:334: !ret
> > #   pid=3310 tid=3310 errno=16 - Device or resource busy
> > #      1	0x0000000000402687: test_pre_fault_dirty_ring at pre_fault_memory_test.c:334 (discriminator 4)
> > #      2	 (inlined by) main at pre_fault_memory_test.c:424 (discriminator 4)
> > #      3	0x0000ffc9bbdb251b: ?? ??:0
> > #      4	0x0000ffc9bbdb25fb: ?? ??:0
> > #      5	0x0000000000402c2f: _start at ??:?
> > #   KVM_PRE_FAULT_MEMORY failed, rc: -1 errno: 16 (Device or resource busy
> > not ok 51 selftests: kvm: pre_fault_memory_test # exit=254
> > 
> > That is on i.MX8MP-EVK (4xA53, GICv3), the Arm internal CI is also
> > seeing this on N1SDP and TX2.
> > 
> > Full log:
> > 
> >    https://lava.sirena.org.uk/scheduler/job/396018#L3652
> > 
> > I've got a bisect that shows this happening due to a merge with the
> > kvm-x86 tree in -next but I'm not sure how accurate that is:
> 
> I'm guessing it's spot on.  I suspect the issue is that the new testcase that came
> in via kvm-x86 commit 0a4c6ef2d632 ("KVM: selftests: Test KVM_PRE_FAULT_MEMORY
> against a full dirty ring") is colliding with comimt e0c6b1757f66 ("KVM: arm64:
> Initialise vCPU state before KVM_PRE_FAULT_MEMORY") from the KVM arm64 tree.
> 
> I think this will fix things?

Looks right to me, want to send a patch?

Thanks,
Oliver

> diff --git tools/testing/selftests/kvm/pre_fault_memory_test.c tools/testing/selftests/kvm/pre_fault_memory_test.c
> index 9588781fc540..1f4a7eedc916 100644
> --- tools/testing/selftests/kvm/pre_fault_memory_test.c
> +++ tools/testing/selftests/kvm/pre_fault_memory_test.c
> @@ -312,6 +312,8 @@ static void test_pre_fault_dirty_ring(void)
>         vm = vm_create(1);
>         vm_enable_dirty_ring(vm, TEST_RING_SIZE);
>         vcpu = vm_vcpu_add(vm, 0, NULL);
> +       kvm_arch_vm_finalize_vcpus(vm);
> +
>         gfns = vcpu_map_dirty_ring(vcpu);
> 
>         /* A ring entry is a host page. */

