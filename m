Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3519F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CelC1FZp;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=dkwINUdX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EdqbTUnNiJC2vMBPwC+fQtY8gPVV0H4WzTFFVclSnEM=; b=CelC1FZpL8cHceZss7vRK6CdbP
	j2WnkcYllBAZv3OjVG3HLmVdAQ2uE/XNmx9PHgKTIUOIyFaM3SLMD1pmlbR66KVseLILCN532oDce
	2X7+DiQWkjx/GgHR29jdZPyEJaFdF9oOQXNUIuDvED6p2xKweHU2aNLEO6VLIaDWIdTG37y0y37oH
	201slcadndOCrCR2eRXw+A+w/3kzDZOpw94KKeabgBQyKM+bBIGrtXsdRaTZVZXkwGreBPwxwB8Ue
	j+H4/6QCez6wPyK1teQRri3zq08ol0y691NvZUaCZMtTnhJdKYHgdt1yQmSjHDrfRUaRTgDJ3KFtQ
	s8OnVjhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbenL-0000000FQAU-2Zas;
	Thu, 10 Dec 2026 14:06:51 +0000
Received: from esa8.hc1455-7.c3s2.iphmx.com ([139.138.61.253])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbenC-0000000FQ3z-1tst
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:06:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796911602; x=1828447602;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GOGzRGPvbJSEHwayRMX2dCCn2ILRPDmSs6q4Y+jM09A=;
  b=dkwINUdX8mpld6KNuGhAPVQ+XgH49tMpEtUvpI0iCpljYC5iQEox3iQ8
   9HPt/nMl98wquMSfF/qj0QNYJkS6EQQp9WYrkMXSancxINjvronePlhcY
   AsHkIV7QfHvX4Apq3zIpgYIBWmqqhTh+U/4ISBkrmHTTJ2+saeZyC8Zvs
   qc4384FFxtMh0FTV4Ehy3y/WyclEANk3l+Cj0q0iOnw3wcAgkgCvEqhuu
   C+efDv5HogeJjau3DG+9wh0/HpXRKI3W2dVl37nmEw7XWDz2wFAZbooic
   8VXhG+HSSPiTHTJDzp5ISuR6Fkq5wx6HynwX1mtlMMBOy6Snu0DM1OAz3
   A==;
X-CSE-ConnectionGUID: Bsb/XjsSTqqh/D2Ucz7cAg==
X-CSE-MsgGUID: u89hudY8QZ2lqhLRSjsG0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="252928103"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="252928103"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:06:40 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 473AFC00224
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:06:40 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id 063EA1400606
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:06:40 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id A0E6040808A;
	Thu, 10 Dec 2026 14:06:32 +0000 (UTC)
Date: Thu, 10 Dec 2026 23:06:31 +0900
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
Subject: Re: [PATCH v7 00/11] KVM: arm64: CCA: Prepare Realm memory management
Message-ID: <axqwuB9sCdoLbkP9@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060642_780476_67FD499F 
X-CRM114-Status: GOOD (  15.27  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10 11:07, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Although the changes are relatively minor this time, I
> haven't kept the Tested-by tags as I'd appreciate it if you could double
> check everything still works.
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

Hi Steven,

I tested this series on FUJITSU-MONAKA, booted Realm VMs, and ran some
workloads inside them.

Other than the issue I reported in the following link, I haven't
encountered any other issues so far.
https://lore.kernel.org/all/axqkM0kkCn7dYNfJ@FCCLS0092175.localdomain/

Thanks,
Kohei

