Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52C2606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ptAgI/v6;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DANsEUUV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YQQxrr/NDH8dlh/ofokcN44lIfXzhsV5u74pW9G2lxc=; b=ptAgI/v6S03RsB
	VsWeBW5iEvYFbm0y/NWYFSZNwyTNbSooFDLu8Qq/vND3vh0nE6/qkSWX40slsD5zm31X4WHRqcf6z
	sWuuQbl4JtGo93iC7dqCY07FS5x2AVYpoiDU8aGszD0EBcTb6jClIMicFsNHBm855m1Ph6AOKoaKl
	RNpbvPUIDdqIG0oDUGhGAeFlOVE6eFPXbUVyzvKBfRdV+qeHj0BgGTNT3WhvmpELPcta3AyG/eNAW
	VCG5j3GREOfL8sQVQ/I+z0aCOsN/Ir/ZWaVIY/TFiW3HBuaai2wxGQINniUOl+jKBR0JzKTgYWEyd
	3VQTzDh77/bTyZJo5xaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9o-00000005s9V-07Hw;
	Mon, 07 Dec 2026 13:53:32 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9k-00000005s4a-2pod
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:53:30 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 92737143D;
	Mon,  7 Dec 2026 05:53:22 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 027CF3F632;
	Mon,  7 Dec 2026 05:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796651605; bh=FFocBWM5knWvPWSZFmnPdmkpQngAJhpDqqMSIb/nkSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DANsEUUVmBnYMSOEMj1STKR7NOxvXxQlDRwspRIOdnTEk+9le3XpcOLzy5+qynV5D
	 fGOhjY0gUXShLz3i3JFVOcbc+1igeYYn9QtGXPpLccSqytxEsCstmoChCAvRbGhAQO
	 B4PEe0BUE58+8zYSxvXn58MRteQw/RReE8u48S1E=
From: Leonardo Bras <leo.bras@arm.com>
To: Tian Zheng <zhengtian10@huawei.com>
Cc: Leonardo Bras <leo.bras@arm.com>,
	maz@kernel.org,
	oupton@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	corbet@lwn.net,
	pbonzini@redhat.com,
	yuzenghui@huawei.com,
	wangzhou1@hisilicon.com,
	yangjinqian1@huawei.com,
	caijian11@h-partners.com,
	liuyonglong@huawei.com,
	tangchengchang@huawei.com,
	yezhenyu2@huawei.com,
	yubihong@huawei.com,
	linuxarm@huawei.com,
	joey.gouly@arm.com,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	fuad.tabba@linux.dev,
	mark.rutland@arm.com,
	seanjc@google.com,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH v5 13/15] KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
Date: Mon,  7 Dec 2026 13:53:15 +0000
Message-ID: <axa6Sz9OvlUTQ10m@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3020e83d-0abb-4138-9d22-41e0a326151b@huawei.com>
References: <20260929103655.85107-1-zhengtian10@huawei.com> <20260929103655.85107-14-zhengtian10@huawei.com> <auioRICO9Frhk-zT@LeoBrasDK> <5a096cca-713a-4449-83dc-c763dc06c085@huawei.com> <au30PSHX_UBIIx_Y@LeoBrasDK> <0a0952f9-30b3-4799-b3fc-fb871a7f40d8@huawei.com> <axGay9W103SJXo7S@LeoBrasDK> <ca41596c-5784-4321-8673-748b83a0204e@huawei.com> <axKzq_4xl-lky4Hc@LeoBrasDK> <3020e83d-0abb-4138-9d22-41e0a326151b@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_055329_055536_7438B33F 
X-CRM114-Status: GOOD (  13.35  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:58:07AM +0800, Tian Zheng wrote:
[...]
> > > > (If the race is about actually freeing the buffer (not draining), we could
> > > > do that in the RELOAD_STAGE2, but I don't think it's needed.)
> > 
> > What I meant by the above is a 4th option, in which we can free the buffers
> > when processing the RELOAD_STAGE2 request, such as:
> > 
> > Reload stage2. If HDBSS was enabled for this vcpu and now is disabled, we
> > free the buffer (and zero the buffer variable). Since every vcpu will be
> > freeing it's own buffer, we don't need locks, as none will be
> > using/draining the buffer when dealing with a request.
> > 
> > Thoughts?
> > 
> > Thanks!
> > Leo
> 
> Good idea, thanks. Freeing the buffer in the RELOAD_STAGE2 handler
> avoids the race and needs no lock. I'll implement this in the next
> version.
> 
> Thanks!
> Tian
> 

Awesome, thanks!
Leo

