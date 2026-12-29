Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D95606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 14:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bqXcsDVJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z0MimH52
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B7b0iBeR8DUUUxH3QYBxoU16zQZppk9D4bzrrG7UP74=; b=bqXcsDVJDC41+m8k2nIHwwJcJA
	tgarC4VnB1VkOdsOydraosI8yHXxv3UmCfCGQHQQ3MA6WgD6zJRFissgzS/4qoeBzlLku7zedHfh5
	EQpXPVQBTV6/G1TTz+H0xCOCK2WUizC7H1eI38tpIobHRHhtt8P6LsgIcRPk/RcBiKwRlfIlixccJ
	M9yiihtR/q+bTIiWZIn5RiwDRh+cGGokBv5kOMd9He6ytUD5vc/nZcP9h068Eab1nwX5hIg2S45PV
	t0J2vRPz87JcWP0FehzUbamE9Lg6L5u5OZ94dqikYWvfj4yregyxDNMUZYEaufllp8cSroyruyiT+
	NgEehUyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXp3-000000043FS-3wNz;
	Tue, 29 Dec 2026 14:05:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXp0-000000043Em-120w
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 14:05:03 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8ED83143D;
	Tue, 29 Dec 2026 06:04:55 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8358A3F673;
	Tue, 29 Dec 2026 06:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798553098; bh=iHGvDnIIWdGSw7HMfCc7oaxzvSj7IacUqm7YbZiI+1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Z0MimH52ij6U/Yl36RFBBVZdrS0o4UOYJuzgWaduy9K4wdFrKzvWBUGM9+n4UgK94
	 QLAhELPc+yePd1WosmXuR/1D4hoBMF8Jx9zN2D8yVjvSvqCWoNqwPmb+SfpK+BL+Dn
	 mR9F3mz/ArNjYyHqGjRg+2Wc4nNu0QT9z5mu2Vm8=
Date: Tue, 29 Dec 2026 14:04:42 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Xin Liu <xin.liu@oss.qualcomm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
	jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
	justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com
Subject: Re: [PATCH v2 0/4] firmware: arm: scmi: Fix Raw mode channel lock
 release on PREEMPT_RT
Message-ID: <azO9-rCblOu9tiMd@pluto>
References: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228075119.171128-1-xin.liu@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_060502_414753_14428F23 
X-CRM114-Status: GOOD (  10.84  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:51:12PM +0800, Xin Liu wrote:
> The mailbox, OP-TEE and (non-atomic) SMC transports take a channel lock
> in .send_message() and release it in .mark_txdone(), and use a mutex
> for it. SCMI Raw mode calls .mark_txdone() from its deferred worker,
> scmi_xfer_raw_worker(), so the mutex is released by a task that does
> not own it. On PREEMPT_RT a task writing two Raw messages back to back
> then blocks for good on an rtmutex it owns itself ("rtmutex deadlock
> detected"); without PREEMPT_RT, CONFIG_DEBUG_MUTEXES and lockdep warn
> about it. Details and traces are in patch 2.
> 

Hi,

LGTM.

For the all series:

Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

and limited to the SMC/Mailbox hardware:

Tested-by: Cristian Marussi <cristian.marussi@arm.com>

Having said that, let's see what Sudeep thinks about this, BUT you
should repost on -rc1 next week.

Thanks,
Cristian

