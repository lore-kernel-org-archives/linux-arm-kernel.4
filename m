Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736EF606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 05:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p8cKwZeB;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=bp4k/5wx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8gviesKU9AEXe8MzITfIphdh8ZOHR/G/UKTV+SxAQ7I=; b=p8cKwZeBu90r0JvzqqR8vvEV+p
	0V+97+LxWivt7hL7w1XH5uPzINZ+bbEuD+YPVtD8NSw4swisI7/uP4V/wWLaWBXZuT8in0/iT9glE
	BiStRLRHdURQ7lqVF7+PCttnebI3JjcDo1dLVFpsv/craU+D3tjt0ZmdhYeAP9QkM4h1i2jrfIrvf
	CeK4iFehJ3H69mL+HweveTvjrB1N0IEOKjIlrtQiA+OdsxJUQ92U+3zsljc/4Nt3tAMWo/cCqdIzf
	heVl5DbZPNaVQ156+lHD7qreKChwsbRU7iRSaWSde0AxqGHBVpB19KBE3/vljtodJNuXUBEZEyziJ
	367wER2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3sh-0000000FirO-1YTw;
	Thu, 17 Dec 2026 05:18:19 +0000
Received: from esa9.hc1455-7.c3s2.iphmx.com ([139.138.36.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3sd-0000000Fir1-3cMI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 05:18:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797484696; x=1829020696;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vNA+tNaK/XAm6xXtjYi0BEgaIudXbgdu5mF+6gC5TCU=;
  b=bp4k/5wxetZ8PQxJAGQwyAi59kSJagjc9KJqdqZG8+qYe0Cwh7Ge4z/s
   NG2ylthTS1b7N7QFVgSLR8nPiRBaTmg6KxaxjtDHfMqivXB/4koK7wY9t
   KhxgROeicIlr6pVq8AisxoZ196JHOPTEe+Ii0SnKDW5Ap21QN6X25RyIo
   0vZ8/vQvK0XMw58VTUIEupBspkoNg1oMZlVJswQy+6LmsD1sDBtSoTjA5
   ITdwJBPVPwgsyk68Z60LZonTZ7ur4Npbt9ztuIDB7GbcuCs8m0mUmNP12
   MpDa5e9xJxoF0QHFSg0NvkBFi1f1m3/sEk95zgmV9FvLx31B6tg4kJpU+
   w==;
X-CSE-ConnectionGUID: r+YHJMPcSQ6Z3B90BzuB7Q==
X-CSE-MsgGUID: Ufn097l5REKnJpToMk4vOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="253318026"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="253318026"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:18:13 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 1C70EC023DC
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:18:13 +0000 (UTC)
Received: from az2nlsmom2.o.css.fujitsu.com (unknown [10.150.26.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id D034E1400624
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:18:12 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom2.o.css.fujitsu.com (Postfix) with SMTP id 559641800D6D;
	Thu, 17 Dec 2026 05:18:03 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:17:58 +0900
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
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <ayNvXadIuzzLMNSP@FCCLS0092175.localdomain>
References: <20261216161749.161009-1-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_211816_396418_657FB32F 
X-CRM114-Status: GOOD (  16.50  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16 16:17, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

Hi Steve, thanks for updating the series.

I tested the v8 integration branch, booted Realm VMs, and ran some
workloads inside them on our real hardware. I haven't encountered any
issues so far.

For the series:
Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks,
Kohei

