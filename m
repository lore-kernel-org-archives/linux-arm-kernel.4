Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AAA606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=22nVOJek;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=NC1BTjaT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lOzyvmlKLv7LTYskEqOyY7oxWXd4Z71iZefIJajJVNs=; b=22nVOJekdtzai9bNY+5IzU0Cmv
	Tbd1/vqkue7HTy3W758sikgrQlqFmekPIXyo9nMFeSzqeFLqS9ZT+/8cSBVzV9OXT6nL6ru7ElBU9
	CQD5/GV5Y4Qek+VRlA8wN7dqaw9JVJefejQJwIwW/PBF1dHwk3m+jpp00I5KdcmJ3y3WbBLFoeZWB
	mw5k0hV87vXWWWEIOJavMtk3ZjiKJQi5oR60DTDa7SAhgWnQoc0o49bBHKm4yBjnaQvnNan+PTZKC
	1KDhZi1jPOAYXFh64xAdnZ2aAeP6pYPPIgr+V3JOwtZav6SKxBPELaNwlvfiA9dOICtWUwnFAbtx6
	gFhQJJHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbehh-0000000FM2A-2DcC;
	Thu, 10 Dec 2026 14:01:01 +0000
Received: from esa3.hc1455-7.c3s2.iphmx.com ([207.54.90.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbehe-0000000FM16-05NP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:00:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796911258; x=1828447258;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Yhp9gcKChAN6sv9iEIbBxkIP10gDXHwSjQcZoadfmuI=;
  b=NC1BTjaTPUF0OVFkw57dt+iwXQuFxqSKGr6gkweGEWOwY2ZsXaHUf09+
   HColqDhzNMARgs/cy4x6hHtIXc+hq4iXZRj+BrPol5ouxsQtA1tyO5mt2
   Kdm8gzZwCC9rlq6gxDaxrGe9vio101Yfq3lbf91kHOVfbcky0C4NIOyAH
   fMX1nU3m/BiBGfFKi8yqR5dOEAXhQL5vHfp+JswvnaLkLzRsUaaOXlhZ8
   5cv4ma8BZXuE6UXV3WImKUWcFvKFZZErROujcBZZC+egHXNTQj7O/jNJX
   AnPQVmq777ibTCb4w+Nul15BO7L1Rj+pyKO8dPyK4ko26uZoELVw0LXh/
   Q==;
X-CSE-ConnectionGUID: p2A9DqMvTuyECJSXDMCIBg==
X-CSE-MsgGUID: q3Ot1twUT4SxFq1qQ8H09w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="264880770"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; 
   d="scan'208";a="264880770"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa3.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:00:55 +0900
Received: from az2nlsmgm3.fujitsu.com (unknown [10.150.26.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 5897F1000345
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:00:55 +0000 (UTC)
Received: from az2nlsmom4.fujitsu.com (unknown [10.150.26.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm3.fujitsu.com (Postfix) with ESMTPS id 1511F1802AF6
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:00:55 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
	by az2nlsmom4.fujitsu.com (Postfix) with SMTP id D7D7D2005D13;
	Thu, 10 Dec 2026 14:00:46 +0000 (UTC)
Date: Thu, 10 Dec 2026 23:00:45 +0900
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
Subject: Re: [PATCH v7 07/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
Message-ID: <axqwRv-Ahg7d5Xmo@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-8-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-8-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_060058_357609_98A2A26D 
X-CRM114-Status: UNSURE (   8.33  )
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
> The upper half of a Realm's IPA space aliases its lower, protected half.
> Restrict memslots to the lower half so a memslot cannot be created in
> the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to pKVM.
> Protected VMs, including Realms, continue to reject dirty logging and
> read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

