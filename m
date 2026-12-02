Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FDF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UiTygGxJ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bYDp2hRm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oIgxacwAGmtWTYCR9qxVcJEMJzcgdvkT+1PEdBZSKaM=; b=UiTygGxJ7Oq5SN
	X2F3bguFJwWlYfUgfA6lb2fuCIdCgHGYnL/k3nb9IQ2t+836anrYPdI7tBGrdSw0gsK88BoOIJxhr
	3UnOcO+uQk3V2j84aN7DW+ef45Q28jpW9ulUSdjd8Ac24LkmWlvcDDEJRpjalL2+pkQPBobc+ErwM
	LB5UC4Lnzomm6VZ4HtElhgMWSLzaeeZ50DTPvsLZWmwVK7ZKtJ8SwTfaHWOdVgBmQlb7BkbPcoJ6r
	z1dFAYHu9l7Kv94kEWtjetQsWIAsbaotvnmZjqDHYbzVPVKPOZUppst7QtzLYa/OI13tc1pa6lGd4
	Oh63THJAXC77HoDPHocg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmjx-0000000C4DL-2v5Y;
	Wed, 02 Dec 2026 15:59:29 +0000
Received: from out-84.mta1.migadu.com ([95.215.58.84] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmju-0000000C4CE-2IcZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:59:28 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=80T1LCzR+368Evq5YDbRZzkgPYo+JwYzZyhqN/OzyEg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796227164; v=1; x=1796831964;
 b=bYDp2hRm7wcKJk1BIuH+JIT/qt4yxTx96Wilek+Jn4M9YbbDZ4jdUCcKq0klpzmHM8KjpSTn
 lhtrS7clGDalNKhYlf2jNkSOCret3h+kKH7EEyG80Vx2XOroehFIENYHapMW9sWt3G4KZObmst6
 UcTYlGvB+nuCVMjpaZmJFe6o=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id beed2d20b870ac93;
	Wed, 02 Dec 2026 15:59:24 +0000
X-Mizu-Trace-ID: beed2d20b870ac93
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Leonardo Bras <leo.bras@arm.com>
Cc: Usama Arif <usama.arif@linux.dev>,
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
Date: Wed,  2 Dec 2026 07:59:06 -0800
Message-ID: <20261202155915.2539852-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <aw8PvUkTjrYv5dlq@LeoBrasDK>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_075926_735563_9D53DC0C 
X-CRM114-Status: GOOD (  24.85  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  1 Dec 2026 18:19:42 +0000 Leonardo Bras <leo.bras@arm.com> wrote:

> On Tue, Dec 01, 2026 at 12:46:22PM +0000, Leonardo Bras wrote:
> > On Mon, Nov 30, 2026 at 08:05:32PM +0000, Usama Arif wrote:
> [...]
> > > >> I tried your MULTIPLIER * min_pages version under QEMU with
> > > >> kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
> > > >> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
> > > >> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
> > > >> fails with EIO.
> > > > 
> > > > Out of curiosity, is it fully KVM, or are you using QEMU to emulate a 
> > > > 4k-pagesize host?
> > > 
> > > 
> > > QEMU emulates the host. I don't have hardware with FEAT_NV2, so L0 is a
> > > 4K kernel booted with kvm-arm.mode=nested in qemu-system-aarch64 with
> > > TCG (-cpu max, virtualization=on). Only the NV tests ran that way,
> > > the numbers above are from the Grace host.
> > > 
> > 
> > Ah, I see your point.
> > The issue is that QEMU TCG is not really great for gathering performance 
> > numbers :(
> > 
> > I can try running the tests for you in a NV2-enabled machine, if that's ok 
> > :)
> > 
> 
> Humm, but again, why do you need NV2? That path is tested on both 
> user_mem_abort and gmem_abort, it could easily be tested by replacing the 
> host kernel.
> 
> Do you have any limitation replacing the host kernel?
> 

(Replying here instead of the previous email for this part of the thread.)

Ah no limitation, and all the numbers are from a patched host kernel on
the Grace host. Only the NV tests ran under TCG, and they only check
for warnings. None of the performance numbers are from TCG.

It's the same code, but only with NV does the vCPU's memcache also
feed shadow stage-2s, which can be deeper than the VM's own stage-2.
That's why a multiple of the VM's kvm_mmu_cache_min_pages() hits the
WARN_ON_ONCE() with NV. IMO performance numbers are needed
from NV for this, but if they are, could you help as I dont have
hardware for it.

Thanks!
Usama

> Thanks!
> Leo
> 

