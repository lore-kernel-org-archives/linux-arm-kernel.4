Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C27A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OFr44n3E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAxSgVB0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=97qmU8e5hBy+4UqlzJAFdXidvQZSGo5ODvqgWRbYhR4=; b=OFr44n3EON1jF5
	LrgTRjg8mL5TbsKpizOzKlIey7qKEuSBBzb0bElBqDyWWb9hqt1/cPH2FqL1dgDes/NIGkw6+nSNG
	39PRY7uuX32wnZAbZTlUtlWEUbR86VprjkVssuA4dfnM3sJ0Uy+OiXuD0lew6EqpxxSARsPWB4k6b
	Xk1IkJBswLxk349AUAwBovleb7E6Z8gJ/nMRS9XwcoxVwaJ3HhhsdRejuN3zfvLr63F4NehNZ12V0
	0/ECVLU2llZ01vZxXwSBzDtmvyH4qQbKHjKQGEjhTf8cWuvriJKuljBYF3KonZkW3xSuplNtwICnQ
	vENfSOmGqsP+nKvLuETw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0M-00000005eMh-2D1E;
	Sun, 13 Dec 2026 20:17:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzq-00000005e89-15aE
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B1014609FE;
	Sun, 13 Dec 2026 20:16:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71391F01562;
	Sun, 13 Dec 2026 20:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192997;
	bh=97qmU8e5hBy+4UqlzJAFdXidvQZSGo5ODvqgWRbYhR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAxSgVB08KyRGZVgEfEZqF71dsPVbbbMdw284Tt08NnBxXv2NhbuKr03OTh3Qbpvc
	 SKZwi1WlzVopupnYhZD7zt7PMhyy7FIUgfF5RyGBGLPODKwVQLPJM3dyDmGvcb1cGB
	 UVAXhjhVxPLAxqfprGsWCDbZGOwCjA1s/pVZoTMNf/idOrySVPNZGOJ2zLG6kANh+8
	 zlZuJqEFbTcSxX/Y/jS6yF37hd0jB6vB+xiyLW0DPJCoHpT00+D+NdI+YsQ5KQVs5D
	 C0wjkioTvVwpLYl/8oGUaPwMHx+b+Og6V18A9rnY3BkoDImXbypepD9nYi9bCRKohr
	 es9plQm4NZNBA==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Ping Li <leeonion.muyu@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: boot: handle all compressed image formats on install
Date: Sun, 13 Dec 2026 20:15:38 +0000
Message-ID: <179717940225.1330944.3732323018532656639.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
References: <20261119041945.3624785-1-leeonion.muyu@gmail.com>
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

On Thu, 19 Nov 2026 12:19:45 +0800, Ping Li wrote:
> "make install" installs the kernel as vmlinuz-<version> or
> vmlinux-<version> depending on whether the image is compressed,
> but install.sh only recognizes Image.gz and vmlinuz.efi as
> compressed.  Any other compressed image that can be built and
> selected via KBUILD_IMAGE, e.g.:
> 
>   make KBUILD_IMAGE=arch/arm64/boot/Image.lz4 install
> 
> [...]

Applied to arm64 (for-next/boot), thanks!

[1/1] arm64: boot: handle all compressed image formats on install
      https://git.kernel.org/arm64/c/8aea7ef6d6d6

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

