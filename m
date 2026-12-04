Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07352606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wh5v/i/o;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rjWC7sJh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PHGAYJfHwKbDJ0OasXCSHfIHLdg4PPQp1WUb9hpDG6g=; b=Wh5v/i/oBihb7L35Y2DoUEcUCU
	q28C9K9u24fy1v0GR7Ouy3zOt5viUuV2sh/PqFKNlYxje5LcjtW5b0f3grNkXqmC4u7qRhvHb7Zmq
	H5a6ukPhNCnk5gBYXVGvckEsOIzqHLJibi1M76LAWS8rHISQA3mddzPDyonrbpqr/yCRmVJLgEK1Z
	Ws0BApfkU+JshnqrhTFExo2EnWaL/dyjIJi6TIGAV7zSGqdagAUquZPN70ttELkT6xLEC+vii2hLT
	dDxczvPF2kVw2Zg+oIt9Qu+B1PCdlsb57voobClCY3X6zscTJ1XrAM1rVEBs0pjg5k6j4Y43NimDh
	6yzZPOvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZX6C-0000000146v-2476;
	Fri, 04 Dec 2026 17:29:32 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZX5k-0000000141h-1IOV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:29:29 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BF67514BF;
	Fri,  4 Dec 2026 09:28:59 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 299EA3F86F;
	Fri,  4 Dec 2026 09:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796405342; bh=ile15RQnynAam6+V4+UM65sCMXEjabBZIJNVfZdEUnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rjWC7sJhAE1VyjZNdnkw8GZFSJY/x1G0dbU8Mw0wiD6aYnB7i1ZADbK23CBS03riM
	 USMNxEqwU8Daxf8bLktO9iuHU7EbaSIHRfjNXKYtxE9I9umoR0pbEvoeL1KartsUw2
	 +9h11oSPKckD/vzPDADxV/nEOvQ6gXS0WbCALjvg=
Date: Fri, 4 Dec 2026 17:28:59 +0000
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
Subject: Re: [PATCH RFC 04/10] coresight: cpu-debug: Bound the power up
 retries
Message-ID: <20261204172859.GG3159023@e132581.arm.com>
References: <20261127-b4-coresight-cpu-debug-lockup-v1-0-69d3ad1e0fc8@iav.lv>
 <20261127-b4-coresight-cpu-debug-lockup-v1-4-69d3ad1e0fc8@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-b4-coresight-cpu-debug-lockup-v1-4-69d3ad1e0fc8@iav.lv>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_092912_865719_25F98A1F 
X-CRM114-Status: GOOD (  11.30  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 08:38:41AM +0200, Igor Velkov via B4 Relay wrote:

[...]

>  static void debug_force_cpu_powered_up(struct debug_drvdata *drvdata)
>  {
> +	int tries = DEBUG_POWER_UP_TRIES;
>  	u32 edprcr;
>  
>  try_again:
> @@ -186,8 +188,8 @@ static void debug_force_cpu_powered_up(struct debug_drvdata *drvdata)
>  
>  	drvdata->edprsr = readl_relaxed(drvdata->base + EDPRSR);
>  
> -	/* The core power domain got switched off on use, try again */
> -	if (unlikely(!(drvdata->edprsr & EDPRSR_PU)))
> +	/* The core power domain got switched off on use, try again if allowed */
> +	if (unlikely(!(drvdata->edprsr & EDPRSR_PU)) && --tries)
>  		goto try_again;

I'd add a helper to poll the CPU power state:

static int debug_poll_cpu_power_state(struct debug_drvdata *drvdata)
{
        return readx_poll_timeout_atomic(readl_relaxed, drvdata->base + EDPRSR,
                                         drvdata->edprsr, drvdata->edprsr & EDPRSR_PU,
                                         DEBUG_WAIT_SLEEP, DEBUG_WAIT_TIMEOUT);
}

We can then call it twice (one is after setting EDPRCR_COREPURQ and
again after setting EDPRCR_COREPURQ | EDPRCR_CORENPDRQ).

Thanks,
Leo

