Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB46606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H83DQ1ST;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YniW2prZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xyJwE8SmWYoKMgyxS6iYoDPZD6cIg5J5Vpy/CBei+bA=; b=H83DQ1STJxQ+yI
	jHGqcrD9LCV+GaDpU26F6QlnsnAkeFQmSOZNCa4XJLUKyH+BDk4C/p7Zt4b4PAlRpT2UEQHSwdZfk
	Z/DCIT/zlLSnnv84jZhuVKFkE+luD7Hbi4AC0ga225uBtfO57TbRYi3I+WdK/HAP55ktwNfkF7xtA
	XqFlJBzQEbiKCV3aB3xXuI/6ny9awW8xzc4xYqzRywNlbCEVprImKuYmQ4whggTWvo6jI3EJq1B8k
	2gB/STORP/Lccy1eUikRLpGZRpJP/ysIqKC5L1/+6e2DjYyEzn9k/KQ4zwWO+uXhg4Pm33/BXug9U
	LjnRxJ9jwyOE8x6hZVCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0T-00000005eb8-1Y4q;
	Sun, 13 Dec 2026 20:17:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0I-00000005eIm-3OQ3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4194E60D8E;
	Sun, 13 Dec 2026 20:17:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B371F00936;
	Sun, 13 Dec 2026 20:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193026;
	bh=xyJwE8SmWYoKMgyxS6iYoDPZD6cIg5J5Vpy/CBei+bA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YniW2prZojv70UKBFFJAT8rtFaMYz/O360SNhGiCUxkc0qkMwWmo02xrKuyz+EflY
	 bDf6pku09F3dK88ZgnjgmgF6476ku/TZpvU68I5F/VgtHby8ggnTubFQZMyYekvnZc
	 lQOok+2F2taGR0y6iG7fVtfe268fpGlNRu8JZyQaFWCEyZtnZITtlZylTQkpX4Rn7Z
	 eJRAexnjCDErw0xDYxOaLrOH6vo4/DbIXVI4OiY7CegBLmdo3TYxk8mmb5f0NdP9TM
	 M9voul3KkzGEGYWvnMD7OpjJHGTNxvdKV8Pj2GOltfeoySLu0RlmuzLm/QFZtPcLa6
	 VbjT3GrWo5y7Q==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	James Clark <james.clark@linaro.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] arm64: perf: Drop the example the userspace counter section points at
Date: Sun, 13 Dec 2026 20:15:49 +0000
Message-ID: <179717210341.1162557.13528579365801891116.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125100357.1937729-1-takano32@gmail.com>
References: <20261111034432.2020955-1-takano32@gmail.com> <20261125100357.1937729-1-takano32@gmail.com>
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

On Wed, 25 Nov 2026 10:03:57 +0000, TAKANO Mitsuhiro wrote:
> Documentation/arch/arm64/perf.rst points at
> tools/perf/arch/arm64/tests/user-events.c, in the text and in the link
> target, but that file is not in the tree and no commit in the history
> leading to this base has added one.
> 
> The section already describes how to use the libperf helpers and points at
> tools/lib/perf/tests/test-evsel.c as the example, so the sentence that
> sends the reader elsewhere is redundant.  Remove it and the link target
> rather than pointing at another test, and give the commands to build and
> run that example in the How-to section, next to the reference it belongs
> to.
> 
> [...]

Applied to arm64 (for-next/docs), thanks!

[1/1] arm64: perf: Drop the example the userspace counter section points at
      https://git.kernel.org/arm64/c/0cd91072f367

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

