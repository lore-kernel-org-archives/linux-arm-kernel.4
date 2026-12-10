Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB2B606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oIompg0i;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=pMMF6287
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vLeM6Q4y+wKaiMm06Kiufszfh2NqM8bjRgzJK8Yc38k=; b=oIompg0iqKvTQBMDaTeZehFwlq
	vUzMjy0X5lJqomb+NLAqiofFplRIoqAiA+7TJXAx82XSnFK0bZBHvz0NqkJffrr/U4fV8wH3YgHwj
	6Uco4eJxck/+DcFD5H2jbkwz6hWUNcsWqyhkkkiGHftjPeFbPpQvNLLddg1NwiuIL2eIAz1Gymvda
	UJijdnIsXHnafDPiw/snjL/PtKN00Pvf9dMocR6OzTcSVQdCqx0w/vq72/o0xwlVAIqz5aykoh+hw
	Zq+DGKGzEqY3TzY/W3TtJc5T2mIGEQSDKNMQqqjmjVcxKwfpoPnGbZGZhOetob1m0JdP1mvOA6Ah5
	+HskClTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeKo-0000000FGOO-3LPJ;
	Thu, 10 Dec 2026 13:37:22 +0000
Received: from esa8.hc1455-7.c3s2.iphmx.com ([139.138.61.253])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeKl-0000000FGNF-095X
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:37:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796909838; x=1828445838;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lzcMGhZDvqbA/VbW/fFtjkDowS09U/4wMqpna0KJ4MA=;
  b=pMMF628749DnL+N8APJHC+XJdfgtFanIi9EO6g7cCqrcnHMb8UZYjPV2
   G4CeXO5pM8uXaCWUavgCqmLGfahcKKEess/4CxHOJpKL3m2pOmNdHLk4D
   NlPK4kkXdoF9pDrMec5kOofpL27hbbESawQPAml+jvyqQl1sobvZywhWo
   H/oSptXva1nEtK4G2k9HQDhBBBrQLUyVAoyFOxLL1JhKoqTy3YlRjxfEs
   yy4NiO1IGK8+hNP92SnXVzHd1Bj16LEZwb/XIM6Dv6TqjpF2l+UdDYNQG
   UsDnPpKMjQ5gxxE5jVSsTZ6oEBM9rtY29DtTJ3/Zfk4cPgvilJPF2Mbhj
   A==;
X-CSE-ConnectionGUID: Ka2f9FP4RdmbD68T3V92CA==
X-CSE-MsgGUID: Gte0p7X2QBSy6kawGJLnoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="252926330"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="252926330"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:37:15 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 9A8F11002B84
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:37:15 +0000 (UTC)
Received: from az2nlsmom3.fujitsu.com (unknown [10.150.26.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id 4AD911400607
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:37:15 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2nlsmom3.fujitsu.com (Postfix) with SMTP id C7BCA101BB44;
	Thu, 10 Dec 2026 13:37:06 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:37:05 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 02/11] KVM: arm64: Pass range filter to
 stage2_unmap_range
Message-ID: <axqqzbV58WD5HCTg@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-3-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-3-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_053719_584367_74E172BC 
X-CRM114-Status: UNSURE (   8.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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

On 12/10 11:07, Steven Price wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> With the introduction of private memory support, we need to handle
> invalidation requests with filters for a given type. Pass the range
> filter down to the stage-2 unmap operation.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

