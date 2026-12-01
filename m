Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D6A606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYr9pu88;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=j369NCng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7vR6dtDhRHmBbp2BNlvkcvJ4r45GR1VOOwoU8E6u4lQ=; b=gYr9pu88IYD9wi/0v28jt+CZMz
	i4H/371AuMrAXwD5LtXyzGZ6LAmSnL8OPv8yaMHidwWB3vYDqBHpm9VUUewuYCb8QNyy7C8RbUJku
	+UlFmMbgys2i4j9Bro0DXGD40facbFiErZA1XeaHFncYlQ2iUAYQGECLhDZmlW92J4JUfoKFHIuiC
	6xGT86PhykDq6R5gQ8son9avNNKtbXHn+V5nzWKg7FKymg4VGE2YsHUg3IZ1KEn7Q7YJ8f7eR6FhZ
	SuYAfWY+Zn4gxIX2EgdOdABLPz2eq5zvqyZi82/QFwWI/V5Xl7L+A0Y0SmqY1o6AcHZD8w1hinKEG
	V+nWUEBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfy-000000076hE-2sL3;
	Tue, 01 Dec 2026 08:57:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJfZ-000000076DA-3zjK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:57:09 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8D0A91575;
	Tue,  1 Dec 2026 00:56:57 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F24083F86F;
	Tue,  1 Dec 2026 00:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796115420; bh=wbN/m1JzO2JDSHZeIn6NSC8Y169l/Viym9YQd2kFj7M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=j369NCngavpHOVL4fHP5hBpq1YQKSfZvdWRA0WxXg5qv49ncCKA+TcgZMsKVVCZvm
	 n+MM5XRPZvM+buxSydGNnuY6wX1MpXStXFII3vuUWCgG+stGRziZ+aMowM2eT0EFjt
	 vvNHwONXa0B2fZGs6X6gbk2p0S6PqWWj2EGcJIb4=
Date: Tue, 1 Dec 2026 08:56:57 +0000
From: Leo Yan <leo.yan@arm.com>
To: Kepplinger-Novakovic Martin <Martin.Kepplinger-Novakovic@ginzinger.com>
Cc: "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
	"mike.leach@arm.com" <mike.leach@arm.com>,
	"james.clark@linaro.org" <james.clark@linaro.org>,
	"alexander.shishkin@linux.intel.com" <alexander.shishkin@linux.intel.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"coresight@lists.linaro.org" <coresight@lists.linaro.org>,
	Roosen Henri <Henri.Roosen@ginzinger.com>
Subject: Re: [BUG] coresight: during reboot-loop-test, boot hangs during 1st
 us
Message-ID: <20261201085657.GP861809@e132581.arm.com>
References: <f3e3c30ef76310fb6fb7d00019a8ef11e91ee1e1.camel@ginzinger.com>
 <20261119144959.GY9176@e132581.arm.com>
 <d1ca1f8533228923a400a22ce91a870f8a92369f.camel@ginzinger.com>
 <20261125100048.GB7209@e132581.arm.com>
 <dfb4856f1ad8b81c4a500a8013947b06c1ed23ae.camel@ginzinger.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dfb4856f1ad8b81c4a500a8013947b06c1ed23ae.camel@ginzinger.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_005702_398386_078823A1 
X-CRM114-Status: UNSURE (   9.50  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 07:15:35AM +0000, Kepplinger-Novakovic Martin wrote:

[...]

> Hi Leo,
> 
> The most interesting part first: with nohlt it reboots indefinitely again! (30000+ over the
> last few days)

Could you check if hit the issue reported in:
https://lore.kernel.org/linux-arm-kernel/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/

So far, I don't see a fix for it. The simplest approach would be to
revert commit 65705b18162b. One thing I'm not sure about is that the
log you shared shows kernel v6.19, but commit 65705b18162b was merged
in v7.4-rc1.

Thanks,
Leo

