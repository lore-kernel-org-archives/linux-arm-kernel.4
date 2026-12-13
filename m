Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE48C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Id1VZ9y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bV4iYeBQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8dn/phL2VpDQP1kMusdvPItEragC0Z+MXshxupqLkWQ=; b=3Id1VZ9yjF+4Jj
	6ERQV3f0+GGENtzNMV20cIAEORKVuFU1BYqUJdFsvkDhe6yktW5OuF8+QRrG6GJOBH4EwMZq9TF6p
	WQk3uTpA5SJCGBcgZlemzbcp+ZdRREIBGBE+xFQwwqUi6zASVTgBxtK2C+GiOIohyZ5Ri8+WwySW8
	E+wj0DUucdhhqN6KfZH47mwXvFAh1pJ1IKRFFPF/cZGyjUudvX4N3CC9CWRg7ykdVVu8xc0qprsbX
	Czl8DIg/N6Tl2upQoYRyFdTZKan8haM5qb3pmznw0+cmxW3w5EwH9H/YYpODTk2QzanqwtkQkdr/0
	mkm4V8jdiHfMAnbd+9lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq4H-00000005gvS-2KVi;
	Sun, 13 Dec 2026 20:21:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0M-00000005eLs-1uY8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 358D444E80;
	Sun, 13 Dec 2026 20:17:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7092C1F01569;
	Sun, 13 Dec 2026 20:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193030;
	bh=8dn/phL2VpDQP1kMusdvPItEragC0Z+MXshxupqLkWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bV4iYeBQiFuT6lFfeCbD3/kH80RLwGcRXL09yGB86nNrU2Nw+BMZ6Vs3oGnBkULDM
	 rPWxhsijZxHCB0q6c3Au/T3lMKV0oCsk41tx4b90ZqO14Na9CBSfFkwfxOAQPqd/W+
	 MXPCXmCyHaa7ycMgqMeUNa5wtyX1GbFrOHWt9W71trWC/mYljq7eUNAF34aYcqeUij
	 gViz1yYNz20FsD/QUDowsfnBXG7YPuQ+zcZUdK4wOI7tuhf54Plq4/5dBhUkgN9vw3
	 aUMTFrbg+dxFiQjL2pgtAElgC0xBLtWZ0eoN03vYplYloLQVXyw1fotpyyR0VtyRKG
	 VGW3fAFdJMzxQ==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	Vincent Donnefort <vdonnefort@google.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	fuad.tabba@linux.dev
Subject: Re: [PATCH v2 0/5] drivers/virt: pkvm: Protected VMs with PAGE_SIZE smaller than the hypervisor granule
Date: Sun, 13 Dec 2026 20:15:51 +0000
Message-ID: <179717196380.1160185.17177420984580972967.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124164446.2371939-1-vdonnefort@google.com>
References: <20261124164446.2371939-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 16:44:41 +0000, Vincent Donnefort wrote:
> This series allows a protected VM to boot with a hypervisor whose
> protection granule is larger than the guest's PAGE_SIZE (e.g. a 4K guest
> on a 16K host).
> 
> This is best-effort: non-granule-aligned sharing requests are rejected.
> In practice this works because only the swiotlb is shared with the host,
> which is allocated early and large enough to be aligned with the
> granule.
> 
> [...]

Applied to arm64 (for-next/coco), thanks!

[1/5] drivers/virt: pkvm: Make pkvm_init_hyp_services() __init
      https://git.kernel.org/arm64/c/2b21a4a710d3
[2/5] drivers/virt: pkvm: Make pkvm_granule __ro_after_init
      https://git.kernel.org/arm64/c/d4c2e1fa9bb7
[3/5] drivers/virt: pkvm: Handle a granule larger than PAGE_SIZE for MEM_SHARE
      https://git.kernel.org/arm64/c/25d3a21c1a80
[4/5] drivers/virt: pkvm: Handle a granule larger than PAGE_SIZE for MMIO_GUARD
      https://git.kernel.org/arm64/c/3a2c1266704c
[5/5] drivers/virt: pkvm: Allow granule larger than PAGE_SIZE
      https://git.kernel.org/arm64/c/e89c5380e5db

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

