Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37729606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PDici+3S;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CXsZ3Vm6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ieofn/XOWLdgsB1cdWvyy/m7yXf8W9+M4xqyeXimQKE=; b=PDici+3STMMn7InvIb/gPswrjy
	xbXlFl+pHlq57CtnshSi/zuBRDqMx3QVifkHY0uk7sRJqbrtNzXfG12O2/HEuv4RajReGQF/7XEGG
	wLn0crCA0fIm6jZI6YYrXX/ILI5AQXv8gMeRDbKoKEhdJiERDkc8Uo9ICB8YHwHMxdDi7e2R/EG+V
	Hju9/L+ARTB0SCJ9hj8OepYVYN+gVERIkBOgxMte1fiYLt6IJgXmDVQpaXvai8DFe4fpmAZitM3wW
	s7/4b2nnh/AL27hE01q7ERcgOuHX/i4nsvXfIufd+u0RdwnogWr3p3F16RT371tKsXYbFUhN9rbYz
	uZ+6lh8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXEZ-000000014wq-0CmX;
	Fri, 04 Dec 2026 17:38:11 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXEW-000000014vu-3RDi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:38:10 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 05D1414BF;
	Fri,  4 Dec 2026 09:38:05 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E8AF3F86F;
	Fri,  4 Dec 2026 09:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796405887; bh=exNq/p4uVQ0U4jaRzjX1ngyvEZS9l9dwQKZY0bk2r8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CXsZ3Vm6ficobfpzj8MCWm7MGB3MVF3JggRy9rthSosso4bn8Szr6HDIuQk+38KOI
	 OhHGW56wiNtAYB5+gJrqpr4o8a1lLiIhOB7pgFdHPXadk3IrIIGY6CFDNJl58RzHVg
	 WbbVjzouIYdGPCHxU8BFw3f1mhflEWYMLPZ9iJtI=
Date: Fri, 4 Dec 2026 17:38:05 +0000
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
Subject: Re: [PATCH RFC 06/10] coresight: cpu-debug: Factor out
 debug_read_pcsr()
Message-ID: <20261204173805.GI3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-6-69d3ad1e0fc8@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-6-69d3ad1e0fc8@iav.lv>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_093809_083669_300B7702 
X-CRM114-Status: UNSURE (   8.24  )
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

On Fri, Nov 27, 2026 at 08:38:43AM +0200, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> Move the reads of EDPCSR and of the registers it latches out of
> debug_read_regs(), so that they can be reused without the EDPRCR power
> request.
> 
> No functional change.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>

Reviewed-by: Leo Yan <leo.yan@arm.com>

