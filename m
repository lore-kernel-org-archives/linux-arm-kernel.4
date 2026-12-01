Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CD7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SJb/EJ71;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b1l/yQyO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YUGNSpaToxmG7JxneDJqyF+6nSDpUJmVQUgu8KIkLKw=; b=SJb/EJ71Xd/kju
	sPA0DGNQKN4MA3W6OJfMDvU7Ul6J6QJrpdEnLtlmcDStrEOHplINTHEx99xHNFgOGFM9xeHQ13Zy+
	++Dw+SyqR2n75FNU1N4eA3XnMP4J1q8QpMr5cqJjsIA99kaIuQhDHXSdJIdjCEFn3xJwVaISijFLp
	xHvhO9Z47PPGJFgISFQ9SYRy6x5sLID6tehIlvFPeN4tyO0d4nDrDRW5N7fFyQYnHnMYmjgozFNWk
	AGT15JCT7hEueZIfzcj3AU3hPTab/FDfi9izbOOopSSQ37qIXq+xO7IhvaWjmFQmmtaikUGJ7HqRV
	w5wPwGOwmAd+VS9dBjKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR4p-00000008n3O-2PVC;
	Tue, 01 Dec 2026 16:51:35 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR4m-00000008n31-3xz2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:51:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D26B81575;
	Tue,  1 Dec 2026 08:51:28 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D66AB3F86F;
	Tue,  1 Dec 2026 08:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143891; bh=ikBoQ5Hf9wV9VX1TF4pog+mWUVALgRWs9B2P672hF1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b1l/yQyOZ5ZbO3W1mqxz9yFLaVvD0FdVaiGbb/T6vmFa9ymgQuhg6wzweDhb9CYvy
	 j2quqzPRXvBuYRQY7r7qdXZZf08uWoCUDC6JRG9CliGlRjlIqH8fVmg9zLi9mJQwuo
	 TkWjDnpW8wZN3VGyL/GB7mgytbQNseUweqkNh+fk=
From: Catalin Marinas <catalin.marinas@arm.com>
To: linux-arm-kernel@lists.infradead.org,
	Ard Biesheuvel <ardb+git@google.com>
Cc: Will Deacon <will@kernel.org>,
	llvm@lists.linux.dev,
	arnd@arndb.de,
	Ard Biesheuvel <ardb@kernel.org>,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Date: Tue,  1 Dec 2026 16:50:59 +0000
Message-ID: <179614385961.936264.16074101679072687988.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130175121.1358891-2-ardb+git@google.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_085133_149383_1958E0EF 
X-CRM114-Status: UNSURE (   8.30  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 18:51:22 +0100, Ard Biesheuvel wrote:
> LLD occasionally errors out with a mysterious 'assignment to symbol foo
> does not converge', usually with a 16k page size kernel config.
> 
> This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
> macro using a preliminary value for _end that is below KIMAGE_VADDR,
> resulting in the difference to become negative. Subsequent passes
> usually recover from this, but not always, hence the config-dependent
> error.
> 
> [...]

Applied to arm64 (for-next/fixes), thanks!

[1/1] arm64: Fix transient negative image size observed by the linker
      https://git.kernel.org/arm64/c/caf9636865a8

