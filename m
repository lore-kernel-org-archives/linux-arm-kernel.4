Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E043606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xMmgsYpF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6SZcwno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0MSw+lqQ8SSU7CpGg1CIEnIty6vFWW3xHFB7uHkPUEs=; b=xMmgsYpFCWzeUotGjhxOeDJuF3
	CQJZSM0uoGn1r01uZNxJOWSsyiIq3jnChd2eaZsWNs/vems6u65DDsq5zmLiBKeu8OJFoXK5lrkRz
	Oxl9XCNan9Q6fncgLp8rWwkR1uzi0k+R+0hnKXwvXi98NMsMf6NWw9ilixTGteJQ8Cz93ICNGvDMD
	G4BoJS27r3kuNBCVyliiNyLqUz8gvK3k73C5vQ3/MqNWBcER3l3dCPXmlF/ic4AlP9CM9hVQP56uF
	dIPlf90KMjJNUobG80V7hhkbpKJOKLblBPSkCTkGuO25Hg6f88srPSYprvhLoqWBzRrVu1DWrMCX5
	NnCjyadw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqsV-00000002vNs-0kNg;
	Mon, 30 Nov 2026 02:12:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vAG-0CqI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3990961940;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20E111F00899;
	Mon, 30 Nov 2026 02:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004711;
	bh=0MSw+lqQ8SSU7CpGg1CIEnIty6vFWW3xHFB7uHkPUEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e6SZcwnop1eVezzwMPAdLp1wPrA9ocYPRFREa/9np8/AaadM9sFzIIDB6MkXSP7Do
	 eYUN1TcasPZjKhOOkrf/T8yu/QiCi+G+Ic7XjHgvFdmFE15GUNDAO6B9J0IoKvc9BB
	 RdIDaHXiAETH5O80ZXKBVV0flt6UfRtOhPrziJRkqQu2le5z9MN2CejpdozpcKppLE
	 fMmBYv5HmoVKQh4xxfqH5VvVeanYhn1Y9yNGoQIOXYY4BjA7DuWDSkiHXr5hMnBUv4
	 kmgx7lymj/RRN9rITlmRqoGhkahJOq8I2SzoINUZCYBc4TiMnJG40cIdA8G5hn48m6
	 qZ/W5gtvKaXlg==
Date: Mon, 30 Nov 2026 03:11:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Alim Akhtar <alim.akhtar@samsung.com>
Subject: Re: [PATCH] serial: samsung: Handle clock enable errors in noirq
 resume
Message-ID: <20261130-dazzling-owl-of-chaos-2a5ca9@quoll>
References: <179598034086.2.8243056622030752053.pattern-ext-118.18@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598034086.2.8243056622030752053.pattern-ext-118.18@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On Exynos5433 TM2 and TM2e, the audio UART gets its controller clock
> from the audio CMU. If the CMU is runtime-suspended and runtime PM is
> still disabled during noirq resume, preparing the clock can fail with
> -EACCES. The S3C6400 resume callback ignores the error, attempts to
> write the interrupt mask without acquiring the controller clock, and
> releases an unacquired clock reference. The clock framework warns
> when the enable or prepare count is zero.
> 
> Return the clock error before writing the interrupt mask. If enabling
> a present baud clock fails, release the controller clock before
> returning the error. The PM core reports the error and continues
> system resume.
> 
> The drafting input was the source
> review of the noirq clock failure. Verification included source
> inspection of the clock paths, an ARM64 Exynos driver object build
> with CONFIG_PM_SLEEP=y, checkpatch, and git diff --check. No runtime
> or hardware reproduction was performed.
> 
> Fixes: a8a1781b8726 ("serial: samsung: enable clock before accessing interrupt mask resister")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/tty/serial/samsung_tty.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof





