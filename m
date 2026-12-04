Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A49606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RsqZeqpJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ds2Jof58
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a02M9wLFK/Qpje5jD067GlDo/ureJ1DrOCSzF1Mw0O4=; b=RsqZeqpJRHC3Vb0OP1T2oLMKIh
	DfVD1q3x6AHiXiQz0+SZrPfBix9ztIEWrMb3v4V7WJ1auLlaWhEbcNhUKPiYp+xYK6Bk7HyDQByE2
	B4JAJLHOwW8rDcDOlvKgDmB+a8TKEfkxmA0Qa4jah9lsWOZdS+Bu/4icAFz/6FvRbLpiSHVxCmslt
	MbOM0zLcznSBU7igJgcSENA1+ygHYKS+i1+wsGKKaQH5OrNjxbXUUI4mCUBnSbowBAIZafLgxulK1
	TKKfCWpglrPtMyPX8SQjkWR5xVrOb0ARFbKsEqOrwVvnBLz3MnEwixbWe3frON07dGG/ObiUWkoyr
	YOoV3ddw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVlS-00000000rtp-1HyM;
	Fri, 04 Dec 2026 16:04:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVky-00000000rZm-0jfS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:03:49 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4BF7814BF;
	Fri,  4 Dec 2026 08:03:27 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A916F3F632;
	Fri,  4 Dec 2026 08:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796400210; bh=mHvQQSQLHV3riJkVYOoTBFv1HjQSOxm7bKUOzozxKIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ds2Jof58Ib08rho/jGHJLyVbgokhXD/jGz0N2SS4HT/z35Wxk245kWhk2Urv+bRrM
	 c+l1y+ZLTHMHMSsd/C5GEI4t3JN0vCkp//qZWLFmP9EfTYzcL2fl/KCW0Iz3Rlan5A
	 5qkP2U8FR66DrcuRY/n1pZO8ozvYSAdTn09dH5j4=
Date: Fri, 4 Dec 2026 16:03:27 +0000
From: Leo Yan <leo.yan@arm.com>
To: iav@iav.lv
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Douglas Anderson <dianders@chromium.org>,
	Petr Mladek <pmladek@suse.com>,
	Feng Tang <feng.tang@linux.alibaba.com>
Subject: Re: [PATCH RFC 01/10] Documentation: coresight: cpu-debug: Fix the
 module parameter name
Message-ID: <20261204160327.GC3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-1-69d3ad1e0fc8@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-1-69d3ad1e0fc8@iav.lv>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_080338_378232_147615CE 
X-CRM114-Status: UNSURE (   8.75  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 08:38:38AM +0200, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> The parameter that enables the debugging is "enable"; the module has no
> "debug" parameter.
> 
> Fixes: 0cd555c35131 ("doc: Add documentation for Coresight CPU debug")
> Signed-off-by: Igor Velkov <iav@iav.lv>

Reviewed-by: Leo Yan <leo.yan@arm.com>

