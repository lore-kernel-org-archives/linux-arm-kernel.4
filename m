Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4212A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E66eScn1;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v7XhRmLB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u490cTr5Id65plRkz5xZWMe78dJ5ZXYDrJsQXdTDzAU=; b=E66eScn1GaJqsZ
	rI6MQR7HZrL2J8pnxyra3KQs+ztSwNdBU48z+1rsAAJp9uc8nYljpVraeCrKPQ6WR9uPsGfGlwzPS
	K4fMSMH/R3eMrP0t0cmt8iZnY5HrzacNreWR6pQh8Ax2FYp1437veBLRfyE8GYR1BULJvCT/8mnac
	GMRK/FggyOvby4hNgEaUV4b1P48uByJX/Lo50AH5lEZKVk9PSwV670KXji6vjXBjFcIJRfJ/DNXNP
	4NJ+w5XQ9qiMwk+zjkNNF611XVcWhpvZzG2UtpBsKYvRHJh8qdUvagSXeqj6MZW6C14NFyKEJARgR
	+vvd4L0r2pjdSOmgK2ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RC-0000000E3SC-1WFP;
	Thu, 03 Dec 2026 09:49:14 +0000
Received: from out-51.mta1.migadu.com ([2001:41d0:203:375::33] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3R9-0000000E3QF-1xpp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:49:13 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=uf/POZZBhIX3YAvmRCVmfYQXq98lDHaBD+H96Kcgcnc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796291350; v=1; x=1796896150;
 b=v7XhRmLBywEB++PAy2i45kmQftf8olFU0n8QNFf+UAone4ajaVts4I14vfuKQjZhbD7CLg6R
 K2iUh7mQK4gR6yjJv4/IdczVh+mXJhkCDa2c/ken3FQCj/7MoaV8RioW0HYlCkik55cluX4myvX
 dUgfBns8gCeEczIFLPtS1NSY=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b50b207df6d13058;
	Thu, 03 Dec 2026 09:49:09 +0000
X-Mizu-Trace-ID: b50b207df6d13058
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] KVM: arm64: Honour the requested IPA size under pKVM
Date: Thu,  3 Dec 2026 09:49:07 +0000
Message-ID: <20261203094907.3727339-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axCCwQqUs0TEN7MS@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev> <20261105075606.367005-4-fuad.tabba@linux.dev> <axCCwQqUs0TEN7MS@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014912_605824_F4097C62 
X-CRM114-Status: UNSURE (   8.28  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

On Wed, 02 Dec 2026 20:42:41 +0000, Vincent Donnefort <vdonnefort@google.com> wrote:
[...]
> > diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
[...]
> > @@ -30,6 +30,8 @@ unsigned long __icache_flags;
> >  /* Used by kvm_get_vttbr(). */
> >  unsigned int kvm_arm_vmid_bits;
> >
> > +u32 kvm_ipa_limit;
>
> Nit: I think we have __ro_after_init in the hypervisor.

Will do.

[...]
> Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

Thanks!

Cheers,
/fuad

