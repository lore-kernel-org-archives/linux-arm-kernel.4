Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D73F606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fWfLyY9j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDCMCN+Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UYLQWlU8B4XIkYEDMU6Dkj96Zml9aBn/frxf8A8mOW4=; b=fWfLyY9jCphh/jPEs6Cj3CWJf5
	COdA9mzEmhQl0Nyp4Xmezqa48WWiPF+vX497ZyImErotn9V02JS66EJw6z30vCagzleA/c4OWhBwl
	vC59Mg5X3Y2XItTxngFsoxdzs7tlVgjWPCSma5iqwGC04bMc2+BLwwDq1fLBuV0IYSWOfYA4YXqin
	0KcdkXWrRmTVuU45O6F+nnF3K6cpRftWfkuApNIR0lJk2kflwa40/Q9xHLFu3hrwyxnKx5+ddMtH3
	PL41g+7YbTK+fU8Cc3gyJX0WvH7OjfKN4SYjBCPUCvtfSFJz4LfRMbg7EhWSQNTKWdcn2jmFutZ01
	0e5Sw1XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzY-00000005dre-0Vzn;
	Sun, 13 Dec 2026 20:16:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzS-00000005dpb-1AIx
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B95806021D;
	Sun, 13 Dec 2026 20:16:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36161F00936;
	Sun, 13 Dec 2026 20:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192973;
	bh=UYLQWlU8B4XIkYEDMU6Dkj96Zml9aBn/frxf8A8mOW4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MDCMCN+Qzou9UCRkGkg+yYRdg2EBgzsaRX/VE99/3dwjfgjmb4i5zHQvVW3DRgDam
	 xlYg4iPOElEh/cnLWws0GhBLTivMW/BjR7xZ+5cUxr8wD8X40+CjdqmBpezsYsSIR0
	 /QCKSN4cN2SyDS6JnJ5uj7ZULWs1EP3W0IxYL96w/urvXi5buQ25/rXPZE4R3sXd8a
	 NoQRuljVmb/MeJM17x0s+ylEjj9GTbI9UQWn1/6GsHhPojxFUS++h5t1mybexxnOSy
	 4peztLfDoeRbT6BJSrbJhG10/y2wW8jhJf1dl0Bo+BPgE+ekwMWWA+X5F7O1ANi/kI
	 I9KU8oC/dRB+A==
Date: Sun, 13 Dec 2026 20:16:08 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Brown <broonie@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] selftests/arm64: GCS must survive io_uring SQPOLL
 worker exit
Message-ID: <ax79COjyauYh-aWI@willie-the-truck>
References: <179330742036.2531571.12603232226357262067.b4-ty@b4>
 <20261030170046.439736-1-ivanrwcm25@gmail.com>
 <20261030170046.439736-2-ivanrwcm25@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261030170046.439736-2-ivanrwcm25@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 30, 2026 at 02:00:46PM -0300, Iván Ezequiel Rodriguez wrote:
> SQPOLL threads are create_io_thread() workers (args->fn + CLONE_VM).
> They inherit GCS tracking via arch_dup_task_struct(); without
> gcs_reset_thread() their exit runs gcs_free() on the parent's stack.
> 
> Create a SQPOLL ring, wait for iou-sqp-* to appear and leave
> /proc/self/task (close only queues async teardown), then check the
> parent ss VMA count is unchanged. QEMU: pass with the reset, SIGSEGV
> without it.
> 
> Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
> ---
>  tools/testing/selftests/arm64/gcs/Makefile    |   2 +-
>  .../selftests/arm64/gcs/gcs-uring-worker.c    | 254 ++++++++++++++++++
>  2 files changed, 255 insertions(+), 1 deletion(-)
>  create mode 100644 tools/testing/selftests/arm64/gcs/gcs-uring-worker.c


I couldn't persuade b4 to extract this from the thread, but I've picked
it up in the arm64 tree.

Thanks,

Will

