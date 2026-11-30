Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0388606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Vrd8im1;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vdtwTe8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Kov1F5exzL7wKVJ1AsBuIOUdLCGWXCYVbaNmaxkrHtU=; b=1Vrd8im1oDoIY2o/zoRAttQ9sR
	fU5jEMgKEO/euOPe9u7T5xW8j2DNuG22j4o9SBPnNilFTtjgksHTJqbYTsE91EJqYK6l3iTtqtJSX
	mF0B4dxCwRA6WpMsoj1d3mVJ5Yw4TL8bqT7SkE49lL7Lc5xnvOCwyzxfXJaetS7o1ybSf4BcvVqB5
	brAO43+YoRBtm9jZVCar1OldPFKO+p4PhFWG8jGoFCm4kg7M6434LV3e3ndhZm1MZE0ZFU9Q+j0nD
	DSvQr+NJOy7xSzBSCOqGMG7Ou8D6BHV+08T5w5e/Cj8+TTJcp/3OcqCyzvzF+lNr2h+smt2BSoTVr
	CJoMpWXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxee-00000003vsA-2DgI;
	Mon, 30 Nov 2026 09:26:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxea-00000003vqK-0rTR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:26:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 74B661595;
	Mon, 30 Nov 2026 01:26:26 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D4C1C3F7D8;
	Mon, 30 Nov 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796030789; bh=yDfDjk72QQLCtkoB+Y1p7f2JopHXL8bte96p9osW+OI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vdtwTe8koT/lR1In4PrgnmfUKnr5pfDwUT0N9RtC39wUhTOAbS5kB/ZuAjpn2pKQW
	 1zhdGdzhBy3FwcOZ/PxwzanQ4RwronMQGMBYfbA8/WjE5UUnMZVCXF7CrSjI1uNdY2
	 EFImXXLY0GT+KM2jbSVHFaOJiSEDOsWQYs0wAciU=
Date: Mon, 30 Nov 2026 09:26:26 +0000
From: Leo Yan <leo.yan@arm.com>
To: Johnny Fan <johnny.fan@cixtech.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Jeremy Linton <jeremy.linton@arm.com>,
	Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Al Grant <al.grant@arm.com>, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 0/8] ACPI: arm64: Support PMU on Heterogeneous Systems
Message-ID: <20261130092626.GI861809@e132581.arm.com>
References: <20261116-acpi_arm_pmu_registration_hmp-v1-0-0371d4eca626@arm.com>
 <aweWJpk82HgKFshd@JohnnyFan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aweWJpk82HgKFshd@JohnnyFan>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_012632_290330_9243F1D3 
X-CRM114-Status: GOOD (  12.71  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 10:15:02AM +0800, Johnny Fan wrote:

> Hi Leo,
> 
> Tested on a CIX internal development board (Sky1 SoC, 12 cores,
> Hunter 0-1,6-11 / Hayes 2-5) with the latest internal firmware, on
> top of 7.3-rc7.
> 
>   arm_spe_0/cpumask   = 0-1,6-11
>   armv8_pmuv3_0/cpus  = 0-1,6-11
>   armv8_pmuv3_1/cpus  = 2-5
> 
> SPE sampling works on the Hunter cores, CPU PMU events work on both
> CPU groups, and the boot log is clean. I did not test the TRBE sinks.
> 
> Tested-by: Johnny Fan <johnny.fan@cixtech.com>

Thanks for testing, Johnny!

Lorenzo's series [1] proposes static fwnodes to store GSI data. Those
nodes look like a better place to describe IRQ affinity, I'd wait for
his series to land before respinning mine.

I will add your tested tags to the patches you tested.

Thanks,
Leo

[1] https://lore.kernel.org/linux-arm-kernel/20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org/

