Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE0E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 04:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kRS80vY2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/wvPvF3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2P8+qe/298ZRmol6/Oz4K2Br4KmNv6t+a4ZrwYSC81k=; b=kRS80vY23ljJ8hs9qCJvu3BFGT
	kHZI+N4pJrfPq9SCrY+gOYq3XO6IQzu1Jr1JaV/ht4gsprvuYzrH47Sycr2oLkxyFQofEZfhYGmXW
	OCWQ5fxLZuNrvlufQ6pbNN/Zj+0MUM/K51OlTjPgY3gu8ZVZ5rg9i6+lrnBNQF0deECZl1i1npYXu
	vIuDHMifpIFDp8LtAi9YkDUeZmDMDmI2gXgjITRcGugcDdx8o7c1KE6zgmBD8vdZaF8sYseeDJ2Em
	PNUMhyuNeYTDpYnqjZmA2lW8r3tqWa9/TnHHrC4pWvmvbh4xd0FPB/EQG8Ag95eTpkSfTUA+NZB20
	7uak6zqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxHY-000000069xJ-3AQm;
	Mon, 14 Dec 2026 04:03:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxHX-000000069xA-0o94
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 04:03:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5575F602C3;
	Mon, 14 Dec 2026 04:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635151F01563;
	Mon, 14 Dec 2026 04:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221002;
	bh=2P8+qe/298ZRmol6/Oz4K2Br4KmNv6t+a4ZrwYSC81k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m/wvPvF3bc3TYxJE0AH46jkRZfSWAwXePMnketpTmZHxf5NLrZ7HLnqnxyUaX2QNT
	 grzq7vPhmT39Xz9Mj6+JTo0BVMZAnoieQHNGLc7QXUPVcbHUngIw9cIZFLRra7RhnC
	 SzzViPqkoBlsnqwzOPWRP/bpH4rCxEYfTwQjgkTqdhVjIWEWQmNw5TUJfg+ryudw2T
	 nCp336+x/79SZYSvHNEXSaZM+uPAbe/bwhAAw+6m30YZgN+nSCzL/r3maT5ssKXmsm
	 QhiILv6B3Gw61hSurvksUV0EZ3t1G545GJY3yIzmGYWXc0F/9zh5N4aLuA0H8dofiM
	 um7R2oU/Oc6Ag==
Date: Sun, 13 Dec 2026 22:03:18 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Jesse Casco <jesse.casco@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox
 driver in
Message-ID: <ax9n8_gHPYOMItaC@zenbook>
References: <20261204173950.21188-1-jesse.casco@gmail.com>
 <c5c7b9f4-6aab-4216-acc5-b25bb6ef3ceb@kernel.org>
 <20261208011413.3515-1-jesse.casco@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208011413.3515-1-jesse.casco@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:14:13PM -0500, Jesse Casco wrote:
> On 05/12/2026 04:18, Krzysztof Kozlowski wrote:
> > defconfig does not fix the issue, because any user or any distro will
> > set it to module and experience the same. The drivers should be simply
> > fixed or made non-modules.
> 
> Fair point. What I see on the A16 is that once cpuidle is running,
> SCMI Performance replies no longer raise the mailbox interrupt, while
> Base protocol replies still do. Whether that's the CPUCP firmware, only
> Qualcomm can say.
> 

Yes, there was a firmware bug which in some occurrences breaks SCMI perf
when this isn't brought up prior to the first cpuidle invocation. It
seems the fix did not make it into some versions of the firmware.

> Until then, would making QCOM_CPUCP_MBOX bool be acceptable? Its only
> in-tree consumers are SCMI nodes that carry only the performance
> protocol. If not, I'll drop this patch.
> 

One reasonable question to ask is if we should invoke cpuidle during
"early" boot of the system. We're clearly (hopefully) not going to hit
any deeper idle states while the system is half-initialized and actively
booting.

If the answer was "no", then it would seem to have the side effect of
working around this issue.

Regards,
Bjorn

> Jesse

