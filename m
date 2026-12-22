Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E7F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j5XBDRLN;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JCKjVW/9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Qz3kQU/P/xJqOMvtU6ob3JGyr3Z2leUOqAEnEIBqLs=; b=j5XBDRLNY3MrMHkiX33kwwPwYW
	nL7pioysO6rj09KQ8rbt4lMVME2ZZTlHf6DdMcjf66kQWgdCCl4T1MD0zYtsYR9SzZ7+9bRASeOse
	DoRuD3gVrZyMIxtq9dNw723qnOGgq+V71MtqZixyMlbZgD31m6cCry9q8Rz+tgx6XV+QCVUQObIZS
	tBRllrLs561LJxLHIPeu4TFMyc97egRbXog+viXsZJVYl1vzi28Yvg1rL+R3dE14+Mb/VeLi1WDle
	4Ch1tZt7kPvyAm9Ac17LkTlhr1uR8gBbewKcODRjZeUbSWi9UzLuMR6VZc46p1e3j4x+6WErEs8Xi
	TaT8WNYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxU5-0000000ARgG-4A8L;
	Tue, 22 Dec 2026 10:52:45 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxU3-0000000ARfw-2CCc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:52:44 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF082152B;
	Tue, 22 Dec 2026 02:52:39 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1CDAA3F628;
	Tue, 22 Dec 2026 02:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797936762; bh=9Qz3kQU/P/xJqOMvtU6ob3JGyr3Z2leUOqAEnEIBqLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JCKjVW/9lUxah+HRwcieX+qK+cY0Dom2s2IdHohtz0dpWP9O73f+HDAQ1CTIALiQ7
	 Sv2mCJMpZ1MTePcOJ0HKshc4RsgfEcVRTdsPVZQTdXcPkWVQocAWrsndBTP497RcDh
	 3UrmLfKH3mV0JCuhJGJjKoyVXs9h3pzSsptCx8JM=
Date: Tue, 22 Dec 2026 10:52:37 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] clk: scmi: check the parent indices reported by the
 firmware
Message-ID: <aypWdQx2e5VWV_Za@pluto>
References: <20261222084014.895803-1-liuwb@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222084014.895803-1-liuwb@xiaopeng.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025243_622932_B9B02209 
X-CRM114-Status: UNSURE (   9.04  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:40:14PM +0800, Liu Weibin wrote:
> Each firmware-reported parent index is used as an index into hws[],
> which has one entry per clock. An out-of-range parent makes the driver
> read outside hws[] and store an invalid pointer.

Hi,

This is indeed a missing check, but I think it should be done at the
SCMI protocol layer when each clock has its parent list enumerated.

I will post a fix in the Clock protocol layer that check that sanity of
enumerated parents.

Thanks,
Cristian

