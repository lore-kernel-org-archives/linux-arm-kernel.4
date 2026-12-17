Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74F9606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jVEsiBMz;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=H1djetet
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OY1MSlLoU1h/dDLJJlCEf8sFdu02E1kqWI8ooSrJ3g4=; b=jVEsiBMz+2L6C93u7W2LYZjCh/
	S03Bg2ghgn4bAPadxUk++GEN0ERnm0fxCnAzkSFlhWZxMoowD0eLrpd2K6F1gDjKeJ8kU+Tgf89sL
	Tmag/hEY08XXI+XBOm0yNoh4SpaOSlmQ076fHAVdtKxvHXUfy56zX1vw3q7pWl5KNXR1nUfkvHQQs
	y6oRBb9yUIpKrEq6vR/JdPeNGHi2rqSsiVyVDA8X00fgQfVN6Q5ZKNDHKvfT3CGZZHwriRMECmN+D
	nJpmnxNQ0aSH6pX1Fcad0lhnmSsjL15lkpAEpVoeih/nKwOo9eoKO2xBrUKopyzbTjUJGCpezRVeR
	OD1LBA/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDF5-0000000HBgQ-43Zt;
	Thu, 17 Dec 2026 15:18:03 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDF3-0000000HBei-3FfM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:18:02 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8FE6A143D;
	Thu, 17 Dec 2026 07:17:54 -0800 (PST)
Received: from e142392.arm.com (e142392.arm.com [10.2.213.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DD33B3F632;
	Thu, 17 Dec 2026 07:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797520677; bh=wdIki6mo3P0omd0M2evEEmVYTkTpyIrvrYj3vlM04v0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=H1djetetk6LXVlubVQnD9ThKyoRjTRpX8dMkBHGreGSwnms1wmIydhBuqYjMT4RHm
	 OrpmUuItQH0LERNWDha9XqGnyaaLPyhIym1MC21tKlrX+Y/Ea6pyoBJIcsvuAnJRXA
	 3qVDKZUw8esfSfMa9UBIwF7xmiUCiuyYthFHuQQs=
Date: Thu, 17 Dec 2026 15:17:48 +0000
From: Kristina =?utf-8?Q?Mart=C5=A1enko?= <kristina.martsenko@arm.com>
To: Jinqian Yang <yangjinqian1@huawei.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, linux-doc@vger.kernel.org, maz@kernel.org, oupton@kernel.org, 
	yuzenghui@huawei.com, wangzhou1@hisilicon.com, zhengtian10@huawei.com, 
	linuxarm@huawei.com, pbonzini@redhat.com, fuad.tabba@linux.dev, joey.gouly@arm.com, 
	seiden@linux.ibm.com, prime.zeng@hisilicon.com
Subject: Re: [RFC 0/6] KVM: arm64: Add support for virt TLBID
Message-ID: <3el7wkjf4augutvbitrkrei64zu5sgfux6kj74jxriiztrjpg4@b3ttb3svm7t2>
References: <20261030065617.4090073-1-yangjinqian1@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261030065617.4090073-1-yangjinqian1@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_071801_849689_86A32A12 
X-CRM114-Status: GOOD (  11.04  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinqian,

I had a look through the series and had a few high-level questions.

On Fri, Oct 30, 2026 at 02:56:11PM +0800, Jinqian Yang wrote:
> This series adds virtual TLBID (vTLBID) support for KVM guests, built
> on top of Kristina's TLBID domains RFC [1]. It lets a guest use TLBI
> domains of its own, translated by KVM into physical domains via the
> VTLBIDn_EL2 registers, so guest TLBIs only reach the physical CPUs
> where the guest's vCPUs actually run.

Do you also plan to use TLBI domains for guest stage 2 invalidations
that KVM itself performs? For example in __kvm_tlb_flush_vmid_ipa().

> Known limitations:
> 
>  - VHE only: VTLBIDn_EL2 cannot be written from EL1, so vTLBID is
>    disabled on nVHE hosts.

Does this mean that vTLBID is also disabled on hVHE (and PKVM) hosts?
Would it be possible to write VTLBIDn_EL2 during guest entry/exit,
somewhere in __kvm_vcpu_run()?

Thanks,
Kristina


