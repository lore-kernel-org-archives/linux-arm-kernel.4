Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3F5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MPCHWGgU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q/Mxk+tc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KeXnqDPG5xJr3oM3GuaLkQ5AYgWr9+qydXklOZHCwrY=; b=MPCHWGgUlX755e
	qcz414EKsOSQ7tC4PWoueFCrwcivBVUWPewg9mClco4HbWhUA0JnwdnYjXBqf+PLpojsuO6zRutzR
	XjeofTpb9rCtn9911S++RCXI/SkzbcMND9g7dsttbTupBtcyt5w7SVq6dlvyp65NqzBkOxsTqjcAu
	61zV27LVoOcA5v885hlHO4uqAcRHkUbRDTb283Y9rFiq8by+//4aEYdoIu7wj1uQ8AOSWO5+5xFjx
	FyMWLMQBUfUYskpv3ZNNg1LCm4is/Oy5xW2R5opNSZtJorP78LQnrfBWmnfKqfRbf3WPhkgLr+q3V
	TDn2mBic8DN5UM8x+/Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmq3-0000000C54E-2XMX;
	Wed, 02 Dec 2026 16:05:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmq1-0000000C53V-0COP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 16:05:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 82BCA1570;
	Wed,  2 Dec 2026 08:05:39 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5FF283F86F;
	Wed,  2 Dec 2026 08:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796227542; bh=V+NDSZOnE3dGfJ6LM7Rosb2C2Eer9zHkas3WtNIkHT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Q/Mxk+tcGW3lLHSD7zIuoIqkZEysBRoU6BJ46DD+7vzRn0O4fl/sW00oKzmMK+9DP
	 sh/7+eyZ2wvHeBI74QVE1qzdIilr7I2iz0rFuYruLmVlh2avQXwVlgljCP2ayp3UTB
	 YG1iNm6IKCDF7tweEuXupQkMJHtetLScSTdF8C0U=
From: Leonardo Bras <leo.bras@arm.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Leonardo Bras <leo.bras@arm.com>,
	ljs@kernel.org,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Wed,  2 Dec 2026 16:05:33 +0000
Message-ID: <axBBzcEmztdE5ZHD@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155915.2539852-1-usama.arif@linux.dev>
References: <aw8PvUkTjrYv5dlq@LeoBrasDK> <20261202155915.2539852-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_080545_162303_F4017254 
X-CRM114-Status: GOOD (  31.29  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 07:59:06AM -0800, Usama Arif wrote:
> On Tue,  1 Dec 2026 18:19:42 +0000 Leonardo Bras <leo.bras@arm.com> wrote:
> 
> > On Tue, Dec 01, 2026 at 12:46:22PM +0000, Leonardo Bras wrote:
> > > On Mon, Nov 30, 2026 at 08:05:32PM +0000, Usama Arif wrote:
> > [...]
> > > > >> I tried your MULTIPLIER * min_pages version under QEMU with
> > > > >> kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
> > > > >> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
> > > > >> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
> > > > >> fails with EIO.
> > > > > 
> > > > > Out of curiosity, is it fully KVM, or are you using QEMU to emulate a 
> > > > > 4k-pagesize host?
> > > > 
> > > > 
> > > > QEMU emulates the host. I don't have hardware with FEAT_NV2, so L0 is a
> > > > 4K kernel booted with kvm-arm.mode=nested in qemu-system-aarch64 with
> > > > TCG (-cpu max, virtualization=on). Only the NV tests ran that way,
> > > > the numbers above are from the Grace host.
> > > > 
> > > 
> > > Ah, I see your point.
> > > The issue is that QEMU TCG is not really great for gathering performance 
> > > numbers :(
> > > 
> > > I can try running the tests for you in a NV2-enabled machine, if that's ok 
> > > :)
> > > 
> > 
> > Humm, but again, why do you need NV2? That path is tested on both 
> > user_mem_abort and gmem_abort, it could easily be tested by replacing the 
> > host kernel.
> > 
> > Do you have any limitation replacing the host kernel?
> > 
> 
> (Replying here instead of the previous email for this part of the thread.)
> 
> Ah no limitation, and all the numbers are from a patched host kernel on
> the Grace host. Only the NV tests ran under TCG, and they only check
> for warnings. None of the performance numbers are from TCG.
> 
> It's the same code, but only with NV does the vCPU's memcache also
> feed shadow stage-2s, which can be deeper than the VM's own stage-2.
> That's why a multiple of the VM's kvm_mmu_cache_min_pages() hits the
> WARN_ON_ONCE() with NV. IMO performance numbers are needed
> from NV for this, but if they are, could you help as I dont have
> hardware for it.
> 

Ah, I get it now.
I think as long as your non-NV perf numbers are from real HW, it should 
be fine. But sure, I can test it if it's relevant to anyone.

Thanks!
Leo

