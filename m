Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E920606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zlwzy9pb;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q90dumUf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AnRM+fTM7eIdWnDQ6OpEWZQCJTeWYCHYV9bE4OesmoI=; b=Zlwzy9pbORsbBb
	92IErFTtMSTHB7bYylsHtwDrHH3VyFckexTSzzdACBnq69nyRLKams40GWAiOMe+H9y/BN8/SHKnk
	EhVWcozbgyNRVwBgs4N7ShkZCeE2F7tTG157mCBRzfrfjO5zBDR71DmIufBIDeLftVnh10aI5lDzS
	x63Abu8TlWLR2/deUGgF2W1r6OhgpPjKrLB9cw1ErViycvwoASDadWpBnkTTsnH3eWTq7qXgG9WGS
	6Uj5xlmdoB/lgd5X9CdbNEbLXDg3JR4yI1UhJCDe6AZiMpo2KCNgKaV88Br1K3oEu8d8kWOE7CoCB
	3tQ3pucZagRyJqzzh1zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1sv-00000006mKa-1jhN;
	Mon, 14 Dec 2026 08:58:17 +0000
Received: from out-143.mta0.migadu.com ([2001:41d0:1004:224b::8f] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1sr-00000006mKC-3ah1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:58:16 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=b319W1syEu7s6DUlYq5iYIJ8GRnDCI6mEIBj/0qr+t8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797238689; v=1; x=1797843489;
 b=q90dumUfmjvWOMuH71X/QABAdUh7TJtTzY5gEevg+1zsZVXBuGjnHVmGRm93Fq89FNVX9BSd
 16YGYcQCpK9KgoVam075Qie6Bh7zRG+U58C/8N9cOWZrcBr6yHqEOmwXfBAeIwVIhD6HtrfsoHh
 qOma3W6NMSwZF6nI+tEuoyYo=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a27c936173ca0750;
	Mon, 14 Dec 2026 08:58:09 +0000
X-Mizu-Trace-ID: a27c936173ca0750
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	Oliver Upton <oliver.upton@linux.dev>,
	James Morse <james.morse@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU operations
Date: Mon, 14 Dec 2026 08:58:07 +0000
Message-ID: <20261214085807.3421539-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210110722.31693-12-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-12-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_005814_567934_D118D9DD 
X-CRM114-Status: UNSURE (   6.54  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven, Suzuki,

On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
[...]
> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
> +			ret = -EINVAL;
> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;

Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
in pKVM don't take stage-2 access-flag faults either, and
pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
still returns 1.

Cheers,
/fuad

