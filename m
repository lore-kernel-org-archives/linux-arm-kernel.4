Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD08606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q0O43R/B;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M0RUOLv8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iUvYDFmGHedkN4jOQ2K+aG8nH7RrALi2n4gn10HtjwE=; b=Q0O43R/BPWmvrC
	9EQINXXf2sTZCCEvj4+EijNmzrtF+4saV6viadtk5kjHh/lVqaLyS3ziunoNKzn2TIQEYtTTP52GE
	YYXciJNRaqvpA0PJoboHpCX8cmmVlivYZwQy0lBkgxc1NZXkPeYJBi0wWLhwDnTXWeN4bucWwaacs
	HFLKmCAyhMGNOwdkjVuLXwjyazhArebz04O4dP7E4unmGkGgvAb1hB1lwPWl8czAeUV1NBmrExISH
	E5A2umCJUaz2MB8Wjk3/BZlG1PlpAWirTVHLyfjL+5sA9pdnxJMjcBCkwLSYNICsoIqTGlvgGnkMH
	QfvgDHVlFw7i1pjJIOPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1ZP-00000006ilb-2qQj;
	Mon, 14 Dec 2026 08:38:07 +0000
Received: from out-18.mta0.migadu.com ([2001:41d0:1004:224b::12] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1ZN-00000006ikD-0d1E
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:38:06 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=0Dq8J4FuGZ/ldLBT6a7ZvjFi7GT/IZ8CmDjN2xQwo3I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237482; v=1; x=1797842282;
 b=M0RUOLv8l5WRih7B8qqqWIyP+abYKQFmuM+KQofaYzWU5Z6Qqf276zm+qOriUS5qsV+IXNe9
 esqNgo8Hs704X2Mcov53oADG2uj0z2DdZfhYldoGjByU8DaO8SNJf1x75STz/lfP+ZyRSlRxkpV
 YUlk9bF9iUGXefQ36cYuQXkc=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 162609bb1dfcbb20;
	Mon, 14 Dec 2026 08:38:02 +0000
X-Mizu-Trace-ID: 162609bb1dfcbb20
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Steven Price <steven.price@arm.com>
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
	Suzuki K Poulose <suzuki.poulose@arm.com>,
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
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of memory
Date: Mon, 14 Dec 2026 08:37:57 +0000
Message-ID: <20261214083757.3352502-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210110722.31693-11-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-11-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_003805_371139_42E0F77F 
X-CRM114-Status: UNSURE (   6.31  )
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

Hi Steven,

On Thu, 10 Dec 2026 11:07:20 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
[...]
> +static int realm_map_unprotected(struct kvm *kvm,
> +				 unsigned long ipa,
> +				 kvm_pfn_t pfn,
> +				 unsigned long size,
> +				 enum kvm_pgtable_prot prot,
> +				 struct kvm_mmu_memory_cache *memcache,
> +				 phys_addr_t *mapped_top)
[...]
> +	if (prot & KVM_PGTABLE_PROT_R)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
> +	if (prot & KVM_PGTABLE_PROT_W)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);

RMI_S2AP_DIRECT_READ is BIT(1) and RMI_S2AP_DIRECT_WRITE is BIT(0) in
include/linux/arm-smccc-rmi.h, while in S2AP direct encoding 0b01 is
read-only and 0b10 is write-only. When prot has KVM_PGTABLE_PROT_R
without KVM_PGTABLE_PROT_W (for example on empty_zero_page or a
PROT_READ VMA in a writable memslot), realm_map_unprotected() would map
that memory write-only. Swap those definitions in arm-smccc-rmi.h.

Cheers,
/fuad

