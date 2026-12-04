Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAC8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CA66qT65;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=re6VLkBo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UqgY/S/CII1hYd7eTHXkxoUDpPi6QdSqNRpJEbDwAmI=; b=CA66qT65laZyffCLP2wZN2BfZb
	zhujOLszw/wRvnsHTOfp1/zAsyn6GEv1Yh4KNWFY13UisXur06JAaXzPMlZfRLStisBcKMQiABhEO
	Gqp+KULEmFCv0TtPqRy55RcPXN3JepJr3/uMJHfAFsMLDJ9dsX14R3/VDgMsZcxgZkwsqHyuN5Jrm
	nic3JSF0XZ41kiuzOHOkLNtnLg3xcC1ZGu4ctvSJdGpaa94MxmnzCy72dkOyd/a0ez26GXq5svCmd
	WtSesIFdSp286RFkxvW/ao6MtZNA3E4UZqkvNz1UVcKUqA+X1CuVWcS2mB2dccbvorKVxY21KgLz+
	FeYKrMVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWBQ-00000000wDZ-1iKq;
	Fri, 04 Dec 2026 16:30:53 +0000
Received: from esa1.hc1455-7.c3s2.iphmx.com ([207.54.90.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWBF-00000000wBj-1TKv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:30:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796401841; x=1827937841;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O9VCqfnqp1KR49/0ycSlL/UoyB79FAbUzfF8e5jGYow=;
  b=re6VLkBoPYmqfjPCSEhT/K4OUvE6+VTvDs4gil/C8BkNxSW4CO2uUMk7
   tHuUnC7G4LRtalNEtsuJjJEc/Xcau653zDRu2owB8RhcuIbE3dLyRdxYY
   oP3VbgSPFuAdMflgLdjByb/Y7OHJUkS4Y3w46ndW4ZEDJQYnkUL8rmgIw
   C1gxD8SS3aOz9PxsPj6t0i2pgt+EuzKqD681XxrQrdRjd034KM8gpeTLn
   Z1M1YhUqYCPRBFnQoaAcWdVsHhj3KGnO115WHzHkvSdzQwVKwTWDtN8y6
   SSY3vcmIHtSJbpIhtLZom+sjRJC+U9cNuzvNJ6flntr+zbTSHA58TQd+5
   g==;
X-CSE-ConnectionGUID: 4RyFRtxMRmKItGWVsidkdg==
X-CSE-MsgGUID: P3MRC7E9RIKGK06gr2O6QQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="264275661"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="264275661"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa1.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:30:39 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 1517DC05C57
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 16:30:39 +0000 (UTC)
Received: from az2uksmom2.o.css.fujitsu.com (unknown [10.151.22.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id C8BD41400600
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 16:30:38 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.23.61])
	by az2uksmom2.o.css.fujitsu.com (Postfix) with SMTP id 2319B14063A9;
	Fri,  4 Dec 2026 16:30:30 +0000 (UTC)
Date: Sat, 5 Dec 2026 01:30:22 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <axLnQQFSSNMOM03U@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083047_787741_48A31AF0 
X-CRM114-Status: GOOD (  14.05  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/04 11:57, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

Hi Steve,

As usual, I've tested the v6 integration branch on our FUJITSU-MONAKA
hardware and confirmed that a Realm VM booted successfully. I also
tested it by building the Linux kernel inside the VM. No issues observed
so far.

For the series:
Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei

