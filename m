Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12022606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 01:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pr6W9gPm;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=t3W2ahGR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yaJgBrpUrLI1QAHwcmrMo6nwJx7kNpmjOkxorGVm0EQ=; b=Pr6W9gPmZ3MAYIJ+7H4waTcLNu
	VjKIQ7i/RL9V7Zi2SLprgmphYwlVNoxC2f4uqLn9yzLMPnFNHcBcJI6zjJXBCEgPj9XL1xuMdYzC8
	WewE/o6zC2e1gEmyDNWTlntGHy5uzw3iJNCM9lpxz6s8R6lBTS5zMGVVNg/EBUJ3GscHxxDOf9xlc
	eknAT4GobrudmHaNTkDI9y3yV8KtF3c/9Iul50WrKIrqwSvbQOElRrT0vt9kExuysPn5EEUHGzZFA
	XjbJotwFfUehV7iauRc6h9E4YXqKnOwuTM1f6ZqVNoXliHxvnHmnKO3Ar23i5mRSCpyNQ4sT2gGuz
	C6/h2k5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcujd-00000005wfH-2ZJh;
	Mon, 14 Dec 2026 01:20:13 +0000
Received: from esa6.hc1455-7.c3s2.iphmx.com ([68.232.139.139])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcuja-00000005weq-45L6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 01:20:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797211211; x=1828747211;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kDDs/V4gwwkQ4PEf1CQ6+Lsvme4z2i1BZsEUmb8Yhxk=;
  b=t3W2ahGRXybMboh1KwnZTmvexA8ab5FYC+u8enszx+9MPparP1PO5xkl
   Em9SPyGOX1l3d4PxuCfW9gbAP8jfBhkrLrkUw5vx8SyUbiX/qozS595gF
   /ekMBgz42d/5yLcqRKYmeo9ySnCdMfC2LkevY/heI2HchELDp7Ef9AAWW
   dVx6flxkQOmdrtWPHJ5wbpdqyUKRVgoqglyGEjOM67EygtP6Ng9aJLQTM
   Wz2RQCQZXXlsZ6lrr6zdmo6wAXZPiiclXFtkuotYmOHthS3JutDmpOHVR
   DxwQM0o6p6hAIHlHqr8WhXvBZYQNaGW/6dfmRk3+YnEPI9omisnRKL2Ux
   Q==;
X-CSE-ConnectionGUID: lKBTSMppQ0mCXLiGPIUeaQ==
X-CSE-MsgGUID: cTkG5oAHSa+qYIPWNVw8tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="269454546"
X-IronPort-AV: E=Sophos;i="6.29,98,1794841200"; 
   d="scan'208";a="269454546"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa6.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:20:08 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 41C1CC01B28
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:20:08 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id ED23A140039D
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:20:07 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.5.68])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id 3E8D840432F;
	Mon, 14 Dec 2026 01:20:00 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:20:00 +0900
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
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v7 09/11] KVM: arm64: Select protected VM behaviour by VM
 flavour
Message-ID: <ax9EKn4DaFH1Rh_u@FCCLS0092175.localdomain>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-10-steven.price@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210110722.31693-10-steven.price@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_172011_318086_36662F63 
X-CRM114-Status: GOOD (  11.66  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10 11:07, Steven Price wrote:
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
> 
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> 
> ---
> Changes since v5:
> - New patch: select the fault lock, cache, pre-fault policy and
>   stage-2 debugfs visibility by VM flavour.
> ---
>  arch/arm64/include/asm/kvm_host.h | 4 ++--
>  arch/arm64/include/asm/kvm_mmu.h  | 4 ++--
>  arch/arm64/kvm/mmu.c              | 4 ++--
>  arch/arm64/kvm/ptdump.c           | 4 ++--
>  4 files changed, 8 insertions(+), 8 deletions(-)

