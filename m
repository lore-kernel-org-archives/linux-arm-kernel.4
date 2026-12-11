Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469AA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0VoMFl3K;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t7fOn7n0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7TMQV61Ff4zSEAkf4hOPo7Wdw93xxU58yEcjH4AKCbM=; b=0VoMFl3KmBWvZOQwLdIJUi1B1t
	wVYzivzPyz3aT0P0K+JFWD1P3G77hEshIAMT2T8tK78LOn+mRJ0zcqvqZ6/XAF5NtticW1Oig8Aps
	jxi/YTpZoNySa+Hkr2RfxPHdKl6FD9ucks2Ff5omvh8lEWMSiHthoQ8amy4s3gKSjhU75izToeUm9
	ovdw0pU2+AReBFBLLioarpMPhDK7AAJzm2V1o5nOkSsZhlLIZGDbSBDOvs0t7rviqRd6vYb7Nc6WT
	h8NYG4+Elx/8tU6AIXVmS94WBgpF6mGgBYB2aeJHfHBUggr2UMJug5QdHOjJ4PKqZKloe+pKQvsn9
	B0zmIHoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3M5-00000001I46-0DQk;
	Fri, 11 Dec 2026 16:20:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3M3-00000001I3h-00nT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:20:20 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5FAC8143D;
	Fri, 11 Dec 2026 08:20:13 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B88E63F632;
	Fri, 11 Dec 2026 08:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797006016; bh=JRJzkBaB3FqoFbXdKaPxpMUId4CuF9K98ywBVw404qc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=t7fOn7n0RPfCn4MzYbhx2Nya31LSLMTDOpGRCbdmNfSX2se293egE0LsnVKlm6oCP
	 7xmYtWDousQTGd6Wc+ozwmM/q662VNzgcu7Olg2++phMaQ1gayiNiCqRYwGNOW2Fml
	 ydNh75m4/Gk7GILOc2eRbT+OPINV9+RG1YISO3Zs=
Date: Fri, 11 Dec 2026 16:20:13 +0000
From: Leo Yan <leo.yan@arm.com>
To: Eric Chan <ericchancf@google.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@linaro.org>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
Message-ID: <20261211162013.GA7232@e132581.arm.com>
References: <20261211155614.730489-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211155614.730489-1-ericchancf@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082019_104495_184313C8 
X-CRM114-Status: GOOD (  11.95  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:56:14PM +0000, Eric Chan wrote:

[...]

> As a result, when these devices are probed via the AMBA bus, runtime
> power management does not invoke their runtime suspend/resume callbacks,
> leaving device clocks (such as atclk and pclk) unmanaged during runtime
> PM transitions.

Agreed.

> Move the AMBA drivers next to their platform drivers and hook up
> dev_pm_ops to their drv.pm pointers across TMC, CATU, and ETM4x.
> 
> Fixes: 70750e257aab ("coresight: tmc: Move ACPI support from AMBA driver to platform driver")
> Fixes: 23567323857d ("coresight: catu: Move ACPI support from AMBA driver to platform driver")
> Fixes: 73d779a03a76 ("coresight: etm4x: Change etm4_platform_driver driver for MMIO devices")

It'd be good to split into one patch per commit being fixed.

For example, commit 73d779a03a76 landed in v6.6, while the other two
commits landed in v6.10. Separate patches should make it easier to
backport to the stable kernels.

BTW, would you mind checking the rest of the CoreSight directory for
the same issue? From a quick look, I think the cpu-debug and tnoc
drivers may need the same fix.

Thanks,
Leo

