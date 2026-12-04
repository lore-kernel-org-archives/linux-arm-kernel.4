Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0024606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RAn3ykfT;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BZy6WxQl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pt7Y5jDtLv9UBQJM5GVBDmKB/YrLfqNx3SrJwJ3PzlI=; b=RAn3ykfTTbQGBCyAFHXZfoedo8
	kFhLWWaeVt/QOToykO0PUj/zZ5e6TEnN3RWvl5SG373PbKodcAkTZKFI/rQF759X2S7WmSPW4mUMN
	d+JifCgx68NXCV+mxnR/S2W8tPj7hYO7mOpGGjOgiKzIZH2CnEm0/HvMtz+H4dhnjKew4kUCZ5rBJ
	U9phxdd2Vf4ykV3e/LBJwZGHt7tjR2U4SnetflDuUsEZc8b8mnjtmxJhE40fwpIlxvcM7IxPMlAFC
	6cT5g6Rw+cZJQWtzkzSjwsWfU+TCan7doQO0/9dDpmnWA58Eyv/T9zi+dffGnW1QP0MfqCFVJIqum
	VnYV5ejQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWRN-00000000yVZ-2cdD;
	Fri, 04 Dec 2026 16:47:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWQU-00000000yQV-3SE9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:46:36 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 07E5414BF;
	Fri,  4 Dec 2026 08:46:23 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 737B83F632;
	Fri,  4 Dec 2026 08:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796402785; bh=nxIqwKUuqiPMGkUdDc/QQlxQnnqJpHL/glR7KXb60iY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BZy6WxQlJiPjr+Zzza/aDnQe2HN8EVGwV8KFbXycdwY3oH6L21DhzzAQ4/dRMid5L
	 QJeLaX51vrpisDhB3CJPxbFBmcgNHXsoJOcfk5mJNzbbQ5/2y8gMcqPeNVKKJLrhp4
	 evaYktI4a76SDGvCNYyRrY/QYV2O+x83x9wDFZdY=
Date: Fri, 4 Dec 2026 16:46:23 +0000
From: Leo Yan <leo.yan@arm.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf/arm-cmn: Terminate the discovered node array
Message-ID: <20261204164623.GE3159023@e132581.arm.com>
References: <20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com>
 <10933bc1-067f-409c-b9f6-1573e778a612@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <10933bc1-067f-409c-b9f6-1573e778a612@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_084627_433186_FEFE721B 
X-CRM114-Status: UNSURE (   9.26  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:28:38PM +0000, Robin Murphy wrote:

[...]

> > Reset the type to CMN_TYPE_INVALID when discarding a child without
> > supported PMU events. This restores the zero type that terminates the
> > array.
> 
> I think I'd rather just explicitly clear the sentinel element after the
> realloc "adds" it, that seems even more robust and obvious.

Will do, thanks for review!

Leo

