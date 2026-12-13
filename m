Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0FE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 16:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uK6CADnF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3ffQIZP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mZYXaARxCU55EMKzGzlxhfH0gT9SBtg8U0ZInMOzRRI=; b=uK6CADnFuXopFA7fYUolH0DbxO
	WpYFx5SNawsPdX/WhGuxzAqN4C3H9CjaVTfjS4YAZxWfv+BGunKHb7XEOKPNDdfZkxbz+ahdiSLbb
	6Sq9GftRdbONMWYiqZhjpbR2toxUmCze9PxbPCPKw5xdLX0eEGLT+wOYkbPqi0rpbmiIU8FfMesnk
	8C9n0wGXHg99+Sw6yljcpPgI76AdKJNAdWzG3UXfLMY6+HmcMG5EReaSDlt/IJNp+99kW7pmwqyzH
	MI8e5+tAZbc8Ki4OsZkCMki9PJi7RJcbNzpQt1zryGv6ZnBqpjgk9jLmvUcDgUllKot5I6Eld8gYV
	Cf8DYIww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmsz-00000005OzK-0fG9;
	Sun, 13 Dec 2026 16:57:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmsx-00000005OzD-29cI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 16:57:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 496AD411BD;
	Sun, 13 Dec 2026 16:57:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 118301F00936;
	Sun, 13 Dec 2026 16:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181039;
	bh=mZYXaARxCU55EMKzGzlxhfH0gT9SBtg8U0ZInMOzRRI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z3ffQIZP4SPouMnrLZM1ULDLXRLY3hbJl96Bt1IZKUdIK6gDeAamz4hoAZKCW3FfF
	 1k4QCiZrtrpvUiUl8C1dCa44KxfSQ6j8jQUx/yzUDVa5sRsJpCHHWrhqtQbk4I9ttZ
	 6lRYeU6kqd6pAUn0fZXxtn8fd3nBqhTIIwYf8tdbwbHzNPJVqiNMqnm6WTykoBUzSx
	 sPgfaIsf7o5co2xs1dsvSFn9I4/Fo7QcOIrh8ZCTKzt6KT+SEFvYxMJiAGCBUdOkVu
	 PS4IRmd32jgF7Qn7Nsip8A27Jpe0hfZTQkcL9qgNWCCAVlPfIRv/+dTgCMwy/jpDvk
	 9Y2XlWF1pUTVA==
Date: Sun, 13 Dec 2026 16:57:14 +0000
From: Will Deacon <will@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	oe-kbuild-all@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Mark Brown <broonie@kernel.org>
Subject: Re: [arm64:for-next/selftests 11/13]
 usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list
 before '__DECLARE_FLEX_ARRAY'
Message-ID: <ax7OavhJHYRLnq82@willie-the-truck>
References: <20261213164226.arke3T0x-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213164226.arke3T0x-lkp@intel.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 04:43:44PM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-next/selftests
> head:   8883e24372eccbdea6487b0737f3d4e4ee7800e0
> commit: e2c22fcab26af2070c95f7ae2899b47b052c4c54 [11/13] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
> config: arm64-allnoconfig-bpf (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/config)
> compiler: aarch64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213164226.arke3T0x-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213164226.arke3T0x-lkp@intel.com/
> 
> Note: the arm64/for-next/selftests HEAD 8883e24372eccbdea6487b0737f3d4e4ee7800e0 builds fine.
>       It only hurts bisectability.

I really can't see how the two patches stacked on top of this would fix
the build error:

8883e24372ec kselftest/arm64: Add test for atomic futex uaccess with POE
16d28465c36a selftests: breakpoints: Ignore breakpoint_test_arm64

Iván, Mark, please can you take a look?

Will

> All errors (new ones prefixed by >>):
> 
>    In file included from gcs-uring-worker.c:20:
> >> usr/include/linux/io_uring.h:865:9: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
>      865 |         __DECLARE_FLEX_ARRAY(struct io_uring_restriction, restrictions);
>          |         ^~~~~~~~~~~~~~~~~~~~
>    usr/include/linux/io_uring.h:906:17: error: expected specifier-qualifier-list before '__DECLARE_FLEX_ARRAY'
>      906 |                 __DECLARE_FLEX_ARRAY(struct io_uring_buf, bufs);
>          |                 ^~~~~~~~~~~~~~~~~~~~
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki

