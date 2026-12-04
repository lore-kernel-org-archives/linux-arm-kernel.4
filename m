Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FCC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BROyCPVs;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r/bOSFPJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NhImPkPeQQ5tPTB+zCSB4vS1H8rZ7iiuA+Id+pEQKq0=; b=BROyCPVsaZNTHLUrfVj481dmY/
	iJ3BKC9xCmcHM05jBwp3Cgq6JPWrn0zR76p32avPrb3Lzoq9adf6QCQhL8leyY7+ip80YKSeT0Gpa
	tY4jnx/iHXtSNF6JOk4plUWDCeDYgaTtcNpedgxOSUEG9cr55Ps34CQYx1pThlGO/Z9gvpc2CFUvT
	r1EMbJ2cEJXkMHXrjTABrpcNVd44Dd7dK5OvrCMMJL+9WW3OCoKZpHKbZvpI/qyjlGXnlkhl3zDpr
	rr2QcaMARRc/YHn33sQtbMiEtwOmqI5cq2QqHXyHogJrXB0cpO1neQA/6VvvqfRg1drBtDnEuizP5
	Gn5HWBpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVtM-00000000tLS-0ueX;
	Fri, 04 Dec 2026 16:12:12 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVsN-00000000tAD-17iW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:11:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1F65014BF;
	Fri,  4 Dec 2026 08:11:07 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7DBCB3F632;
	Fri,  4 Dec 2026 08:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796400669; bh=NhImPkPeQQ5tPTB+zCSB4vS1H8rZ7iiuA+Id+pEQKq0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=r/bOSFPJjoNY0RfYtc3aoaxdnEZILjfrKdqKjwC9nKigyYZ6HdMwqrRZsfaj3Fm0i
	 dxkOh4XN6yO+Ibk9kxmh9iTT1y7rWyDz2a3snTaaoj+N/W/g4iT3CdQs/vGgx+QhD4
	 11aNocfB3iZcKP+r731NJK7UjpJkGS/2uxHQqUUU=
Date: Fri, 4 Dec 2026 16:11:07 +0000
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
Subject: Re: [PATCH RFC 02/10] coresight: cpu-debug: Make the enable
 parameter read-only in sysfs
Message-ID: <20261204161107.GD3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-2-69d3ad1e0fc8@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-2-69d3ad1e0fc8@iav.lv>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081143_136259_8D474BB3 
X-CRM114-Status: UNSURE (   9.80  )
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

On Fri, Nov 27, 2026 at 08:38:39AM +0200, Igor Velkov via B4 Relay wrote:

> Leave the parameter for the command line and for module load, and the
> debugfs knob for run time, as the documentation describes. A set
> callback that does what the knob does would also work, but one run-time
> interface is enough.

Makes sense to me.

> Fixes: 2227b7c74634 ("coresight: add support for CPU debug module")
> Signed-off-by: Igor Velkov <iav@iav.lv>

Reviewed-by: Leo Yan <leo.yan@arm.com>

